; file: task2_array.asm
; Program that defines an array of 100 elements
; Initializes it to numbers 1-100
; Sums the array and outputs the result (should be 5050)

%include "asm_io.inc"

%define ARRAY_SIZE 100

segment .data
	result_msg	db	"Sum of array (1-100): ", 0

segment .bss
	array	resd ARRAY_SIZE		; Reserve space for 100 dwords

segment .text
	global asm_main

asm_main:
	enter	0,0		; Setup stack frame
	pusha			; Save all registers

	; Initialize array with values 1 to 100
	mov	ecx, ARRAY_SIZE	; Counter = 100
	mov	ebx, 0		; Index = 0
	mov	edx, 1		; Value to store = 1
init_loop:
	mov	[array + ebx*4], edx	; array[ebx] = edx
	inc	edx			; Next value
	inc	ebx			; Next index
	loop	init_loop		; Loop 100 times

	; Sum the array
	mov	ecx, ARRAY_SIZE	; Counter = 100
	mov	ebx, 0		; Index = 0
	mov	eax, 0		; Sum = 0
sum_loop:
	add	eax, [array + ebx*4]	; sum += array[ebx]
	inc	ebx			; Next index
	loop	sum_loop		; Loop 100 times

	; Print result message
	push	eax			; Save sum
	mov	eax, result_msg
	call	print_string
	pop	eax			; Restore sum

	; Print the sum
	call	print_int
	call	print_nl

	popa			; Restore all registers
	mov	eax, 0		; Return 0
	leave
	ret
