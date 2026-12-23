#ifndef ATOM_INTERFACE_HPP
#define ATOM_INTERFACE_HPP

#include <cstdint>
#include <map>
#include <set>
#include <string>
#include <vector>
#include <fstream>
#include <sstream>
#include <stdexcept>
#include <algorithm>
#include <iostream>

struct AtomShare {
    std::string atom;
    int index;
    std::vector<uint32_t> nodes;
};

struct AtomInterface {
    std::vector<AtomShare> inputShares;
    std::vector<AtomShare> outputShares;
    std::map<uint32_t, std::pair<int,int> > inputNodeToAtomIndex; // node -> (atom id, share index)
    bool explicitFile = false;
};

static inline std::string atom_trim(const std::string &s) {
    size_t a = s.find_first_not_of(" \t\r\n");
    if (a == std::string::npos) return "";
    size_t b = s.find_last_not_of(" \t\r\n");
    return s.substr(a, b - a + 1);
}

static inline std::vector<std::string> atom_split_ws(const std::string &s) {
    std::vector<std::string> out;
    std::stringstream ss(s);
    std::string tok;
    while (ss >> tok) out.push_back(tok);
    return out;
}

static inline bool atom_file_exists(const std::string &path) {
    std::ifstream f(path.c_str());
    return f.good();
}

static inline int atom_get_or_create(std::map<std::string,int> &ids, const std::string &name) {
    std::map<std::string,int>::iterator it = ids.find(name);
    if (it != ids.end()) return it->second;
    int id = (int)ids.size();
    ids[name] = id;
    return id;
}

static inline void atom_add_share(std::vector<AtomShare> &shares,
                                  std::map<uint32_t, std::pair<int,int> > *node_map,
                                  std::map<std::string,int> &ids,
                                  const std::string &atom,
                                  int idx,
                                  const std::vector<uint32_t> &nodes) {
    if (nodes.empty()) throw std::runtime_error("Atom share " + atom + " has no nodes");
    int aid = atom_get_or_create(ids, atom);
    AtomShare s;
    s.atom = atom;
    s.index = idx;
    s.nodes = nodes;
    std::sort(s.nodes.begin(), s.nodes.end());
    if (std::adjacent_find(s.nodes.begin(), s.nodes.end()) != s.nodes.end())
        throw std::runtime_error("Duplicate node within atom share " + atom);
    shares.push_back(s);
    if (node_map) {
        for (size_t i = 0; i < s.nodes.size(); ++i) {
            if (node_map->count(s.nodes[i]) != 0)
                throw std::runtime_error("Input node " + std::to_string(s.nodes[i]) +
                                         " occurs in more than one atom share");
            (*node_map)[s.nodes[i]] = std::make_pair(aid, idx);
        }
    }
}

// Sidecar format:
//   input A 0: 0 2
//   input A 1: 1 3
//   output Y 0: 57 59
//   output Y 1: 58 60
// Lines starting with # and blank lines are ignored.  Names are opaque.
static inline AtomInterface parse_atom_interface_file(const std::string &path) {
    std::ifstream in(path.c_str());
    if (!in.good()) throw std::runtime_error(path + " not found");
    AtomInterface iface;
    iface.explicitFile = true;
    std::map<std::string,int> input_ids;
    std::map<std::string,int> output_ids;
    std::set<std::pair<std::string,int> > seen_input_shares, seen_output_shares;
    std::string line;
    int lineno = 0;
    while (std::getline(in, line)) {
        ++lineno;
        size_t hash = line.find('#');
        if (hash != std::string::npos) line = line.substr(0, hash);
        line = atom_trim(line);
        if (line.empty()) continue;
        if (line.rfind("shares", 0) == 0) continue;
        size_t colon = line.find(':');
        if (colon == std::string::npos) {
            throw std::runtime_error("Malformed atoms line " + std::to_string(lineno) + ": missing ':'");
        }
        std::string lhs = atom_trim(line.substr(0, colon));
        std::string rhs = atom_trim(line.substr(colon + 1));
        std::vector<std::string> lt = atom_split_ws(lhs);
        std::vector<std::string> rt = atom_split_ws(rhs);
        if (lt.size() != 3 || rt.empty()) {
            throw std::runtime_error("Malformed atoms line " + std::to_string(lineno));
        }
        std::string kind = lt[0];
        std::string atom = lt[1];
        int idx = std::stoi(lt[2]);
        if (idx < 0) throw std::runtime_error("Negative share index at line " + std::to_string(lineno));
        std::vector<uint32_t> nodes;
        for (size_t i = 0; i < rt.size(); ++i) nodes.push_back((uint32_t)std::stoul(rt[i]));
        const std::pair<std::string,int> share_id(atom, idx);
        if (kind == "input" || kind == "in") {
            if (!seen_input_shares.insert(share_id).second)
                throw std::runtime_error("Repeated input atom/share at line " + std::to_string(lineno));
            atom_add_share(iface.inputShares, &iface.inputNodeToAtomIndex, input_ids, atom, idx, nodes);
        } else if (kind == "output" || kind == "out") {
            if (!seen_output_shares.insert(share_id).second)
                throw std::runtime_error("Repeated output atom/share at line " + std::to_string(lineno));
            atom_add_share(iface.outputShares, NULL, output_ids, atom, idx, nodes);
        } else {
            throw std::runtime_error("Malformed atoms line " + std::to_string(lineno) + ": expected input/output");
        }
    }
    return iface;
}

