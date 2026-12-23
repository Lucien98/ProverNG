#ifndef EXTERNAL_PROBING_SET_ENUMERATOR_HPP
#define EXTERNAL_PROBING_SET_ENUMERATOR_HPP

#include <iostream>
#include <vector>
#include <cassert>
#include <cstdint>
#include <set>
#include <map>
#include <algorithm>
#include "AtomInterface.hpp"

enum class SecurityNotion { NI, SNI, PINI };

enum class OutputEnumerationMode {
    CompoundObject,   // standard NI/SNI/PINI: all output atoms are packed into one output object
    MultiOutputGF2    // MO-SNI diagnostic: each Boolean output bit is one output object
};

inline bool next_combination(std::vector<int>& comb, int n) {
    int k = comb.size();
    for (int i = k - 1; i >= 0; --i) {
        if (comb[i] < n - k + i) {
            ++comb[i];
            for (int j = i + 1; j < k; ++j) comb[j] = comb[j - 1] + 1;
            return true;
        }
    }
    return false;
}

struct OutputProbeChoice {
    int atomOrdinal;
    std::string atom;
    int index;
    std::vector<uint32_t> nodes;
};

// Enumerates output probes for standard NI/SNI/PINI.
// In standard mode, multiple declared output atoms are NOT treated as multiple
// independent outputs.  They are components of one compound output object, and
// one output probe at share index i observes the concatenation of all declared
// output shares with index i.
class ExternalProbingSetEnumerator {
public:
    ExternalProbingSetEnumerator(const std::vector<AtomShare>& outputShares,
                                 int order,
                                 SecurityNotion notion,
                                 OutputEnumerationMode mode = OutputEnumerationMode::CompoundObject)
        : order_(order), notion_(notion), finished_(false), emitted_empty_(false) {
        (void)notion_;
        if (mode == OutputEnumerationMode::CompoundObject) {
            std::map<int, OutputProbeChoice> by_index;
            for (size_t i = 0; i < outputShares.size(); ++i) {
                int idx = outputShares[i].index;
                if (by_index.find(idx) == by_index.end()) {
                    OutputProbeChoice c;
                    c.atomOrdinal = 0;
                    c.atom = "O";
                    c.index = idx;
                    by_index[idx] = c;
                }
                by_index[idx].nodes.insert(by_index[idx].nodes.end(), outputShares[i].nodes.begin(), outputShares[i].nodes.end());
            }
            for (std::map<int, OutputProbeChoice>::iterator it = by_index.begin(); it != by_index.end(); ++it) {
                std::sort(it->second.nodes.begin(), it->second.nodes.end());
                it->second.nodes.erase(std::unique(it->second.nodes.begin(), it->second.nodes.end()), it->second.nodes.end());
                choices_.push_back(it->second);
            }
        } else {
            std::map<std::string,int> atom_ord;
            for (size_t i = 0; i < outputShares.size(); ++i) {
                OutputProbeChoice c;
                if (atom_ord.find(outputShares[i].atom) == atom_ord.end()) {
                    atom_ord[outputShares[i].atom] = (int)atom_ord.size();
                }
                c.atomOrdinal = atom_ord[outputShares[i].atom];
                c.atom = outputShares[i].atom;
                c.index = outputShares[i].index;
                c.nodes = outputShares[i].nodes;
                choices_.push_back(c);
            }
        }
        init();
    }

    // Backward-compatible constructor: old outputShares is [coordinate][share].
    // Standard mode interprets it as one compound output object containing all coordinates.
    ExternalProbingSetEnumerator(const std::vector<std::vector<uint32_t> >& shares,
                                 int order,
                                 SecurityNotion notion)
        : order_(order), notion_(notion), finished_(false), emitted_empty_(false) {
        (void)notion_;
        size_t max_shares = 0;
        for (size_t i = 0; i < shares.size(); ++i) max_shares = std::max(max_shares, shares[i].size());
        for (size_t idx = 0; idx < max_shares; ++idx) {
            OutputProbeChoice c;
            c.atomOrdinal = 0;
            c.atom = "O";
            c.index = (int)idx;
            for (size_t i = 0; i < shares.size(); ++i) if (idx < shares[i].size()) c.nodes.push_back(shares[i][idx]);
            choices_.push_back(c);
        }
        init();
    }

