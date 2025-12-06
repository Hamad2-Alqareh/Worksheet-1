; file: task1_2.asm
; Second assembler program
; Demonstrates multiplication and subtraction operations

%include "asm_io.inc"

segment .data
	; Define variables for calculations
	val1	dd	50		; First value
	val2	dd	3		; Second value
	val3	dd	7		; Third value

segment .bss

segment .text
	global asm_main

asm_main:
	enter	0,0		; Setup stack frame
	pusha			; Save all registers

	; Calculate: (val1 - val2) * val3
	; First: val1 - val2
	mov	eax, [val1]	; EAX = 50
	sub	eax, [val2]	; EAX = 50 - 3 = 47
	
	; Then: result * val3
	mov	ebx, [val3]	; EBX = 7
	imul	ebx		; EAX = EAX * EBX = 47 * 7 = 329
	
	; Print the result
	call	print_int	; print_int expects value in EAX
	call	print_nl	; Print newline

	popa			; Restore all registers
	mov	eax, 0		; Return 0
	leave
	ret
