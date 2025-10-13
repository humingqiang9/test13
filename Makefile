# Makefile for a C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Target executable name
TARGET = my_program

# Source files
SOURCES = main.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test executable name
TEST_TARGET = test_runner

# Build the main target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Run tests (this is a placeholder, adjust as needed)
test:
	@echo "Running tests..."
	# Add your test command here, e.g., ./$(TEST_TARGET) or a specific test framework command
	# Example: ./$(TEST_TARGET)
	@echo "Tests completed."

# Clean up generated files
clean:
	rm -f $(OBJECTS) $(TARGET)

# Declare phony targets
.PHONY: build test clean