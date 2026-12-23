/*
 * -----------------------------------------------------------------
 * COMPANY : Ruhr-Universit�t Bochum, Chair for Security Engineering
 * AUTHOR  : Pascal Sasdrich (pascal.sasdrich@rub.de)
 * COMPANY : Beijing Institute of Technology
 * AUTHOR  : Yiming Yang
 * COMPANY : University of Chinese Academy of Sciences
 * AUTHOR  : Feng Zhou
 * DOCUMENT: https://doi.org/10.1007/978-3-030-64837-4_26
 *           https://eprint.iacr.org/2020/634.pdf
 * -----------------------------------------------------------------
 *
 * Copyright (c) 2020, Pascal Sasdrich
 * Copyright (c) 2025, Yiming Yang and Feng Zhou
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

#include <util.hpp>
#include <Silver.hpp>
#include <ExternalProbingSetEnumerator.hpp>
#include <algorithm>
#include <stdexcept>

#include <sylvan/sylvan_ext.h>

using namespace boost;
using namespace sylvan;

/**
 * Implementation of Netlist static class functions.
 */

/* Circuit parsing and graph generation */
Circuit
Silver::parse(const std::string filePath)
{
    std::vector<std::string> tokens, annotations;
    std::string line, token;
    Circuit model;

    std::ifstream description(filePath);

    while(std::getline(description, line))
    {
        tokens = split(line, ' ');

        Node node = add_vertex(model);

        model[node].setType(tokens[0]);

        if (unary.find(tokens[0]) != unary.end()) {
            add_edge(std::stoi(tokens[1]), node, model);
        } else if (binary.find(tokens[0]) != binary.end()) {
            add_edge(std::stoi(tokens[1]), node, model);
            add_edge(std::stoi(tokens[2]), node, model);
        } else if (!(tokens[0] == "in" || tokens[0] == "ref")) {
            std::cerr << "[ERR-PARSER] Unsupported node detected: line #" << node+1 << std::endl;
        }

        if (model[node].getType() == "in" || model[node].getType() == "reg" || model[node].getType() == "out") {
            if (tokens.size() > 2 && tokens[2].find("#") != 0) {
                annotations = split(tokens[2], '_');
                if (annotations.size() == 2) {
                    model[node].setSharing({std::stoi(annotations[0]),std::stoi(annotations[1])});
                } else {
                    std::cerr << "[ERR-PARSER] Unsupported annotations detected: line #" << node+1 << std::endl;
                }
            } else {
                model[node].setSharing({std::stoi(tokens[1]),0});
            }
        }
        // TODO
        if (model[node].getType() == "in") {
            if (tokens.size() > 2 && tokens[2].find("#") != 0) {
                annotations = split(tokens[2], '_');
                if (annotations.size() == 2) {
                    model[node].setField({std::stoi(annotations[1]),0});
                } else {
                    std::cerr << "[ERR-PARSER] Unsupported annotations detected: line #" << node+1 << std::endl;
                }
            } else {
                model[node].setField({std::stoi(tokens[0]),0});
            }
        }
        else if (model[node].getType() == "ref") {
            model[node].setField({-1,-1});
        }
        //
    }

    description.close();

    return model;
}

int Silver::parse_tran(const std::string filePath, std::vector<clockcycle>& cyclelist){
    std::string line;
    std::vector<std::string> tokens;
    bool input, transition;
    unsigned int cyclecount = 0;

    // Open the transition file
    std::ifstream description(filePath);
    
    if(description.fail()){throw std::logic_error(filePath + " not found!");}

    // Parse description line by line
    while(std::getline(description, line)){

        // Check if a new cycle starts
        if(line.find("Cycle ") != std::string::npos){
            input = false, transition = false;

            // Parse number from line
            cyclecount = std::stoi(line.substr(6));

            // Add empty cycles to the cycle list
            for (size_t i = cyclelist.size(); i < cyclecount; i++){
                cyclelist.push_back({});
            }
                    
        // Check if input section starts
        }else if(line.find("inputs:") != std::string::npos){
            input = true, transition = false;

        // Check if transition section starts
        }else if(line.find("transitions:") != std::string::npos){ 
            input = false, transition = true;

        }else{
            if(!line.empty()){

                // Split line in tokens
                tokens = split(line, ' ');

                // Add transitional pair to map
                if(input){
                    cyclelist.back().inputs.push_back(std::tuple<int,int>{std::stoi(tokens[0]), std::stoi(tokens[1])});
                }else if(transition){
                    cyclelist.back().transitions.push_back(std::tuple<int,int>{std::stoi(tokens[0]), std::stoi(tokens[1])});
                }
            }
        }
    }

    // Close the transition file
    description.close();

    return 0;
}

/* Circuit elaboration */
std::map<int, std::vector<Node>>
Silver::elaborate(Circuit &model) {

    std::map<int, std::vector<Node>> sharedInputs;
    std::vector<Node> sorted;
    Node op1, op2;

    boost::topological_sort(model, std::back_inserter(sorted));

    for (auto node = sorted.rbegin(); node != sorted.rend(); ++node) {

        if (unary.find(model[*node].getType()) != unary.end()) {
            op1 = source(*(in_edges(*node, model).first+0), model);
        } else if (binary.find(model[*node].getType()) != binary.end()) {
            op1 = source(*(in_edges(*node, model).first+0), model);
            op2 = source(*(in_edges(*node, model).first+1), model);
        } else if (!(model[*node].getType() == "in" || model[*node].getType() == "ref")) {
            std::cerr << "ERR1: Unsupported node detected. (ELABORATE)" << std::endl;
        }

        model[*node].clearVariables();
        if (model[*node].getType() == "in") {
            model[*node].setFunction(sylvan_ithvar(*node));
        } else if (model[*node].getType() == "ref") {
            model[*node].setFunction(sylvan_ithvar(*node));
        } else if (model[*node].getType() == "out" || model[*node].getType() == "reg" || model[*node].getType() == "buf") {
            model[*node].setFunction(model[op1].getFunction());
        } else if (model[*node].getType() == "not" || model[*node].getType() == "regn") {
            model[*node].setFunction(!model[op1].getFunction());
        } else if (model[*node].getType() == "and") {
            model[*node].setFunction((model[op1].getFunction() & model[op2].getFunction()));
        } else if (model[*node].getType() == "nand") {
            model[*node].setFunction(!(model[op1].getFunction() & model[op2].getFunction()));
        } else if (model[*node].getType() == "or") {
            model[*node].setFunction((model[op1].getFunction() | model[op2].getFunction()));
        } else if (model[*node].getType() == "nor") {
            model[*node].setFunction(!(model[op1].getFunction() | model[op2].getFunction()));
        } else if (model[*node].getType() == "xor") {
            model[*node].setFunction((model[op1].getFunction() ^ model[op2].getFunction()));
        } else if (model[*node].getType() == "xnor") {
            model[*node].setFunction(!(model[op1].getFunction() ^ model[op2].getFunction()));
        } else {
            std::cerr << "ERR2: Unsupported node detected. (ELABORATE)" << std::endl;
        }

        model[*node].clearVariables();
        if (model[*node].getType() == "in") {
            model[*node].addVariables(Bdd::bddVar(*node));
        } else if (model[*node].getType() == "ref") {
            model[*node].addVariables(Bdd::bddVar(*node));
        } else if (unary.find(model[*node].getType()) != unary.end()) {
            model[*node].addVariables(model[op1].getVariables());
        } else if (binary.find(model[*node].getType()) != binary.end()) {
            model[*node].addVariables(model[op1].getVariables());
            model[*node].addVariables(model[op2].getVariables());
        } else {
            std::cerr << "ERR: Unsupported node detected. (ELABORATE)" << std::endl;
        }

        model[*node].clearRegisters();
        if (model[*node].getType() == "in") {
            model[*node].addRegisters(Bdd::bddVar(*node));
        } else if (model[*node].getType() == "ref") {
            model[*node].addRegisters(Bdd::bddVar(*node));
        } else if (unary.find(model[*node].getType()) != unary.end()) {
            if (model[op1].getType() == "reg" || model[op1].getType() == "regn")  model[*node].addRegisters(Bdd::bddVar(op1));
            else                                                                  model[*node].addRegisters(model[op1].getRegisters());
        } else if (binary.find(model[*node].getType()) != binary.end()) {
            if (model[op1].getType() == "reg" || model[op1].getType() == "regn")  model[*node].addRegisters(Bdd::bddVar(op1));
            else                                                                  model[*node].addRegisters(model[op1].getRegisters());
            if (model[op2].getType() == "reg" || model[op2].getType() == "regn")  model[*node].addRegisters(Bdd::bddVar(op2));
            else                                                                  model[*node].addRegisters(model[op2].getRegisters());
        } else {
            std::cerr << "ERR: Unsupported node detected. (ELABORATE)" << std::endl;
        }
        // TODO 
        if (model[*node].getType() != "in" && model[*node].getType() != "ref") {
            if (unary.find(model[*node].getType()) != unary.end()) {
                model[*node].setField(model[op1].getField());
            }
            else if (binary.find(model[*node].getType()) != binary.end()) {
                if (model[op1].getField().first == -1) {
                    model[*node].setField({model[op2].getField().first, model[op1].getField().second});
                }
                else if (model[op2].getField().first == -1) {
                    model[*node].setField({model[op1].getField().first, model[op2].getField().second});
                }
                else {
                    if (model[op1].getField().first == model[op2].getField().first) {
                        model[*node].setField({model[op1].getField().first, 0});
                    }
                    else {
                        if (model[op1].getField().second != model[op2].getField().second) {
                            if (model[op1].getField().second == -1) {
                                model[*node].setField({model[op2].getField().first, 0});
                            }
                            else {
                                model[*node].setField({model[op1].getField().first, 0});
                            }
                        }
                        else {
                            model[*node].setField({-2, 0});
                            //printf("%ld \n", *node);
                        }
                    }
                }
            }
        }
        //
        if (model[*node].getType() == "in") {
            sharedInputs[model[*node].getSharing().first].push_back(*node);
        }
        
    }

    return sharedInputs;
}

