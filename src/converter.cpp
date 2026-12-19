#include "converter.hpp"

static cv::Mat BGR2Lab(const cv::Mat& bgr32f) {
    cv::Mat lab32f;
    cv::cvtColor(bgr32f, lab32f, cv::COLOR_BGR2Lab);
    return lab32f;
}

static cv::Mat Lab2BGR(const cv::Mat& lab32f) {
    cv::Mat bgr32f;
    cv::cvtColor(lab32f, bgr32f, cv::COLOR_Lab2BGR);
    return bgr32f;
}



cv::Mat grayscale_test(char* file) {
    cv::Mat bgr8 = cv::imread(file);

    cv::Mat bgr32f;
    bgr8.convertTo(bgr32f, CV_32F, 1.0 / 255.0);

    cv::Mat lab32f = BGR2Lab(bgr32f);

    cv::namedWindow("Original", cv::WINDOW_NORMAL);
    cv::resizeWindow("Original", 1920, 1080); 
    cv::imshow("Original", lab32f);
    cv::waitKey(0);
    cv::destroyAllWindows();

    cv::Mat mod = Lab2BGR(lab32f);
    return mod;
    
}