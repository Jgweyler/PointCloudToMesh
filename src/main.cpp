#include <iostream>
#include "argument_parser.h"

const char* APP_VERSION = "0.1.0";

int main(int argc, char* argv[]){
    ProgramInputs arguments = parseArguments(APP_VERSION, argc, argv);
    if(arguments.exit)
        return 0;
    
    arguments.validateArgs();

    if(!arguments.errors.empty()){
        for (int i=0; i < arguments.errors.size(); i++){
            std::cout << arguments.errors[i] << std::endl;
        }
        return 0;
    }

}