/* Uniformity check */
bool
Silver::check_Uniform(Circuit &model)
{
    LACE_ME;

    int varcount = 0;
    for (auto node = vertices(model).first; node != vertices(model).second; node++)
        if (model[*node].getType() == "in" || model[*node].getType() == "ref") varcount++;

    std::vector<Bdd> inputs, outputs;
    for (auto gate = vertices(model).first; gate != vertices(model).second; ++gate) {
        if (model[*gate].getType() == "in" || model[*gate].getType() == "ref") inputs.push_back(model[*gate].getFunction());
        if (model[*gate].getType() == "out") outputs.push_back(model[*gate].getFunction());
    }

    if (inputs.size() == outputs.size()) {

        std::vector<uint32_t> from(inputs.size()), to(inputs.size());
        for (int index = 0; index < inputs.size(); index++) {
            from[index] = inputs[index].TopVar(); to[index] = 2 * index;
        }

        std::vector<Bdd> relations(outputs.size());
        std::vector<BddSet> variables(outputs.size());

        for (int index = 0; index < outputs.size(); index++) {
            relations[index] = (outputs[index].Permute(from, to) ^ sylvan_nithvar(2 * index + 1));
            variables[index] = (outputs[index].Support());
        }

        for (int index = relations.size() - 1; index >= 0; index--) {
            for (int r = 0; r < index; r++) {
                BddSet curr = variables[r]; curr.remove(variables[index]);

                if (curr.size() != variables[r].size()) {

                    relations[r] &= relations[index]; relations.erase(relations.begin() + index);
                    variables[r].add(variables[index]); variables.erase(variables.begin() + index);
                    break;
                }
            }
        }

        Bdd states = Bdd::bddOne().RelNext(relations[0], BddSet(sylvan_false));
        for (int index = 1; index < relations.size(); index++) {
            states &= Bdd::bddOne().RelNext(relations[index], BddSet(sylvan_false));
        }

        return (mtbdd_satcountln(states.GetBDD(), outputs.size()) == outputs.size());

    } else {
        std::map<int, std::vector<Node>> shares;
        for (auto node = vertices(model).first; node != vertices(model).second; node++) {
            if (model[*node].getType() == "out") shares[model[*node].getSharing().first].push_back(*node);
        }

        std::vector<std::vector<Bdd>> intra(shares.size());
        for (int idx = 0; idx < shares.size(); idx++) {
            for (int comb = 1; comb < ((1 << shares[idx].size()) - 1); comb++) {
                intra[idx].push_back(sylvan::sylvan_false);
                for (int elem = 0; elem < shares[idx].size(); elem++) {
                    if (comb & (1 << elem)) intra[idx].back() ^= model[shares[idx][elem]].getFunction();
                }
                if (abs(mtbdd_satcountln(intra[idx].back().GetBDD(), varcount) - varcount + 1) > DOUBLE_COMPARE_THRESHOLD) return false;
            }
        }

        return inter_vector_combinations_xor(intra, 0, Bdd::bddZero(), varcount);
    }
}

