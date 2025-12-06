# Makefile for UFCFWK-15-2 Worksheet 1
# Builds all assembly programs

# Compiler and assembler
NASM = nasm
CC = gcc
NASM_FLAGS = -f elf -I$(SRC_DIR)/
CC_FLAGS = -m32

# Source directory
SRC_DIR = src

# Object files
ASM_IO_OBJ = $(SRC_DIR)/asm_io.o
DRIVER_OBJ = $(SRC_DIR)/driver.o

# Task 1 targets
TASK1_OBJ = $(SRC_DIR)/task1.o
TASK1_2_OBJ = $(SRC_DIR)/task1_2.o

# Task 2 targets
TASK2_WELCOME_OBJ = $(SRC_DIR)/task2_welcome.o
TASK2_ARRAY_OBJ = $(SRC_DIR)/task2_array.o
TASK2_RANGE_OBJ = $(SRC_DIR)/task2_range.o

# Executables
EXECUTABLES = task1 task1_2 task2_welcome task2_array task2_range

# Default target - build all programs
all: $(EXECUTABLES)

# Task 1 programs
task1: $(TASK1_OBJ) $(DRIVER_OBJ) $(ASM_IO_OBJ)
	$(CC) $(CC_FLAGS) -o $@ $(DRIVER_OBJ) $(TASK1_OBJ) $(ASM_IO_OBJ)

task1_2: $(TASK1_2_OBJ) $(DRIVER_OBJ) $(ASM_IO_OBJ)
	$(CC) $(CC_FLAGS) -o $@ $(DRIVER_OBJ) $(TASK1_2_OBJ) $(ASM_IO_OBJ)

# Task 2 programs
task2_welcome: $(TASK2_WELCOME_OBJ) $(DRIVER_OBJ) $(ASM_IO_OBJ)
	$(CC) $(CC_FLAGS) -o $@ $(DRIVER_OBJ) $(TASK2_WELCOME_OBJ) $(ASM_IO_OBJ)

task2_array: $(TASK2_ARRAY_OBJ) $(DRIVER_OBJ) $(ASM_IO_OBJ)
	$(CC) $(CC_FLAGS) -o $@ $(DRIVER_OBJ) $(TASK2_ARRAY_OBJ) $(ASM_IO_OBJ)

task2_range: $(TASK2_RANGE_OBJ) $(DRIVER_OBJ) $(ASM_IO_OBJ)
	$(CC) $(CC_FLAGS) -o $@ $(DRIVER_OBJ) $(TASK2_RANGE_OBJ) $(ASM_IO_OBJ)

# Compile assembly files
$(SRC_DIR)/%.o: $(SRC_DIR)/%.asm
	$(NASM) $(NASM_FLAGS) $< -o $@

# Compile C driver
$(DRIVER_OBJ): $(SRC_DIR)/driver.c
	$(CC) $(CC_FLAGS) -c $< -o $@

# Clean build artifacts
# Clean build artifacts
clean:
	rm -f $(SRC_DIR)/*.o $(EXECUTABLES)

# Run programs (demonstration)
run: all
	@echo "Running Task 1..."
	./task1
	@echo "Running Task 2 Array..."
	./task2_array
	@echo "Note: task2_welcome and task2_range are interactive and should be run manually."

# Phony targets
.PHONY: all clean run
