CXX := x86_64-w64-mingw32-g++-posix

OPENCV_DIR := /opt/opencv-mingw
OPENCV_INC := $(OPENCV_DIR)/include
OPENCV_LIB := $(OPENCV_DIR)/x64/mingw/lib
OPENCV_BIN := $(OPENCV_DIR)/x64/mingw/bin

OPENCV_LIBS := -lopencv_core455 -lopencv_imgproc455 -lopencv_imgcodecs455 -lopencv_highgui455
MINGW_RUNTIME_DIR ?= /mnt/c/Program\ Files/Git/mingw64/bin
MINGW_RUNTIME_DLLS := \
	$(MINGW_RUNTIME_DIR)/libgcc_s_seh-1.dll \
	$(MINGW_RUNTIME_DIR)/libstdc++-6.dll \
	$(MINGW_RUNTIME_DIR)/libwinpthread-1.dll

CPPFLAGS := -Iinclude -Isrc -I$(OPENCV_INC)
CXXFLAGS := -std=c++20 -Wall -Wextra -Wpedantic
LDFLAGS := -L$(OPENCV_LIB) -mwindows
LDLIBS := $(OPENCV_LIBS)
DEPFLAGS := -MMD -MP

BUILD_DIR := build
OBJ_DIR := $(BUILD_DIR)/obj
TARGET := $(BUILD_DIR)/ASCII-aRT.exe

SRCS := $(wildcard src/*.cpp)
OBJS := $(patsubst %.cpp,$(OBJ_DIR)/%.o,$(SRCS))
DEPS := $(OBJS:.o=.d)

.PHONY: all test clean

all: $(TARGET)

$(TARGET): $(OBJS)
	@mkdir -p $(dir $@)
	$(CXX) $(OBJS) -o $@ $(LDFLAGS) $(LDLIBS)
	@cp -u $(OPENCV_BIN)/*.dll $(BUILD_DIR)/
	@cp -u $(MINGW_RUNTIME_DLLS) $(BUILD_DIR)/

$(OBJ_DIR)/%.o: %.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(DEPFLAGS) -c $< -o $@

test: all
	cmd.exe /C 'start /wait $(TARGET) test\lsd.jpg test\lsd_out.jpg'

clean:
	rm -rf $(BUILD_DIR)

-include $(DEPS)