/* Probing security */
std::vector<Node>
Silver::check_Probing(Circuit &model, std::vector<clockcycle>& cycles, std::map<int, Probes> inputs, const int probingOrder, const bool robustModel, const bool transitionalModel)
{
    LACE_ME;
    size_t input_probe = 0;
    bool feedback_found = false;

    std::vector<Node> positions = (robustModel) ? get_nodes_of_types(model, rprobes) : get_nodes_of_types(model, sprobes);

    int minimal = get_minimal_sharing(inputs);

    if (probingOrder == 0 || inputs[minimal].size() < 2 || inputs[minimal].size() < probingOrder) return inputs[minimal];

    std::vector<Bdd> secrets(1 << inputs.size());
    for (int index = 0; index < inputs.size(); index++) {
        secrets[index] = model[inputs[index][0]].getFunction();
        for (int elem = 1; elem < inputs[index].size(); elem++) secrets[index] ^= model[inputs[index][elem]].getFunction();
    }

    for (int comb = inputs.size() + 1; comb < (1 << inputs.size()); comb++) {
        secrets[comb-1] = Bdd::bddOne();
        for (int elem = 0; elem < inputs.size(); elem++) if (comb & (1 << elem)) secrets[comb-1] &= secrets[elem];
    }

    int varcount = 0, feedback_probe = 0;
    for (auto node = vertices(model).first; node != vertices(model).second; node++)
        if (model[*node].getType() == "in" || model[*node].getType() == "ref") varcount++;

    for (int order = 0; order < probingOrder; order++) {
        std::vector<Node> probes(order + 1);
        std::vector<bool> bitmask(positions.size()); std::fill(bitmask.begin(), bitmask.begin() + (order + 1), true);
        do {
            int probe = 0; for (int idx = 0; idx < bitmask.size(); idx++) if (bitmask[idx]) probes[probe++] = positions[idx];

            if (robustModel) {

                Bdd observation = model[probes[0]].getRegisters();
                for (int probe = 1; probe < probes.size(); probe++)
                    observation &= model[probes[probe]].getRegisters();

                std::vector<uint32_t> extended = BddSet(observation).toVector();

                // Model transitional leakage 
                if(transitionalModel){

                    // Set of transitional probes per clock cycle
                    std::vector<std::vector<uint32_t>> glitch_probes, transitional_probes;
                    glitch_probes.resize(cycles.size());   
                    transitional_probes.resize(cycles.size());
                    // Perform glitch-extension on feedbacks
                    for(int elem = 0; elem < extended.size(); elem++){
                            
                        // Check if the probe is placed on a primary input
                        if(model[extended[elem]].getType() == "in"){
                            feedback_found = false;

                            // Iterate through all entires of the transition list
                            for(int cyclecount = 0; cyclecount < cycles.size(); cyclecount++){
                                for(std::tuple<int,int> list_entry : cycles[cyclecount].transitions){
                                        
                                    if(extended[elem] == std::get<0>(list_entry)){
                                        feedback_found = true;
                                        feedback_probe = std::get<1>(list_entry);

                                        if(model[feedback_probe].getType() == "reg"){
                                            glitch_probes[cyclecount].push_back(feedback_probe);
                                        }else{

                                            // Glitch-extend the feedback and the resulting probes to the probing list
                                            Bdd feedback_observation = model[std::get<1>(list_entry)].getRegisters();
                                            std::vector<uint32_t> feedback_extended = BddSet(feedback_observation).toVector();

                                            for(int feedback_elem = 0; feedback_elem < feedback_extended.size(); feedback_elem++){
                                                glitch_probes[cyclecount].push_back(feedback_extended[feedback_elem]);
                                            }
                                        }

                                        break;
                                    }
                                }
                                
                                if(!feedback_found){
                                    glitch_probes[cyclecount].push_back(extended[elem]);
                                }
                            }
                        }else{
                            for(int cyclecount = 0; cyclecount < cycles.size(); cyclecount++){
                                glitch_probes[cyclecount].push_back(extended[elem]);
                            }
                        }
                    }

                    // Perform transition-extension on registers
                    for(int cyclecount = 0; cyclecount < cycles.size(); cyclecount++){
                        for(int elem = 0; elem < glitch_probes[cyclecount].size(); elem++){
                                
                            // Search for register outputs and add its inputs
                            if(model[glitch_probes[cyclecount][elem]].getType() == "reg"){
                                    
                                // Get register input
                                input_probe = source(*(in_edges(glitch_probes[cyclecount][elem], model).first), model);

                                // Ignore buffers
                                while(model[input_probe].getType() == "buf"){input_probe = source(*(in_edges(input_probe, model).first), model);}

                                // Add a probe on the feedback signal if the register input is primary input
                                if(model[input_probe].getType() == "in"){
                                    feedback_found = false;

                                    for(std::tuple<int,int> list_entry : cycles[cyclecount].transitions){
                                        if(input_probe == std::get<0>(list_entry)){
                                            feedback_found = true;

                                            transitional_probes[cyclecount].push_back(std::get<1>(list_entry));
                                            break;
                                        }
                                    }

                                    if(!feedback_found){ 
                                        transitional_probes[cyclecount].push_back(input_probe);
                                    }
                                }else{
                                    transitional_probes[cyclecount].push_back(input_probe);
                                }
                            }
                            
                            // Keep the probe on the register output
                            transitional_probes[cyclecount].push_back(glitch_probes[cyclecount][elem]); 
                        }
                    }

                    // Perform transition-extension on primary inputs
                    for(int cyclecount = 0; cyclecount < cycles.size(); cyclecount++){
                        for(int elem = 0; elem < transitional_probes[cyclecount].size(); elem++){

                            // Check if probe is placed on a primary input
                            if(model[transitional_probes[cyclecount][elem]].getType() == "in" || model[transitional_probes[cyclecount][elem]].getType() == "ref"){
                                
                                // Iterate through all entires of the input list
                                for(std::tuple<int,int> list_entry : cycles[cyclecount].inputs){
                                    
                                    // Check if one of the probes is the element in the list entry                    
                                    if(transitional_probes[cyclecount][elem] == std::get<0>(list_entry)){

                                        // Replace the probe
                                        transitional_probes[cyclecount][elem] = std::get<1>(list_entry);
                                        break;
                                    }
                                }
                            }
                        }
                    }

                    for(int cyclecount = 0; cyclecount < cycles.size(); cyclecount++){
                        for(int elem = 0; elem < transitional_probes[cyclecount].size(); elem++){

                            // Check if probe is placed on a primary input
                            if(model[transitional_probes[cyclecount][elem]].getType() == "in" || model[transitional_probes[cyclecount][elem]].getType() == "ref"){
                                
                                // Iterate through all entires of the input list
                                for(std::tuple<int,int> list_entry : cycles[cyclecount].transitions){
                                    
                                    // Check if one of the probes is the element in the list entry                    
                                    if(transitional_probes[cyclecount][elem] == std::get<0>(list_entry)){

                                        // Replace the probe
                                        transitional_probes[cyclecount].push_back(std::get<1>(list_entry));
                                        break;
                                    }
                                }
                            }
                        }

                        std::sort(transitional_probes[cyclecount].begin(), transitional_probes[cyclecount].end());
                        transitional_probes[cyclecount].erase(unique(transitional_probes[cyclecount].begin(), transitional_probes[cyclecount].end() ), transitional_probes[cyclecount].end() );
                    }

                    for(int cyclecount = 0; cyclecount < cycles.size(); cyclecount++){
						for (int comb = 1ull; comb < (1ull << transitional_probes[cyclecount].size()); comb++) {
							observation = sylvan::sylvan_true;
							for (int elem = 0; elem < transitional_probes[cyclecount].size(); elem++)
								if (comb & (1 << elem)) observation &= model[transitional_probes[cyclecount][elem]].getFunction();

							bool independent = true;
							for (int idx = 0; idx < secrets.size() && independent; idx++) independent &= CALL(mtbdd_statindependence, observation.GetBDD(), varcount, secrets[idx].GetBDD(), varcount);
							if (!independent) {
								cycles[cyclecount].probe = 1;
								return probes;
							}
						}
                    }
                }else{

					for (int comb = 1; comb < (1 << extended.size()); comb++) {
						observation = sylvan::sylvan_true;
						for (int elem = 0; elem < extended.size(); elem++)
							if (comb & (1 << elem)) observation &= model[extended[elem]].getFunction();

						bool independent = true;
						for (int idx = 0; idx < secrets.size() && independent; idx++) independent &= CALL(mtbdd_statindependence, observation.GetBDD(), varcount, secrets[idx].GetBDD(), varcount);
						if (!independent) return probes;
					}
                }
            } else {
                Bdd observation = model[probes[0]].getFunction();
                for (int probe = 1; probe < probes.size(); probe++)
                    observation &= model[probes[probe]].getFunction();

                bool independent = true;
                for (int idx = 0; idx < secrets.size() && independent; idx++) independent &= CALL(mtbdd_statindependence, observation.GetBDD(), varcount, secrets[idx].GetBDD(), varcount);
                //for (int idx = 0; idx < secrets.size(); idx++) independent &= SYNC(mtbdd_statindependence);
                if (!independent) return probes;
            }
        } while (std::prev_permutation(bitmask.begin(), bitmask.end()));
    }

    return inputs[minimal];
}

