#ifndef CONVERTER_H

#define CONVERTER_H

#include <opencv2/opencv.hpp>

static cv::Mat BGR2Lab(const cv::Mat&);
static cv::Mat Lab2BGR(const cv::Mat&);

cv::Mat grayscale_test(char*);


#endif