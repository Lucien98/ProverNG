/*
 * -----------------------------------------------------------------
 * COMPANY : Ruhr-Universit�t Bochum, Chair for Security Engineering
 * AUTHOR  : Pascal Sasdrich (pascal.sasdrich@rub.de)
 * DOCUMENT: https://doi.org/10.1007/978-3-030-64837-4_26
 *           https://eprint.iacr.org/2020/634.pdf
 * -----------------------------------------------------------------
 *
 * Copyright (c) 2020, Pascal Sasdrich
 *
 * All rights reserved.
 *
 * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
 * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
 * WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
 * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTERS BE LIABLE FOR ANY
 * DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
 * (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
 * LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND
 * ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
 * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
 * SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 * Please see LICENSE and README for license and further instructions.
 */

#ifndef __UTIL_HPP_
#define __UTIL_HPP_

#include "config.hpp"

#include <set>
#include <map>
#include <cmath>
#include <chrono>
#include <vector>
#include <string>
#include <sstream>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <functional>

#ifndef DOUBLE_COMPARE_THRESHOLD
#define DOUBLE_COMPARE_THRESHOLD 0.000001
#endif

/**
 * @brief Definition of supported unary and binary operations.
 */
std::set<std::string> unary   = {"out", "reg", "not", "buf"};
std::set<std::string> binary  = {"and", "nand", "or", "nor", "xor", "xnor"};

/**
 * @brief Definition of possible probe positions for standard and robust probing.
 */
std::set<std::string> rprobes = {"reg", "out"};
std::set<std::string> sprobes = {"in", "ref", "not", "and", "nand", "or", "nor", "xor", "xnor"};

std::vector<std::string>
split(const std::string line, char delimiter)
{
    // Variable declarations
    std::vector<std::string> tokens;
    std::string token;

    // Turn string into stream
    std::stringstream stream(line);

    // Extract tokens from line
    while(getline(stream, token, delimiter)) {
        tokens.push_back(token);
    }

    return tokens;
}

#include <cassert>
struct Combination {
    const int m; // Number of positions in the solution
    std::vector<int> answer; // Current solution, a sorted sequence of length m
    const int max_value;  // Maximum possible value
    int total;

    Combination(int n, const int m)
        : m(m)
        , answer(m)
        , max_value(n - 1)
    {
        total = 0;
        // Copy the first m elements to answer as initial solution
        for (int i = 0; i < m; ++i) {
            answer[i] = i;
        }
    }

    void print() const {
        for (auto e : answer)
            std::cout << e << " ";
        std::cout << std::endl;
    }

    // Increment the value at index, and set right positions to left + 1
    void inc(int index) {
        int x = answer[index];
        for (int i = index; i < m; ++i)
            answer[i] = ++x;
        assert(answer.back() <= max_value);
    }

    const std::vector<int> getAnswer() {
        return answer;
    }

    // Generate next combination, return false if reached the end
    bool next()
    {
        total++;
        for (int i = m - 1, j = 0; i >= 0; --i, ++j) {
            int x = answer[i];
            if (max_value - x > j)   // After incrementing this position, the right j positions can still form a sorted sequence
            {
                inc(i);
                return true;
            }
        }
        return false;
    }
};

#endif // ___UTIL_HPP_