    bool Next(std::vector<uint32_t>& out_flat) {
        std::set<int> dummy;
        return Next(out_flat, dummy);
    }

    bool Next(std::vector<uint32_t>& out_flat, std::set<int>& outputIndices) {
        if (finished_) return false;
        out_flat.clear();
        outputIndices.clear();
        if (order_ == 0) {
            if (emitted_empty_) return false;
            emitted_empty_ = true;
            finished_ = true;
            return true;
        }
        for (int ci : choice_indices_) {
            const OutputProbeChoice &c = choices_[ci];
            out_flat.insert(out_flat.end(), c.nodes.begin(), c.nodes.end());
            outputIndices.insert(c.index);
        }
        if (!next_combination(choice_indices_, (int)choices_.size())) finished_ = true;
        return true;
    }

private:
    void init() {
        if (order_ < 0) { finished_ = true; return; }
        if (order_ == 0) return;
        if (choices_.empty() || order_ > (int)choices_.size()) { finished_ = true; return; }
        choice_indices_.resize(order_);
        for (int j = 0; j < order_; ++j) choice_indices_[j] = j;
    }

    std::vector<OutputProbeChoice> choices_;
    int order_;
    SecurityNotion notion_;
    bool finished_;
    bool emitted_empty_;
    std::vector<int> choice_indices_;
};

// Multi-output probe enumeration for arbitrary order t_o.
// One MO-output probe selects one share from *each* Boolean output object.
// Thus t_o probes select t_o distinct share indices for each output object,
// with the index selections independent across different output objects.
// Enumerate the Cartesian product of the per-object index combinations.
class MOSNIOutputSetEnumerator {
public:
    MOSNIOutputSetEnumerator(const std::vector<std::vector<uint32_t> >& outputShares,
                            int outputProbeCount)
        : outputShares_(outputShares), count_(outputProbeCount), done_(false) {
        if (count_ < 0) { done_ = true; return; }
        if (count_ == 0) return; // exactly one empty output observation
        if (outputShares_.empty()) { done_ = true; return; }
        for (size_t o = 0; o < outputShares_.size(); ++o) {
            if ((int)outputShares_[o].size() < count_) { done_ = true; return; }
            std::vector<int> first;
            for (int k = 0; k < count_; ++k) first.push_back(k);
            choices_.push_back(first);
        }
    }

    bool Next(std::vector<uint32_t>& out_flat, std::set<int>& outputIndices) {
        if (done_) return false;
        out_flat.clear();
        outputIndices.clear();
        for (size_t o = 0; o < choices_.size(); ++o) {
            for (size_t j = 0; j < choices_[o].size(); ++j) {
                const int idx = choices_[o][j];
                out_flat.push_back(outputShares_[o][idx]);
                outputIndices.insert(idx);
            }
        }
        advance();
        return true;
    }

private:
    void advance() {
        if (count_ == 0) { done_ = true; return; }
        for (int o = (int)choices_.size() - 1; o >= 0; --o) {
            if (next_combination(choices_[o], (int)outputShares_[o].size())) {
                for (size_t j = (size_t)o + 1; j < choices_.size(); ++j) {
                    for (int k = 0; k < count_; ++k) choices_[j][k] = k;
                }
                return;
            }
        }
        done_ = true;
    }

    std::vector<std::vector<uint32_t> > outputShares_;
    int count_;
    bool done_;
    std::vector<std::vector<int> > choices_;
};

#endif // EXTERNAL_PROBING_SET_ENUMERATOR_HPP