// Validate *all* declared input and output nodes against the netlist
// annotations before any security verdict. Missing input mappings can
// silently exclude relevant input variables from the simulator complement,
// causing a false PASS; therefore an invalid interface must be rejected.
static inline void validate_atom_interface(
    const AtomInterface &iface,
    const std::vector<std::vector<uint32_t> > &inputShares,
    const std::vector<std::vector<uint32_t> > &outputShares)
{
    std::map<uint32_t,int> expected_inputs;
    for (size_t a = 0; a < inputShares.size(); ++a)
        for (size_t i = 0; i < inputShares[a].size(); ++i) {
            const uint32_t node = inputShares[a][i];
            if (!expected_inputs.insert(std::make_pair(node, (int)i)).second)
                throw std::runtime_error("Netlist input annotation duplicates node " + std::to_string(node));
        }

    if (iface.inputNodeToAtomIndex.size() != expected_inputs.size())
        throw std::runtime_error(".atoms must map every annotated input node exactly once");

    for (std::map<uint32_t,int>::const_iterator it = expected_inputs.begin();
         it != expected_inputs.end(); ++it) {
        std::map<uint32_t,std::pair<int,int> >::const_iterator got =
            iface.inputNodeToAtomIndex.find(it->first);
        if (got == iface.inputNodeToAtomIndex.end())
            throw std::runtime_error(".atoms missing input node " + std::to_string(it->first));
        if (got->second.second != it->second)
            throw std::runtime_error(".atoms has wrong share index for input node " + std::to_string(it->first));
    }
    for (std::map<uint32_t,std::pair<int,int> >::const_iterator it =
         iface.inputNodeToAtomIndex.begin(); it != iface.inputNodeToAtomIndex.end(); ++it)
        if (expected_inputs.count(it->first) == 0)
            throw std::runtime_error(".atoms references a non-input node " + std::to_string(it->first));

    std::map<uint32_t,int> expected_outputs, actual_outputs;
    for (size_t a = 0; a < outputShares.size(); ++a)
        for (size_t i = 0; i < outputShares[a].size(); ++i) {
            const uint32_t node = outputShares[a][i];
            if (!expected_outputs.insert(std::make_pair(node, (int)i)).second)
                throw std::runtime_error("Netlist output annotation duplicates node " + std::to_string(node));
        }
    for (size_t a = 0; a < iface.outputShares.size(); ++a)
        for (size_t i = 0; i < iface.outputShares[a].nodes.size(); ++i) {
            const uint32_t node = iface.outputShares[a].nodes[i];
            if (!actual_outputs.insert(std::make_pair(node, iface.outputShares[a].index)).second)
                throw std::runtime_error(".atoms duplicates output node " + std::to_string(node));
        }
    if (expected_outputs != actual_outputs)
        throw std::runtime_error(".atoms output nodes/indices do not match the netlist");
}

static inline AtomInterface default_atom_interface_from_annotations(const std::vector<std::vector<uint32_t> > &inputShares,
                                                                    const std::vector<std::vector<uint32_t> > &outputShares) {
    AtomInterface iface;
    std::map<std::string,int> input_ids;
    std::map<std::string,int> output_ids;
    // Default input: each annotated input bit variable is one atom.
    for (size_t a = 0; a < inputShares.size(); ++a) {
        for (size_t idx = 0; idx < inputShares[a].size(); ++idx) {
            if (inputShares[a][idx] != 0 || true) {
                std::vector<uint32_t> nodes;
                nodes.push_back(inputShares[a][idx]);
                atom_add_share(iface.inputShares, &iface.inputNodeToAtomIndex, input_ids,
                               "I" + std::to_string(a), (int)idx, nodes);
            }
        }
    }
    // Default output: all annotated output bit variables form one atomic output object.
    // For each share index j, collect every output variable's j-th share.
    size_t max_shares = 0;
    for (size_t o = 0; o < outputShares.size(); ++o) max_shares = std::max(max_shares, outputShares[o].size());
    for (size_t idx = 0; idx < max_shares; ++idx) {
        std::vector<uint32_t> nodes;
        for (size_t o = 0; o < outputShares.size(); ++o) {
            if (idx < outputShares[o].size()) nodes.push_back(outputShares[o][idx]);
        }
        if (!nodes.empty()) atom_add_share(iface.outputShares, NULL, output_ids, "O", (int)idx, nodes);
    }
    return iface;
}

#endif