/* Non-interference */
std::vector<Node>
Silver::check_NI(Circuit &model, std::map<int, Probes> inputs, const int probingOrder, const bool robustModel)
{
    LACE_ME;

    std::vector<Node> positions = (robustModel) ? get_nodes_of_types(model, rprobes) : get_nodes_of_types(model, sprobes);

    int minimal = get_minimal_sharing(inputs);

    if (probingOrder == 0 || inputs[minimal].size() < 2 || inputs[minimal].size() < probingOrder) return inputs[minimal];

    Bdd variables = Bdd::bddOne();
    for (int index = 0; index < inputs.size(); index++)
        for (int elem = 0; elem < inputs[index].size(); elem++) variables &= model[inputs[index][elem]].getFunction();
    std::vector<uint32_t> secvar = BddSet(variables).toVector();

    int varcount = 0;
    for (auto node = vertices(model).first; node != vertices(model).second; node++)
        if (model[*node].getType() == "in" || model[*node].getType() == "ref") varcount++;

    for (int order = 1; order <= probingOrder; order++) {
        int nothit=0,hit=0;
        std::vector<Node> probes(order);
        std::vector<bool> probemask(positions.size()); std::fill(probemask.begin(), probemask.begin() + order, true);
        do {
            int probe = 0; for (int idx = 0; idx < probemask.size(); idx++) if (probemask[idx]) probes[probe++] = positions[idx];

            if (robustModel) {
                Bdd observation = model[probes[0]].getRegisters();
                for (int probe = 1; probe < probes.size(); probe++)
                    observation &= model[probes[probe]].getRegisters();

                std::vector<uint32_t> extended = BddSet(observation).toVector();

                std::set<uint32_t> simulation_set;//bugfix

                for (int comb = 1; comb < (1 << extended.size()); comb++) {
                    observation = sylvan::sylvan_true;
                    for (int elem = 0; elem < extended.size(); elem++)
                        if (comb & (1 << elem)) observation &= model[extended[elem]].getFunction();

                    std::vector<std::vector<Node>> shares(inputs.size());
                    std::vector<uint32_t> variables = BddSet(observation.Support()).toVector();
                    for (int var = variables.size() - 1; var >= 0; var--) {
                        for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                            if (std::find(inputs[idx].begin(), inputs[idx].end(), variables[var]) != inputs[idx].end()) {
                                shares[idx].push_back(variables[var]); break;
                            }
                        }
                    }

                    //TODO 约简
                    std::set<int> fields;
                    for (int probe = 0; probe < probes.size(); probe++) {
                        if (model[probes[probe]].getField().first >= 0)
                            fields.insert(model[probes[probe]].getField().first);
                    }

                    if (fields.size() > 0){
                        bool independent = false;
                        std::vector<uint32_t> combination, complement;

                        for (int node = 0; node < variables.size(); node++) {
                            if (fields.find(model[variables[node]].getField().first) != fields.end()) {
                                combination.push_back(variables[node]);
                            }
                        }

                        bool inset=true;//new trivial_solution
                        for (int i=0;i<shares.size();i++){
                            for (int j=0;j<shares[i].size();j++){
                                if(simulation_set.find(shares[i][j])==simulation_set.end()){
                                    inset=false;
                                    break;
                                }
                            }
                        }
                        if (inset){
                            continue;
                        }

                        independent = true;
                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);

                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                        if (independent) {
                            hit++;
                            simulation_set.insert(combination.begin(),combination.end());
                            continue;
                        } else {
                            nothit++;
                        }
                    }
                    //
                    std::vector<std::vector<Bdd>> intra(shares.size());
                    for (int idx = 0; idx < shares.size(); idx++) {
                        for (int comb = 0; comb < (1 << shares[idx].size()); comb++) {
                            if (__builtin_popcount(comb) <= order) {
                                intra[idx].push_back(sylvan::sylvan_true);
                                for (int elem = 0; elem < shares[idx].size(); elem++)
                                    if (comb & (1 << elem)) intra[idx][intra[idx].size() - 1] &= model[shares[idx][elem]].getFunction();
                            }
                        }
                    }

                    std::vector<Bdd> inter; inter_vector_combinations_and(intra, 0, Bdd::bddOne(), inter);

                    bool independent = false;

                    for (int idx = 0; idx < inter.size() && !independent; idx++) {
                        independent = true;
                            std::vector<uint32_t> combination = BddSet(inter[idx]).toVector(), complement;

                            bool inset=true;//new trivial_solution
                            for (int i=0;i<shares.size();i++){
                                for (int j=0;j<shares[i].size();j++){
                                    if(simulation_set.find(shares[i][j])==simulation_set.end()){
                                        inset=false;
                                        break;
                                    }
                                }
                            }
                            if (inset){
                                continue;
                            }
                            
                            for (int elem = 0; elem < secvar.size(); elem++)
                                if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                    complement.push_back(secvar[elem]);
                            
                            for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                                Bdd simulate = observation;
                                for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                                for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                    Bdd free  = sylvan::sylvan_true;
                                    for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                    independent &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                                }
                            }
                            if (independent){
                                simulation_set.insert(combination.begin(),combination.end());
                            }
                        }
                        if (!independent) return probes;
                    }
                std::vector<std::vector<Node>> shares(inputs.size());
                bool trivial_solution = true;
                for (auto var = simulation_set.begin(); var != simulation_set.end(); var++) {
                    for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                        if (std::find(inputs[idx].begin(), inputs[idx].end(), *var) != inputs[idx].end()) {
                            shares[idx].push_back(*var); trivial_solution &= (shares[idx].size() <= order); break;
                        }
                    }
                }
                if(!trivial_solution){
                    return probes;
                }
            } else {
                Bdd observation = model[probes[0]].getFunction();
                for (int probe = 1; probe < probes.size(); probe++) observation &= model[probes[probe]].getFunction();

                bool trivial_solution = true;
                std::vector<std::vector<Node>> shares(inputs.size());
                std::vector<uint32_t> variables = BddSet(observation.Support()).toVector();
                for (int var = variables.size() - 1; var >= 0; var--) {
                    for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                        if (std::find(inputs[idx].begin(), inputs[idx].end(), variables[var]) != inputs[idx].end()) {
                            shares[idx].push_back(variables[var]); trivial_solution &= (shares[idx].size() <= order); break;
                        }
                    }
                }

                if (!trivial_solution) {
                    //TODO 约简
                    std::set<int> fields;
                    for (int probe = 0; probe < probes.size(); probe++) {
                        if (model[probes[probe]].getField().first >= 0)
                            fields.insert(model[probes[probe]].getField().first);
                    }

                    if (fields.size() > 0){
                        bool independent = false;
                        std::vector<uint32_t> combination, complement;

                        for (int node = 0; node < variables.size(); node++) {
                            if (fields.find(model[variables[node]].getField().first) != fields.end()) {
                                combination.push_back(variables[node]);
                            }
                        }
                        independent = true;
                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);
                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                        if (independent) {
                            hit++;
                            continue;
                        } else {
                            nothit++;
                        }
                    }
                    //

                    std::vector<std::vector<Bdd>> intra(shares.size());
                    for (int idx = 0; idx < shares.size(); idx++) {
                        for (int comb = 0; comb < (1 << shares[idx].size()); comb++) {
                            if (__builtin_popcount(comb) <= order) {
                                intra[idx].push_back(sylvan::sylvan_true);
                                for (int elem = 0; elem < shares[idx].size(); elem++)
                                    if (comb & (1 << elem)) intra[idx][intra[idx].size() - 1] &= model[shares[idx][elem]].getFunction();
                            }
                        }
                    }

                    std::vector<Bdd> inter; inter_vector_combinations_and(intra, 0, Bdd::bddOne(), inter);

                    bool independent = false;

                    for (int idx = 0; idx < inter.size() && !independent; idx++) {
                        independent = true;
                        std::vector<uint32_t> combination = BddSet(inter[idx]).toVector(), complement;

                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())//TODO !!!
                                complement.push_back(secvar[elem]);
                        
                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                    }

                    if (!independent) return probes;
                }
            }
        } while (std::prev_permutation(probemask.begin(), probemask.end()));
        printf("nothit:%d,hit:%d\n",nothit,hit);
    }

    return inputs[minimal];
}

