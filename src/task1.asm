; file: task1.asm
; First assembler program
; Adds two integers stored in global memory and outputs the result

%include "asm_io.inc"

segment .data
	; Define two numbers to add
	num1	dd	10		; First number = 10
	num2	dd	25		; Second number = 25
	result	dd	0		; Storage for result

segment .bss

segment .text
	global asm_main

asm_main:
	enter	0,0		; Setup stack frame
	pusha			; Save all registers

	; Load first number into EAX
	mov	eax, [num1]	; EAX = 10
	
	; Add second number to EAX
	add	eax, [num2]	; EAX = EAX + 25 = 35
	
	; Store result in memory
	mov	[result], eax	; result = 35
	
	; Print the result
	call	print_int	; print_int expects value in EAX
	call	print_nl	; Print newline

	popa			; Restore all registers
	mov	eax, 0		; Return 0
	leave
	ret
