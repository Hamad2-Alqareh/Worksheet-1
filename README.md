# UFCFWK-15-2 Operating Systems - Worksheet 1
## Assembly Programming with NASM

**Student Implementation - December 4, 2025**

This repository contains all assembly programming tasks for Worksheet 1, demonstrating basic assembler programming, loops, conditionals, and build automation.

---

##  Repository Structure

```
worksheet1/
├── README.md           # This file
├── Makefile           # Build automation 
├── build.bat          # Windows build script
└── src/
    ├── asm_io.inc     # Assembly I/O library header
    ├── asm_io.asm     # Assembly I/O implementation
    ├── driver.c       # C driver program
    ├── task1.asm      # Basic addition program
    ├── task1_2.asm    # Arithmetic operations
    ├── task2_welcome.asm  # Interactive welcome program
    ├── task2_array.asm    # Array sum (1-100)
    └── task2_range.asm    # Range sum with validation
```

---

## 🔧 Build Requirements

- **NASM** (Netwide Assembler) - for assembling .asm files
- **GCC** with 32-bit support (`-m32` flag)
- **Make** (optional, for using Makefile)

### Installation on Linux/Remote Server
```bash
sudo apt-get install nasm gcc-multilib make
```

---

##  Building the Programs

### Using Makefile (Recommended)
```bash
make all      # Build all programs
make task1    # Build specific program
make clean    # Remove build artifacts
```

### Using Build Script (Windows)
```bash
build.bat     # Builds all programs
```

### Manual Compilation (Any Program)
```bash
cd src
nasm -f elf asm_io.asm -o asm_io.o
nasm -f elf task1.asm -o task1.o
gcc -m32 -c driver.c -o driver.o
gcc -m32 driver.o task1.o asm_io.o -o task1
./task1
```

---

##  Task 1: Basic Assembler Programs (20%)

### Task 1.1: Adding Two Integers

**File:** [src/task1.asm](src/task1.asm)

This program demonstrates basic assembly concepts:
- Defining data in the `.data` segment
- Loading values from memory into registers
- Performing arithmetic operations
- Calling I/O functions

**Key Code Snippet:**
```nasm
segment .data
	num1	dd	10		; First number to add
	num2	dd	25		; Second number to add

segment .text
	mov	eax, [num1]	; Load first number into EAX
	add	eax, [num2]	; Add second number to EAX
	call	print_int	; Print result (35)
```

**Concepts Demonstrated:**
- `mov` instruction - moving data between memory and registers
- `add` instruction - arithmetic addition
- Memory addressing with `[num1]`
- Function calls with `call`

**Expected Output:**
```
35
```

---

### Task 1.2: Arithmetic Operations

**File:** [src/task1_2.asm](src/task1_2.asm)

Demonstrates multiplication and subtraction:

**Key Code Snippet:**
```nasm
	mov	eax, [val1]	; EAX = 50
	sub	eax, [val2]	; EAX = 50 - 3 = 47
	mov	ebx, [val3]	; EBX = 7
	imul	ebx		; EAX = EAX * EBX = 329
```

**Concepts Demonstrated:**
- `sub` instruction - subtraction
- `imul` instruction - signed multiplication
- Using multiple registers (EAX, EBX)
- Order of operations

**Expected Output:**
```
329
```

---

##  Task 2: Loops and Conditionals (20%)

### Task 2.1: Welcome Message Program

**File:** [src/task2_welcome.asm](src/task2_welcome.asm)

Interactive program that:
1. Asks for user's name
2. Asks how many times to print welcome (must be 50-100)
3. Validates input range
4. Prints personalized welcome message N times

**Key Code Snippet (Validation):**
```nasm
	call	read_int	; Read number into EAX
	cmp	eax, 50		; Compare with 50
	jle	error		; Jump if <= 50
	cmp	eax, 100	; Compare with 100
	jge	error		; Jump if >= 100
```

**Key Code Snippet (Loop):**
```nasm
	mov	ecx, eax	; ECX = counter
print_loop:
	mov	eax, welcome_msg
	call	print_string
	mov	eax, name_buffer
	call	print_string
	call	print_nl
	loop	print_loop	; Decrement ECX, loop if not zero
```

**Concepts Demonstrated:**
- Conditional jumps (`jle`, `jge`, `je`)
- Loop instruction with ECX as counter
- Character-by-character input reading
- String handling in assembly

**Example Interaction:**
```
Enter your name: John
Enter number of times (50-100): 75
Welcome John
Welcome John
... (75 times total)
```

---

### Task 2.2: Array Sum (1-100)

**File:** [src/task2_array.asm](src/task2_array.asm)

This program:
1. Allocates array of 100 integers
2. Initializes with values 1-100
3. Calculates sum (should be 5050)

**Key Code Snippet (Initialization):**
```nasm
%define ARRAY_SIZE 100

segment .bss
	array	resd ARRAY_SIZE		; Reserve 100 dwords

	mov	ecx, ARRAY_SIZE		; Counter = 100
	mov	ebx, 0			; Index = 0
	mov	edx, 1			; Value = 1
init_loop:
	mov	[array + ebx*4], edx	; array[ebx] = edx
	inc	edx			; Next value
	inc	ebx			; Next index
	loop	init_loop
```

**Key Code Snippet (Summation):**
```nasm
	mov	eax, 0			; sum = 0
	mov	ebx, 0			; index = 0
sum_loop:
	add	eax, [array + ebx*4]	; sum += array[ebx]
	inc	ebx
	loop	sum_loop
```

**Concepts Demonstrated:**
- Array declaration in `.bss` segment
- Indexed memory addressing `[array + ebx*4]`
- Multiplication by 4 for dword arrays
- Using `%define` for constants
- Nested loop patterns

