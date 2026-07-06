CXX = g++
CXXFLAGS = -Wall
LIBS = -lncurses -ltinfo

# Directories
SRC_DIR = src
BUILD_DIR = build

# Files
# This automatically finds all .cpp files in the src directory
SRCS = $(wildcard $(SRC_DIR)/*.cpp)
# This maps src/filename.cpp to build/filename.o
OBJS = $(SRCS:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)

# Target executable
TARGET = app

# Default rule
all: $(TARGET)

# Link the object files to create the executable
$(TARGET): $(OBJS)
	$(CXX) -o $@ $^ $(LIBS)

# Compile source files into object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create the build directory if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Clean up build artifacts
clean:
	rm -rf $(BUILD_DIR) $(TARGET)

.PHONY: all clean
