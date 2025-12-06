; file: task2_range.asm
; Program that asks user for a range (start and end)
; Validates the range is within 1-100
; Calculates and displays the sum of that range

%include "asm_io.inc"

%define ARRAY_SIZE 100

segment .data
	prompt_start	db	"Enter start of range (1-100): ", 0
	prompt_end	db	"Enter end of range (1-100): ", 0
	result_msg	db	"Sum of range: ", 0
	error_range	db	"Error: Invalid range! Must be 1-100 and start <= end", 0

segment .bss
	array	resd ARRAY_SIZE		; Array for numbers 1-100
	start_val dd	1		; Start of range
	end_val	  dd	1		; End of range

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

	; Ask for start of range
	mov	eax, prompt_start
	call	print_string
	call	read_int
	mov	[start_val], eax	; Save start value

	; Ask for end of range
	mov	eax, prompt_end
	call	print_string
	call	read_int
	mov	[end_val], eax		; Save end value

	; Validate range
	; Check start >= 1
	mov	eax, [start_val]
	cmp	eax, 1
	jl	error_invalid		; start < 1, error
	
	; Check end <= 100
	mov	ebx, [end_val]
	cmp	ebx, 100
	jg	error_invalid		; end > 100, error
	
	; Check start <= end
	cmp	eax, ebx
	jg	error_invalid		; start > end, error

	; Calculate sum of range
	; Sum = array[start-1] + array[start] + ... + array[end-1]
	mov	ecx, [start_val]
	dec	ecx			; ECX = start index (0-based)
	mov	edx, [end_val]
	dec	edx			; EDX = end index (0-based)
	
	mov	eax, 0			; Sum = 0
sum_loop:
	add	eax, [array + ecx*4]	; sum += array[ecx]
	inc	ecx			; Next index
	cmp	ecx, edx
	jle	sum_loop		; Continue if ecx <= end index

	; Print result
	push	eax			; Save sum
	mov	eax, result_msg
	call	print_string
	pop	eax			; Restore sum
	call	print_int
	call	print_nl
	
	jmp	done

error_invalid:
	; Print error message
	mov	eax, error_range
	call	print_string
	call	print_nl

done:
	popa			; Restore all registers
	mov	eax, 0		; Return 0
	leave
	ret