**Mathematical Verification:**
Sum of 1 to 100 = n(n+1)/2 = 100×101/2 = 5050 

**Expected Output:**
```
Sum of array (1-100): 5050
```

---

### Task 2.3: Range Sum with Validation

**File:** [src/task2_range.asm](src/task2_range.asm)

Enhanced version that:
1. Asks user for start and end of range
2. Validates: 1 ≤ start ≤ end ≤ 100
3. Calculates sum of specified range

**Key Code Snippet (Validation):**
```nasm
	mov	eax, [start_val]
	cmp	eax, 1
	jl	error_invalid		; start < 1
	
	mov	ebx, [end_val]
	cmp	ebx, 100
	jg	error_invalid		; end > 100
	
	cmp	eax, ebx
	jg	error_invalid		; start > end
```

**Key Code Snippet (Range Sum):**
```nasm
	mov	ecx, [start_val]
	dec	ecx			; 0-based index
	mov	edx, [end_val]
	dec	edx			; 0-based index
	
	mov	eax, 0
sum_loop:
	add	eax, [array + ecx*4]
	inc	ecx
	cmp	ecx, edx
	jle	sum_loop
```

**Concepts Demonstrated:**
- Multiple condition validation
- Range checking
- Dynamic loop boundaries
- Error handling in assembly

**Example Interaction:**
```
Enter start of range (1-100): 10
Enter end of range (1-100): 20
Sum of range: 165
```

**Verification:** Sum(10-20) = 10+11+12+...+20 = 165 

---

## 🔨 Task 3: Build Automation (20%)

### Makefile Structure

The [Makefile](Makefile) demonstrates proper build automation:

**Key Features:**
- Variables for compiler/assembler commands
- Pattern rules for `.asm` → `.o` compilation
- Dependency management
- `all` target for building everything
- `clean` target for removing artifacts


**Makefile Snippet:**
```makefile
# Default target
all: task1 task1_2 task2_welcome task2_array task2_range

# Example target with dependencies
task1: $(TASK1_OBJ) $(DRIVER_OBJ) $(ASM_IO_OBJ)
	$(CC) $(CC_FLAGS) -o $@ $(DRIVER_OBJ) $(TASK1_OBJ) $(ASM_IO_OBJ)

# Pattern rule for assembly files
$(SRC_DIR)/%.o: $(SRC_DIR)/%.asm
	$(NASM) $(NASM_FLAGS) $< -o $@

# Clean target
clean:
	rm -f $(SRC_DIR)/*.o $(EXECUTABLES)
```

**Make Targets:**
- `make all` - Builds all programs
- `make task1` - Builds only task1
- `make task2_welcome` - Builds only task2_welcome
- `make clean` - Removes all build artifacts

---

##  Assembly Concepts Summary

### Registers Used
- **EAX** - Accumulator for arithmetic, function return values
- **EBX** - Base register, often for array indexing
- **ECX** - Counter register, used with `loop` instruction
- **EDX** - Data register, general purpose

### Instructions Learned
| Instruction | Purpose | Example |
|------------|---------|---------|
| `mov` | Move data | `mov eax, [num1]` |
| `add` | Addition | `add eax, ebx` |
| `sub` | Subtraction | `sub eax, 5` |
| `imul` | Signed multiplication | `imul ebx` |
| `inc` | Increment | `inc ecx` |
| `dec` | Decrement | `dec ecx` |
| `cmp` | Compare | `cmp eax, 100` |
| `jmp` | Unconditional jump | `jmp done` |
| `je`/`jne` | Jump if equal/not equal | `je error` |
| `jl`/`jg` | Jump if less/greater | `jl loop_start` |
| `jle`/`jge` | Jump if less or equal/greater or equal | `jle valid` |
| `loop` | Loop with ECX counter | `loop sum_loop` |
| `call` | Call function | `call print_int` |
| `ret` | Return from function | `ret` |

### Memory Segments
- **`.data`** - Initialized data (variables with values)
- **`.bss`** - Uninitialized data (reserved space)
- **`.text`** - Code segment (instructions)

### Calling Convention
All programs use the C calling convention (`cdecl`):
- Parameters pushed onto stack right-to-left
- Caller cleans up stack
- Return value in EAX

---

##  Learning Outcomes Achieved

 **Basic Assembler Programming**
- Writing assembly programs with proper structure
- Using data, bss, and text segments
- Calling external C functions from assembly

 **Loops and Conditionals**
- Implementing `while` and `for` loop equivalents
- Using comparison and conditional jump instructions  
- Input validation with multiple conditions

 **C and Assembly Integration**
- Calling assembly functions from C
- Using provided I/O library
- Understanding calling conventions

 **Build Automation**
- Creating Makefiles with dependencies
- Using pattern rules
- Managing multi-file projects

---

##  Troubleshooting

**"NASM not found"**
- Install NASM: `sudo apt-get install nasm`

**"Cannot find -lgcc_s" or "-m32" errors**
- Install 32-bit libraries: `sudo apt-get install gcc-multilib`

**Programs compile but don't run**
- Ensure 32-bit support is enabled on your system
- Check file permissions: `chmod +x task1`

**Wrong output values**
- Verify arithmetic: print intermediate values with `dump_regs`
- Check array indexing (multiply by 4 for dwords)

---

##  References

- **PC Assembly Language** by Paul A. Carter
- NASM Documentation: https://www.nasm.us/doc/
- x86 Instruction Reference: https://www.felixcloutier.com/x86/
- Teaching Week 2 Lecture Materials

---

##  Submission Checklist

- [x] All programs implemented and documented
- [x] Makefile created with all targets
- [x] README.md with explanations and code snippets
- [x] Code comments explaining assembly concepts
- [x] Build instructions provided
- [x] Ready for GitHub submission

---

**End of README.md**
