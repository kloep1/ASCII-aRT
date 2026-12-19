#include <iostream>
#include <windows.h>
#include "converter.hpp"

int main(int argc, char* argv[]){
    if (argc != 3) {
        std::cout << "Usage: " << argv[0] << " input_file output_file" << std::endl;
        exit(1);
    }

    char* input_file = argv[1];
    char* output_file = argv[2];

    cv::Mat test;
    test = grayscale_test(input_file);
    //cv::imshow("mod", test);
    //cv::waitKey(0);
    //cv::destroyAllWindows();

    return 0;
    
}