/* Strong Non-interference */
std::vector<Node>
Silver::check_SNI(Circuit &model, std::map<int, Probes> inputs, const int probingOrder, const bool robustModel)
{
    LACE_ME;

    std::vector<Node> positions = (robustModel) ? get_nodes_of_types(model, rprobes) : get_nodes_of_types(model, sprobes);

    for (auto gate = vertices(model).first; gate != vertices(model).second; gate++)
        if (!robustModel && model[*gate].getType() == "out") positions.push_back(*gate);

    int minimal = get_minimal_sharing(inputs);

    if (probingOrder == 0 || inputs[minimal].size() < 2 || inputs[minimal].size() < probingOrder) return inputs[minimal];

    Bdd variables = Bdd::bddOne();
    for (int index = 0; index < inputs.size(); index++)
        for (int elem = 0; elem < inputs[index].size(); elem++) variables &= model[inputs[index][elem]].getFunction();
    std::vector<uint32_t> secvar = BddSet(variables).toVector();

    int varcount = 0;
    for (auto node = vertices(model).first; node != vertices(model).second; node++)
        if (model[*node].getType() == "in" || model[*node].getType() == "ref") varcount++;

    for (int order = 1; order <= probingOrder; order++) {
        int nothit=0,hit=0;
        std::vector<Node> probes(order);
        std::vector<bool> probemask(positions.size()); std::fill(probemask.begin(), probemask.begin() + order, true);
        int do_time=0;
        do {  
            int probe = 0; for (int idx = 0; idx < probemask.size(); idx++) if (probemask[idx]) probes[probe++] = positions[idx];

            int outputs = 0; for (int probe = 0; probe < probes.size(); probe++) if(model[probes[probe]].getType() == "out") outputs++;

            if (robustModel) {
                Bdd observation = model[probes[0]].getRegisters();
                for (int probe = 1; probe < probes.size(); probe++)
                    observation &= model[probes[probe]].getRegisters();

                std::vector<uint32_t> extended = BddSet(observation).toVector();

                std::set<uint32_t> simulation_set;

                for (int comb = 1; comb < (1 << extended.size()); comb++) {
                    observation = sylvan::sylvan_true;
                    for (int elem = 0; elem < extended.size(); elem++)
                        if (comb & (1 << elem)) observation &= model[extended[elem]].getFunction();

                    std::vector<std::vector<Node>> shares(inputs.size());
                    std::vector<uint32_t> variables = BddSet(observation.Support()).toVector();
                    for (int var = variables.size() - 1; var >= 0; var--) {
                        for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                            if (std::find(inputs[idx].begin(), inputs[idx].end(), variables[var]) != inputs[idx].end()) {
                                shares[idx].push_back(variables[var]); break;
                            }
                        }
                    }
                    //TODO 约简
                    std::set<int> fields;
                    for (int probe = 0; probe < probes.size(); probe++) {
                        if (model[probes[probe]].getField().first >= 0 && model[probes[probe]].getType() != "out")
                            fields.insert(model[probes[probe]].getField().first);
                    }

                    if (fields.size() > 0){
                        bool independent = false;
                        std::vector<uint32_t> combination, complement;

                        for (int node = 0; node < variables.size(); node++) {
                            if (fields.find(model[variables[node]].getField().first) != fields.end()) {
                                combination.push_back(variables[node]);
                            }
                        }
                        
                        independent = true;

                        bool inset=true;//new trivial_solution
                        for (int i=0;i<shares.size();i++){
                            for (int j=0;j<shares[i].size();j++){
                                if(simulation_set.find(shares[i][j])==simulation_set.end()){
                                    inset=false;
                                    break;
                                }
                            }
                        }
                        if (inset){
                            continue;
                        }

                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);
                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                        if (independent) {
                            hit++;
                            simulation_set.insert(combination.begin(),combination.end());
                            continue;
                        } else {
                            nothit++;
                        }
                    }
                    //

                    std::vector<std::vector<Bdd>> intra(shares.size());
                    for (int idx = 0; idx < shares.size(); idx++) {
                        for (int comb = 0; comb < (1 << shares[idx].size()); comb++) {
                            if (__builtin_popcount(comb) <= (order - outputs)) {
                                intra[idx].push_back(sylvan::sylvan_true);
                                for (int elem = 0; elem < shares[idx].size(); elem++)
                                    if (comb & (1 << elem)) intra[idx][intra[idx].size() - 1] &= model[shares[idx][elem]].getFunction();
                            }
                        }
                    }
                    
                    std::vector<Bdd> inter; inter_vector_combinations_and(intra, 0, Bdd::bddOne(), inter);
                        
                    bool independent = false;

                    for (int idx = 0; idx < inter.size() && !independent; idx++) {
                        std::vector<uint32_t> combination = BddSet(inter[idx]).toVector(), complement; independent = true;

                        bool inset=true;//new trivial_solution
                        for (int i=0;i<shares.size();i++){
                            for (int j=0;j<shares[i].size();j++){
                                if(simulation_set.find(shares[i][j])==simulation_set.end()){
                                    inset=false;
                                    break;
                                }
                            }
                        }
                        if (inset){
                            continue;
                        }

                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);

                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent  &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }   
                        }
                        if (independent){
                            simulation_set.insert(combination.begin(),combination.end());
                        }
                    }
                    if (!independent) return probes;
                }
                std::vector<std::vector<Node>> shares(inputs.size());
                bool trivial_solution = true;
                for (auto var = simulation_set.begin(); var != simulation_set.end(); var++) {
                    for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                        if (std::find(inputs[idx].begin(), inputs[idx].end(), *var) != inputs[idx].end()) {
                            shares[idx].push_back(*var); trivial_solution &= (shares[idx].size() <= (order - outputs)); break;
                        }
                    }
                }
                if(!trivial_solution){
                    return probes;
                }
            } else {
                Bdd observation = model[probes[0]].getFunction();
                for (int probe = 1; probe < probes.size(); probe++) observation &= model[probes[probe]].getFunction();

                bool trivial_solution = true;
                std::vector<std::vector<Node>> shares(inputs.size());
                std::vector<uint32_t> variables = BddSet(observation.Support()).toVector();
                for (int var = variables.size() - 1; var >= 0; var--) {
                    for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                        if (std::find(inputs[idx].begin(), inputs[idx].end(), variables[var]) != inputs[idx].end()) {
                            shares[idx].push_back(variables[var]); trivial_solution &= (shares[idx].size() <= (order - outputs)); break;
                        }
                    }
                }

                if (!trivial_solution) {
                    //TODO 约简
                    std::set<int> fields;
                    for (int probe = 0; probe < probes.size(); probe++) {
                        if (model[probes[probe]].getField().first >= 0 && model[probes[probe]].getType() != "out")
                            fields.insert(model[probes[probe]].getField().first);
                    }

                    if (fields.size() > 0){
                        bool independent = false;
                        std::vector<uint32_t> combination, complement;

                        for (int node = 0; node < variables.size(); node++) {
                            if (fields.find(model[variables[node]].getField().first) != fields.end()) {
                                combination.push_back(variables[node]);
                            }
                        }
                        independent = true;
                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);
                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                        if (independent) {
                            hit++;
                            continue;
                        } else {
                            nothit++;
                        }
                    }
                    //

                    std::vector<std::vector<Bdd>> intra(shares.size());
                    for (int idx = 0; idx < shares.size(); idx++) {
                        for (int comb = 0; comb < (1 << shares[idx].size()); comb++) {
                            if (__builtin_popcount(comb) <= (order - outputs)) {
                                intra[idx].push_back(sylvan::sylvan_true);
                                for (int elem = 0; elem < shares[idx].size(); elem++)
                                    if (comb & (1 << elem)) intra[idx][intra[idx].size() - 1] &= model[shares[idx][elem]].getFunction();
                            }
                        }
                    }

                    std::vector<Bdd> inter; inter_vector_combinations_and(intra, 0, Bdd::bddOne(), inter);

                    bool independent = false;

                    for (int idx = 0; idx < inter.size() && !independent; idx++) {
                        std::vector<uint32_t> combination = BddSet(inter[idx]).toVector(), complement; independent = true;

                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);
                        
                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent  &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                    }
                    
                    if (!independent) return probes;
                }
            }
        } while (std::prev_permutation(probemask.begin(), probemask.end()));
        printf("nothit:%d,hit:%d\n",nothit,hit);
    }

    return inputs[minimal];
}

