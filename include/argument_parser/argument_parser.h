#include <string>
#include <vector>

struct ProgramInputs {
    std::string file_input;
    std::string file_output;
    bool exit = false;
    std::vector<std::string>errors;

    bool validateFileInput();
    bool validateFileOutput();
    bool validateArgs();
};

void showHelp();
ProgramInputs parseArguments(const char* version, int argc, char* argv[]);
