# Makefile for compilation and cleanup

# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -g

# Source files
SOURCES = $(wildcard *.c)

# Object files
OBJECTS = $(SOURCES:.c=.o)

# Executable name
TARGET = program

# Default target
all: $(TARGET)

# Linking
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all (including dependencies)
clean-all: clean
	rm -f *.d

# Run the program
run: $(TARGET)
	./$(TARGET)

# Install (if needed)
install: $(TARGET)
	cp $(TARGET) /usr/local/bin/

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Build the program (default)"
	@echo "  clean     - Remove object files and executable"
	@echo "  clean-all - Remove all build files including dependencies"
	@echo "  run       - Build and run the program"
	@echo "  install   - Install the executable to /usr/local/bin/"
	@echo "  help      - Show this help message"

.PHONY: all clean clean-all run install help