/* Probe-Isolating Non-interference */
std::vector<Node>
Silver::check_PINI(Circuit &model, std::map<int, Probes> inputs, const int probingOrder, const bool robustModel)
{
    LACE_ME;

    std::vector<Node> positions = (robustModel) ? get_nodes_of_types(model, rprobes) : get_nodes_of_types(model, sprobes);

    for (auto gate = vertices(model).first; gate != vertices(model).second; gate++)
        if (!robustModel && model[*gate].getType() == "out") positions.push_back(*gate);

    int minimal = get_minimal_sharing(inputs);

    if (probingOrder == 0 || inputs[minimal].size() < 2 || inputs[minimal].size() < probingOrder) return inputs[minimal];

    Bdd variables = Bdd::bddOne();
    for (int index = 0; index < inputs.size(); index++)
        for (int elem = 0; elem < inputs[index].size(); elem++) variables &= model[inputs[index][elem]].getFunction();
    std::vector<uint32_t> secvar = BddSet(variables).toVector();

    int varcount = 0;
    for (auto node = vertices(model).first; node != vertices(model).second; node++)
        if (model[*node].getType() == "in" || model[*node].getType() == "ref") varcount++;

    for (int order = 1; order <= probingOrder; order++) {
        int nothit=0,hit=0;
        std::vector<Node> probes(order);
        std::vector<bool> probemask(positions.size()); std::fill(probemask.begin(), probemask.begin() + order, true);
        do {
            int probe = 0; for (int idx = 0; idx < probemask.size(); idx++) if (probemask[idx]) probes[probe++] = positions[idx];

            int outputs = 0; for (int probe = 0; probe < probes.size(); probe++) if(model[probes[probe]].getType() == "out") outputs++;

            std::set<int> odomains;
            for (int probe = 0; probe < probes.size(); probe++)
                if(model[probes[probe]].getType() == "out") odomains.insert(model[probes[probe]].getSharing().second);

            if (robustModel) {
                Bdd observation = model[probes[0]].getRegisters();
                for (int probe = 1; probe < probes.size(); probe++)
                    observation &= model[probes[probe]].getRegisters();

                std::vector<uint32_t> extended = BddSet(observation).toVector();

                std::set<uint32_t> simulation_set;

                for (int comb = 1; comb < (1 << extended.size()); comb++) {
                    observation = sylvan::sylvan_true;
                    for (int elem = 0; elem < extended.size(); elem++)
                        if (comb & (1 << elem)) observation &= model[extended[elem]].getFunction();

                    std::vector<std::vector<Node>> shares(inputs.size());
                    std::vector<uint32_t> variables = BddSet(observation.Support()).toVector();
                    for (int var = variables.size() - 1; var >= 0; var--) {
                        for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                            if (std::find(inputs[idx].begin(), inputs[idx].end(), variables[var]) != inputs[idx].end()) {
                                shares[idx].push_back(variables[var]); break;
                            }
                        }
                    }

                    std::set<int> domains;
                    for (int idx = 0; idx < shares.size(); idx++)
                        for (int elem = 0; elem < shares[idx].size(); elem++) domains.insert(model[shares[idx][elem]].getSharing().second);
                    domains.insert(odomains.begin(), odomains.end());

                    //Idomains TODO
                    std::set<int> idomains;
                    for (int probe = 0; probe < probes.size(); probe++) {
                        if (model[probes[probe]].getType() != "out" && model[probes[probe]].getField().first >= 0)
                            idomains.insert(model[probes[probe]].getField().first);
                    }
                    domains.clear();
                    domains.insert(odomains.begin(), odomains.end());
                    domains.insert(idomains.begin(), idomains.end());
                    if (domains.size() <= order){//always true, untill bug
                        bool independent = false;
                        std::vector<uint32_t> combination, complement;
                        for (int node = 0; node < variables.size(); node++) {
                            if (domains.find(model[variables[node]].getField().first) != domains.end()) {
                                combination.push_back(variables[node]);
                            }
                        }
                        independent = true;
                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);
                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();
                                independent  &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                        if (independent) {
                            simulation_set.insert(combination.begin(),combination.end());
                            hit++;
                            continue;
                        } else {
                            nothit++;
                        }
                    }
                    //
                    std::vector<std::vector<Bdd>> intra(shares.size());
                    for (int idx = 0; idx < shares.size(); idx++) {
                        for (int comb = 0; comb < (1 << shares[idx].size()); comb++) {
                            if (__builtin_popcount(comb) <= order) {
                                intra[idx].push_back(sylvan::sylvan_true);
                                for (int elem = 0; elem < shares[idx].size(); elem++)
                                    if (comb & (1 << elem)) intra[idx][intra[idx].size() - 1] &= model[shares[idx][elem]].getFunction();
                            }
                        }
                    }

                    std::vector<Bdd> inter; inter_vector_combinations_and(intra, 0, Bdd::bddOne(), inter);
                    bool independent = false;

                    for (int idx = 0; idx < inter.size() && !independent; idx++) {
                        std::vector<uint32_t> combination = BddSet(inter[idx]).toVector(), complement;

                        domains.clear();
                        for (int idx = 0; idx < combination.size(); idx++)
                            for (int elem = 0; elem < combination.size(); elem++) domains.insert(model[combination[elem]].getSharing().second);
                        domains.insert(odomains.begin(), odomains.end());

                        if (domains.size() <= order) {
                            independent = true;

                            for (int elem = 0; elem < secvar.size(); elem++)
                                if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                    complement.push_back(secvar[elem]);
                                
                            for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                                Bdd simulate = observation;
                                for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                                for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                    Bdd free  = sylvan::sylvan_true;
                                    for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();
                                    independent  &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                                    }
                                }
                                if (independent){
                                    simulation_set.insert(combination.begin(),combination.end());
                                }
                            }
                        }
                    if (!independent) return probes;
                }
                std::set<int> total_domains;
                for (auto idx = simulation_set.begin(); idx != simulation_set.end(); idx++)
                    total_domains.insert(model[*idx].getSharing().second);
                total_domains.insert(odomains.begin(), odomains.end());
                if(total_domains.size() > order){
                    return probes;
                }
            } else {
                Bdd observation  = model[probes[0]].getFunction();
                for (int probe = 1; probe < probes.size(); probe++) observation &= model[probes[probe]].getFunction();

                std::vector<std::vector<Node>> shares(inputs.size());
                std::vector<uint32_t> variables = BddSet(observation.Support()).toVector();
                for (int var = variables.size() - 1; var >= 0; var--) {
                    for (int idx = inputs.size() - 1; idx >= 0; idx--) {
                        if (std::find(inputs[idx].begin(), inputs[idx].end(), variables[var]) != inputs[idx].end()) {
                            shares[idx].push_back(variables[var]); break;
                        }
                    }
                }

                std::set<int> domains;
                for (int idx = 0; idx < shares.size(); idx++)
                    for (int elem = 0; elem < shares[idx].size(); elem++) domains.insert(model[shares[idx][elem]].getSharing().second);
                domains.insert(odomains.begin(), odomains.end());

                if (domains.size() > order) {
                    //Idomains TODO
                    std::set<int> idomains;
                    for (int probe = 0; probe < probes.size(); probe++) {
                        if (model[probes[probe]].getType() != "out" && model[probes[probe]].getField().first >= 0)
                            idomains.insert(model[probes[probe]].getField().first);
                    }
                    domains.clear();
                    domains.insert(odomains.begin(), odomains.end());
                    domains.insert(idomains.begin(), idomains.end());
                    if (domains.size() <= order){//always true, untill bug
                        bool independent = false;
                        std::vector<uint32_t> combination, complement;
                        for (int node = 0; node < variables.size(); node++) {
                            if (domains.find(model[variables[node]].getField().first) != domains.end()) {
                                combination.push_back(variables[node]);
                            }
                        }
                        independent = true;
                        for (int elem = 0; elem < secvar.size(); elem++)
                            if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                complement.push_back(secvar[elem]);
                        for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                            Bdd simulate = observation;
                            for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                            for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                Bdd free  = sylvan::sylvan_true;
                                for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                independent  &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                            }
                        }
                        if (independent) {
                            hit++;
                            continue;
                        } else {
                            nothit++;
                        }
                    }
                    //
                    std::vector<std::vector<Bdd>> intra(shares.size());
                    for (int idx = 0; idx < shares.size(); idx++) {
                        for (int comb = 0; comb < (1 << shares[idx].size()); comb++) {
                            if (__builtin_popcount(comb) <= order) {
                                intra[idx].push_back(sylvan::sylvan_true);
                                for (int elem = 0; elem < shares[idx].size(); elem++)
                                    if (comb & (1 << elem)) intra[idx][intra[idx].size() - 1] &= model[shares[idx][elem]].getFunction();
                            }
                        }
                    }

                    std::vector<Bdd> inter; inter_vector_combinations_and(intra, 0, Bdd::bddOne(), inter);

                    bool independent = false;

                    for (int idx = 0; idx < inter.size() && !independent; idx++) {
                        std::vector<uint32_t> combination = BddSet(inter[idx]).toVector(), complement;

                        domains.clear();
                        for (int idx = 0; idx < combination.size(); idx++)
                            for (int elem = 0; elem < combination.size(); elem++) domains.insert(model[combination[elem]].getSharing().second);
                        domains.insert(odomains.begin(), odomains.end());

                        if (domains.size() <= order) {
                            independent = true;

                            for (int elem = 0; elem < secvar.size(); elem++)
                                if (std::find(combination.begin(), combination.end(), secvar[elem]) == combination.end() && std::find(variables.begin(), variables.end(), secvar[elem]) != variables.end())
                                    complement.push_back(secvar[elem]);
                            
                            for (int s = 0; s < (1 << combination.size()) && independent; s++) {
                                Bdd simulate = observation;
                                for (int elem = 0; elem < combination.size(); elem++) if (s & (1 << elem)) simulate &= model[combination[elem]].getFunction();

                                for (int r = 1; r < (1 << complement.size()) && independent; r++) {
                                    Bdd free  = sylvan::sylvan_true;
                                    for (int elem = 0; elem < complement.size(); elem++) if (r & (1 << elem)) free &= model[complement[elem]].getFunction();

                                    independent  &= CALL(mtbdd_statindependence, simulate.GetBDD(), varcount, free.GetBDD(), varcount);
                                }
                            }
                        }
                    }
                    if (!independent) return probes;
                }
            }

        } while (std::prev_permutation(probemask.begin(), probemask.end()));
        printf("nothit:%d,hit:%d\n",nothit,hit);
    }

    return inputs[minimal];
}

