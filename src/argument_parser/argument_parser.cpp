#include <filesystem>
#include <iostream>
#include "argument_parser.h"


bool ProgramInputs::validateFileInput(){
    bool exists = std::filesystem::exists(file_input);
    if(!exists){
        errors.push_back("- Could not find Point Cloud file: '" + file_input + "'. Make sure it exists.");
    }
    return exists;
}

bool ProgramInputs::validateFileOutput(){
    bool valid = !file_output.empty();
    if(!valid){
        errors.push_back("- Need to specify a valid output path to save the mesh.");
    }
    return valid;
}

bool ProgramInputs::validateArgs(){
    return validateFileInput() && validateFileOutput();
}


void showHelp(){
    std::cout << std::endl <<"Usage: pointCloudToMesh [options]" << std::endl
              << "Options:" << std::endl
              << "  -h,     --help                      Show help" << std::endl
              << "  -v,     --version                   Show app version" << std::endl
              << "  -i,     --input FILE                The Point Cloud file to process" << std::endl
              << "  -o,     --output FILE               Output file to store the out mesh" << std::endl
              << std::endl;
}

ProgramInputs parseArguments(const char* version, int argc, char* argv[]){
    ProgramInputs arguments;

    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];

        if (arg == "-h" || arg == "--help") {
            showHelp();
            arguments.exit = true;
        } else if (arg == "-v" || arg == "--version") {
            std::cout << version << std::endl;
            arguments.exit = true;
        } else if ((arg == "-i" || arg == "--input") && i + 1 < argc) {
            arguments.file_input = argv[++i];
        } else if ((arg == "-o" || arg == "--output") && i + 1 < argc) {
            arguments.file_output = argv[++i];
        } else {
            std::cerr << "Unrecognized argument: " << arg << "\n";
            std::cerr << "Use --help to see available options.\n";
            arguments.exit = true;
        }
    }

    return arguments;
}
