; file: task2_welcome.asm
; Program that asks for name and number of repetitions
; Validates the number is between 50 and 100
; Prints welcome message with name that many times

%include "asm_io.inc"

segment .data
	prompt_name	db	"Enter your name: ", 0
	prompt_count	db	"Enter number of times (50-100): ", 0
	welcome_msg	db	"Welcome ", 0
	error_msg	db	"Error: Number must be between 50 and 100!", 0
	name_buffer	times 100 db 0		; Buffer for name

segment .bss

segment .text
	global asm_main

asm_main:
	enter	0,0		; Setup stack frame
	pusha			; Save all registers

	; Ask for user's name
	mov	eax, prompt_name
	call	print_string
	
	; Read name (read character by character)
	mov	ecx, 0		; Counter for name length
read_name_loop:
	call	read_char	; Read one character into EAX
	cmp	al, 10		; Check if newline (Enter key)
	je	name_done
	mov	[name_buffer + ecx], al	; Store character
	inc	ecx
	cmp	ecx, 99		; Prevent buffer overflow
	jl	read_name_loop
name_done:
	mov	byte [name_buffer + ecx], 0	; Null terminate

	; Ask for number of repetitions
	mov	eax, prompt_count
	call	print_string
	call	read_int	; Read integer into EAX
	
	; Validate: must be > 50 and < 100
	cmp	eax, 50
	jle	error		; If <= 50, error
	cmp	eax, 100
	jge	error		; If >= 100, error
	
	; Valid input - print welcome message N times
	mov	ecx, eax	; ECX = counter for loop
print_loop:
	push	ecx		; Save counter
	
	mov	eax, welcome_msg
	call	print_string
	mov	eax, name_buffer
	call	print_string
	call	print_nl
	
	pop	ecx		; Restore counter
	loop	print_loop	; Decrement ECX and loop if not zero
	
	jmp	done

error:
	; Print error message
	mov	eax, error_msg
	call	print_string
	call	print_nl

done:
	popa			; Restore all registers
	mov	eax, 0		; Return 0
	leave
	ret
