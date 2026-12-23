// Header-only regression checks for general-order MO-SNI enumeration and
// strict atomic netlist metadata.  Compile without Sylvan:
// g++ -std=c++11 -Iinc test/unit_atom_mosni.cpp -o /tmp/osv-atom-test
#include "AtomInterface.hpp"
#include "ExternalProbingSetEnumerator.hpp"
#include <cassert>
#include <cstdio>
#include <fstream>
#include <functional>
#include <iostream>
#include <stdexcept>
#include <string>

static void expect_rejection(const std::function<void()> &test) {
    bool rejected = false;
    try { test(); } catch (const std::exception &) { rejected = true; }
    if (!rejected) throw std::runtime_error("Invalid atom interface was accepted");
}

static std::string write_atoms(const std::string &content) {
    const std::string file("/tmp/osv-unit-atoms.sidecar");
    std::ofstream out(file.c_str(), std::ios::trunc);
    out << content;
    out.close();
    return file;
}

int main() {
    const std::vector<std::vector<uint32_t> > two_outputs = {
        {100, 101, 102}, {200, 201, 202}
    };
    for (int k = 0; k <= 3; ++k) {
        MOSNIOutputSetEnumerator e(two_outputs, k);
        std::vector<uint32_t> out;
        std::set<int> indices;
        int count = 0;
        while (e.Next(out, indices)) {
            assert(out.size() == (size_t)(2*k));
            assert(indices.size() >= (size_t)k && indices.size() <= (size_t)(2*k));
            for (int atom = 0; atom < 2; ++atom) {
                std::set<uint32_t> unique;
                for (int j = 0; j < k; ++j)
                    unique.insert(out[atom*k+j]);
                assert(unique.size() == (size_t)k);
            }
            ++count;
        }
        // C(3,k) squared, including one empty tuple at k=0.
        assert(count == (k == 1 || k == 2 ? 9 : 1));
    }
    const std::vector<std::vector<uint32_t> > three_outputs = {
        {100,101,102}, {200,201,202}, {300,301,302}
    };
    MOSNIOutputSetEnumerator all(three_outputs, 2);
    int count = 0;
    std::vector<uint32_t> out;
    std::set<int> indices;
    while (all.Next(out, indices)) { assert(out.size()==6); ++count; }
    assert(count == 27);

    const std::vector<std::vector<uint32_t> > inputs = {{0,1},{2,3}};
    const std::vector<std::vector<uint32_t> > outputs = {{4,5}};
    const std::string valid =
        "shares 2\ninput A 0: 0\ninput A 1: 1\n"
        "input B 0: 2\ninput B 1: 3\n"
        "output Y 0: 4\noutput Y 1: 5\n";
    validate_atom_interface(parse_atom_interface_file(write_atoms(valid)),
                            inputs, outputs);
    validate_atom_interface(default_atom_interface_from_annotations(inputs, outputs),
                            inputs, outputs);
    // A two-bit input atom (A_0=(a0,b0), A_1=(a1,b1))
    // must pass exactly the same full-input coverage validation.
    const std::string vector_atom =
        "input A 0: 0 2\ninput A 1: 1 3\n"
        "output Y 0: 4\noutput Y 1: 5\n";
    validate_atom_interface(parse_atom_interface_file(write_atoms(vector_atom)),
                            inputs, outputs);

    expect_rejection([&](){
        validate_atom_interface(parse_atom_interface_file(write_atoms(
            "input A 0: 0\ninput A 1: 1\ninput B 0: 2\n"
            "output Y 0: 4\noutput Y 1: 5\n")), inputs, outputs);
    });
    expect_rejection([&](){
        parse_atom_interface_file(write_atoms(
            "input A 0: 0\ninput B 1: 0\noutput Y 0: 4\n"));
    });
    expect_rejection([&](){
        validate_atom_interface(parse_atom_interface_file(write_atoms(
            "input A 0: 0\ninput A 1: 1\ninput B 0: 2\n"
            "input B 0: 3\noutput Y 0: 4\noutput Y 1: 5\n")), inputs, outputs);
    });
    expect_rejection([&](){
        validate_atom_interface(parse_atom_interface_file(write_atoms(
            "input A 0: 0\ninput A 0: 1\ninput B 0: 2\n"
            "input B 1: 3\noutput Y 0: 4\noutput Y 1: 5\n")), inputs, outputs);
    });
    expect_rejection([&](){
        validate_atom_interface(parse_atom_interface_file(write_atoms(
            "input A 0: 0\ninput A 1: 1\ninput B 0: 2\n"
            "input B 1: 9\noutput Y 0: 4\noutput Y 1: 5\n")), inputs, outputs);
    });
    expect_rejection([&](){
        validate_atom_interface(parse_atom_interface_file(write_atoms(
            "input A 0: 0\ninput A 1: 1\ninput B 0: 2\n"
            "input B 1: 3\noutput Y 0: 4\n")), inputs, outputs);
    });
    expect_rejection([&](){
        validate_atom_interface(parse_atom_interface_file(write_atoms(
            "input A 0: 0\ninput A 1: 1\ninput B 0: 2\n"
            "input B 1: 3\noutput Y 1: 4\noutput Y 0: 5\n")), inputs, outputs);
    });
    std::remove("/tmp/osv-unit-atoms.sidecar");
    std::cout << "MO-SNI subset enumeration and atom interface checks: PASS\n";
    return 0;
}