/* Internal helper functions */
std::vector<Node>
Silver::get_nodes_of_types(Circuit &model, const std::set<std::string> types)
{
    std::vector<Node> selection;

    for (auto gate = vertices(model).first; gate != vertices(model).second; gate++)
        if (types.find(model[*gate].getType()) != types.end())
            selection.push_back(*gate);

    return selection;
}

int
Silver::get_minimal_sharing(std::map<int, Probes> inputs)
{
    int minimal = 0;

    for (int index = 0; index < inputs.size(); index++)
        minimal = (inputs[index].size() < inputs[minimal].size()) ? index : minimal;

    return minimal;
}

void
Silver::print_node_vector(const Circuit &model, const std::vector<Node> nodes)
{
    std::cout << "<";
    for (int n = 0; n < nodes.size(); n++) {
            std::cout << model[nodes[n]].getType() << ":line" << nodes[n] + 1;
        if (n != nodes.size() - 1) std::cout << ",";
    }
    std::cout << ">" << std::endl;
}

void
Silver::inter_vector_combinations_and(const std::vector<std::vector<Bdd>> &intra, int offset, Bdd combination, std::vector<Bdd> &inter)
{
    if (offset < intra.size()) {
        for (int idx = 0; idx < intra[offset].size(); idx++) inter_vector_combinations_and(intra, offset + 1, combination & intra[offset][idx], inter);
    } else {
        inter.push_back(combination);
    }
}

bool
Silver::inter_vector_combinations_xor(const std::vector<std::vector<Bdd>> &intra, int offset, Bdd combination, int varcount)
{
    LACE_ME;

    if (offset < intra.size()) {
        bool balanced = true;
        for (int idx = 0; idx < intra[offset].size() && balanced; idx++)
            balanced &= inter_vector_combinations_xor(intra, offset + 1, combination ^ intra[offset][idx], varcount);
        if (!balanced) return false;
    } else {
        return (abs(mtbdd_satcountln(combination.GetBDD(), varcount) - varcount + 1) < DOUBLE_COMPARE_THRESHOLD);
    }

    return true;
}


enum class SimulationPolicy { NI, SNI, PINI };
static std::vector<Node> local_get_nodes_of_types(Circuit &model, const std::set<std::string> types)
{
    std::vector<Node> selection;
    for (auto gate = vertices(model).first; gate != vertices(model).second; gate++)
        if (types.find(model[*gate].getType()) != types.end()) selection.push_back(*gate);
    return selection;
}

static int local_get_minimal_sharing(std::map<int, Probes> inputs)
{
    int minimal = 0;
    for (std::map<int, Probes>::const_iterator it = inputs.begin(); it != inputs.end(); ++it) {
        if (inputs[minimal].size() > it->second.size()) minimal = it->first;
    }
    return minimal;
}

static std::vector<uint32_t> sorted_unique(std::vector<uint32_t> v)
{
    std::sort(v.begin(), v.end());
    v.erase(std::unique(v.begin(), v.end()), v.end());
    return v;
}

static bool contains_u32(const std::vector<uint32_t> &v, uint32_t x)
{
    return std::find(v.begin(), v.end(), x) != v.end();
}

static std::vector<uint32_t> observation_variables_for_probes(Circuit &model,
                                                              const std::vector<Node> &probes,
                                                              bool robustModel)
{
    if (probes.empty()) return std::vector<uint32_t>();

    Bdd observation = Bdd::bddOne();
    if (robustModel) {
        observation = model[probes[0]].getRegisters();
        for (size_t i = 1; i < probes.size(); ++i) observation &= model[probes[i]].getRegisters();
    } else {
        observation = Bdd::bddVar(probes[0]);
        for (size_t i = 1; i < probes.size(); ++i) observation &= Bdd::bddVar(probes[i]);
    }

    std::vector<uint32_t> extended = BddSet(observation).toVector();
    return sorted_unique(extended);
}

static std::map<int, std::set<int> > selected_atom_indices_from_candidate(const AtomInterface &atoms,
                                                                          const std::vector<uint32_t> &candidateS)
{
    std::map<int, std::set<int> > result;
    for (size_t i = 0; i < candidateS.size(); ++i) {
        std::map<uint32_t, std::pair<int,int> >::const_iterator it = atoms.inputNodeToAtomIndex.find(candidateS[i]);
        if (it != atoms.inputNodeToAtomIndex.end()) {
            result[it->second.first].insert(it->second.second);
        }
    }
    return result;
}

static bool minimal_candidate_satisfies_policy(const AtomInterface &atoms,
                                               const std::vector<uint32_t> &candidateS,
                                               const std::set<int> &outputIndices,
                                               int total_order,
                                               int output_probe_count,
                                               SimulationPolicy policy)
{
    int internal_limit = total_order - output_probe_count;
    std::map<int, std::set<int> > profile = selected_atom_indices_from_candidate(atoms, candidateS);
    if (policy == SimulationPolicy::NI) {
        for (std::map<int, std::set<int> >::const_iterator it = profile.begin(); it != profile.end(); ++it) {
            if ((int)it->second.size() > total_order) return false;
        }
        return true;
    }
    if (policy == SimulationPolicy::SNI) {
        for (std::map<int, std::set<int> >::const_iterator it = profile.begin(); it != profile.end(); ++it) {
            if ((int)it->second.size() > internal_limit) return false;
        }
        return true;
    }
    // PINI: there must be one common extra-index set J, shared by all input atoms.
    // Output indices are free; the union of all additional input-share indices must
    // have cardinality at most internal_limit.
    std::set<int> extraIndices;
    for (std::map<int, std::set<int> >::const_iterator it = profile.begin(); it != profile.end(); ++it) {
        for (std::set<int>::const_iterator j = it->second.begin(); j != it->second.end(); ++j) {
            if (outputIndices.find(*j) == outputIndices.end()) extraIndices.insert(*j);
        }
    }
    return (int)extraIndices.size() <= internal_limit;
}


/* Atom-aware adaptation of ProverNG's original domain-prediction,
 * per-product independence test and simulator union. */
static bool atom_product_independent(Circuit &model, Bdd observation,
    const std::vector<uint32_t>& combination,
    const std::vector<uint32_t>& complement, int varcount)
{
    LACE_ME;
    if (combination.size() >= 63 || complement.size() >= 63)
        throw std::runtime_error("Simulator product enumeration exceeds mask width");
    for (uint64_t s = 0; s < (1ULL << combination.size()); ++s) {
        Bdd simulate = observation;
        for (size_t elem = 0; elem < combination.size(); ++elem)
            if (s & (1ULL << elem)) simulate &= model[combination[elem]].getFunction();
        for (uint64_t r = 1; r < (1ULL << complement.size()); ++r) {
            Bdd free = Bdd::bddOne();
            for (size_t elem = 0; elem < complement.size(); ++elem)
                if (r & (1ULL << elem)) free &= model[complement[elem]].getFunction();
            if (!CALL(mtbdd_statindependence, simulate.GetBDD(), varcount,
                      free.GetBDD(), varcount)) return false;
        }
    }
    return true;
}

static bool atom_proverng_selection(Circuit &model, const AtomInterface &atoms,
    const std::vector<Node>& probes, const std::vector<uint32_t>& extended,
    int order, int output_count, const std::set<int>& outputIndices,
    SimulationPolicy policy, int varcount)
{
    std::set<uint32_t> simulation_set;
    std::set<int> fields;
    if (policy == SimulationPolicy::PINI) fields = outputIndices;
    for (Node probe : probes)
        if ((policy != SimulationPolicy::PINI || model[probe].getType() != "out")
            && model[probe].getField().first >= 0)
            fields.insert(model[probe].getField().first);
    if (extended.size() >= 63)
        throw std::runtime_error("Observation product enumeration exceeds mask width");
    for (uint64_t comb = 1; comb < (1ULL << extended.size()); ++comb) {
        Bdd observation = Bdd::bddOne();
        for (size_t elem = 0; elem < extended.size(); ++elem)
            if (comb & (1ULL << elem)) observation &= model[extended[elem]].getFunction();
        std::vector<uint32_t> variables = BddSet(observation.Support()).toVector();
        std::vector<uint32_t> support, prediction;
        for (uint32_t v : variables) {
            if (!atoms.inputNodeToAtomIndex.count(v)) continue;
            support.push_back(v);
            if (fields.count(model[v].getField().first)) prediction.push_back(v);
        }
        if (policy != SimulationPolicy::PINI &&
            std::all_of(support.begin(), support.end(), [&](uint32_t v) {
                return simulation_set.count(v) != 0;
            })) continue;
        auto test = [&](const std::vector<uint32_t>& candidate) {
            std::vector<uint32_t> complement;
            for (uint32_t v : support)
                if (std::find(candidate.begin(), candidate.end(), v) == candidate.end())
                    complement.push_back(v);
            return atom_product_independent(model, observation, candidate, complement, varcount);
        };
        bool independent = false;
        if (!fields.empty() && minimal_candidate_satisfies_policy(atoms, prediction,
            outputIndices, order, output_count, policy) && test(prediction)) {
            simulation_set.insert(prediction.begin(), prediction.end());
            independent = true;
        }
        // Adapt the original per-input subset fallback to logical atom budgets.
        // Enumerate supported coordinates, not arbitrary unrelated inputs.
        if (support.size() >= 63)
            throw std::runtime_error("Input subset enumeration exceeds mask width");
        for (uint64_t mask = 0; !independent && mask < (1ULL << support.size()); ++mask) {
            std::vector<uint32_t> candidate;
            for (size_t j = 0; j < support.size(); ++j)
                if (mask & (1ULL << j)) candidate.push_back(support[j]);
            if (!minimal_candidate_satisfies_policy(atoms, candidate, outputIndices,
                    order, output_count, policy)) continue;
            if (test(candidate)) {
                simulation_set.insert(candidate.begin(), candidate.end());
                independent = true;
            }
        }
        if (!independent) return false;
    }
    std::vector<uint32_t> selected(simulation_set.begin(), simulation_set.end());
    return minimal_candidate_satisfies_policy(atoms, selected, outputIndices,
                                               order, output_count, policy);
}
static std::vector<Node>
check_NI_family_atoms(Circuit &model,
                      std::map<int, Probes> inputs,
                      const AtomInterface &atoms,
                      const int probingOrder,
                      const bool robustModel,
                      int &securityOrder,
                      SimulationPolicy policy)
{
    LACE_ME;
    std::vector<Node> positions = (robustModel) ? local_get_nodes_of_types(model, std::set<std::string>{"reg"}) : local_get_nodes_of_types(model, sprobes);
    int minimal = local_get_minimal_sharing(inputs);
    securityOrder = 0;
    if (probingOrder == 0 || inputs[minimal].size() < 2 || inputs[minimal].size() < probingOrder) {
        securityOrder = inputs[minimal].size() - 1;
        return inputs[minimal];
    }

    int varcount = 0;
    for (auto node = vertices(model).first; node != vertices(model).second; node++)
        if (model[*node].getType() == "in" || model[*node].getType() == "ref") varcount++;

    for (int order = 1; order <= probingOrder; order++) {
        for (int output_count = order; output_count >= 0; --output_count) {
            int internal_count = order - output_count;
            if (internal_count > (int)positions.size()) continue;
            std::vector<uint32_t> out;
            std::set<int> outputIndices;
            ExternalProbingSetEnumerator e(atoms.outputShares, output_count,
                                           policy == SimulationPolicy::NI ? SecurityNotion::NI :
                                           (policy == SimulationPolicy::SNI ? SecurityNotion::SNI : SecurityNotion::PINI));
            while (e.Next(out, outputIndices)) {
                Combination ips_enumerator(positions.size(), internal_count);
                do {
                    std::vector<Node> probes;
                    for (size_t i = 0; i < out.size(); ++i) probes.push_back((Node)out[i]);
                    if (internal_count > 0) {
                        std::vector<int> answer = ips_enumerator.getAnswer();
                        for (size_t i = 0; i < answer.size(); ++i) probes.push_back(positions[answer[i]]);
                    }
                    if (probes.empty()) continue;
                    std::vector<uint32_t> extended = observation_variables_for_probes(model, probes, robustModel);
                    std::vector<uint32_t> minimalS;
                    if (!atom_proverng_selection(model, atoms, probes, extended, order, output_count, outputIndices, policy, varcount)) {
                        securityOrder = order - 1;
                        return probes;
                    }
                } while (ips_enumerator.next());
            }
        }
    }
    securityOrder = inputs[minimal].size() - 1;
    return inputs[minimal];
}

std::vector<Node>
Silver::check_NI_atoms(Circuit &model, std::map<int, Probes> inputs, const AtomInterface &atoms, const int probingOrder, const bool robustModel, int & securityOrder)
{
    return check_NI_family_atoms(model, inputs, atoms, probingOrder, robustModel, securityOrder, SimulationPolicy::NI);
}

std::vector<Node>
Silver::check_SNI_atoms(Circuit &model, std::map<int, Probes> inputs, const AtomInterface &atoms, const int probingOrder, const bool robustModel, int & securityOrder)
{
    return check_NI_family_atoms(model, inputs, atoms, probingOrder, robustModel, securityOrder, SimulationPolicy::SNI);
}

std::vector<Node>
Silver::check_PINI_atoms(Circuit &model, std::map<int, Probes> inputs, const AtomInterface &atoms, const int probingOrder, const bool robustModel, int & securityOrder)
{
    return check_NI_family_atoms(model, inputs, atoms, probingOrder, robustModel, securityOrder, SimulationPolicy::PINI);
}


/* Non-interference */

std::vector<Node>
Silver::check_MOSNI_atoms(Circuit &model,
                          std::map<int, Probes> inputs,
                          const AtomInterface &atoms,
                          std::vector<std::vector<uint32_t> > outputShares,
                          const int probingOrder,
                          const bool robustModel,
                          int & securityOrder)
{
    LACE_ME;
    std::vector<Node> positions = robustModel
        ? local_get_nodes_of_types(model, std::set<std::string>{"reg"})
        : local_get_nodes_of_types(model, sprobes);
    int minimal = local_get_minimal_sharing(inputs);
    securityOrder = 0;
    if (probingOrder == 0 || inputs[minimal].size() < 2) {
        securityOrder = inputs[minimal].size() - 1;
        return inputs[minimal];
    }

    int varcount = 0;
    for (auto node = vertices(model).first; node != vertices(model).second; node++)
        if (model[*node].getType() == "in" || model[*node].getType() == "ref") varcount++;

    // A multi-output probe observes one share of every Boolean output.
    // For t_o probes, choose t_o indices independently for each output,
    // as in the paper's MO-SNI definition. Enumerate all mixtures with
    // t_i internal probes and t_i + t_o <= probingOrder.
    for (int order = 1; order <= probingOrder; ++order) {
        for (int output_count = order; output_count >= 0; --output_count) {
            const int internal_count = order - output_count;
            if (internal_count > (int)positions.size()) continue;

            MOSNIOutputSetEnumerator outputs(outputShares, output_count);
            std::vector<uint32_t> out;
            std::set<int> outputIndices;
            while (outputs.Next(out, outputIndices)) {
                Combination internals(positions.size(), internal_count);
                do {
                    std::vector<Node> probes;
                    for (size_t i = 0; i < out.size(); ++i)
                        probes.push_back((Node)out[i]);
                    if (internal_count > 0) {
                        std::vector<int> chosen = internals.getAnswer();
                        for (size_t i = 0; i < chosen.size(); ++i)
                            probes.push_back(positions[chosen[i]]);
                    }
                    if (probes.empty()) continue;
                    const std::vector<uint32_t> extended =
                        observation_variables_for_probes(model, probes, robustModel);
                    std::vector<uint32_t> minimalS;
                    // For MO-SNI, t_i is the *only* permitted input-share
                    // budget, even though t_o output probes each expose
                    // one share of every Boolean output object.
                    if (!atom_proverng_selection(model, atoms, probes, extended, order, output_count, outputIndices, SimulationPolicy::SNI, varcount)) {
                        securityOrder = order - 1;
                        return probes;
                    }
                } while (internals.next());
            }
        }
    }
    securityOrder = probingOrder;
    return inputs[minimal];
}
