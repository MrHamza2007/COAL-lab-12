INCLUDE Irvine32.inc
.data
    x           SDWORD  0
    y           SDWORD  0
    msgPromptX  BYTE    "Enter value for x: ", 0
    msgPromptY  BYTE    "Enter value for y: ", 0
    msgGreater  BYTE    "x is greater than y.", 0
    msgLess     BYTE    "x is less than y.", 0
    msgEqual    BYTE    "x is equal to y.", 0
    msgContinue BYTE    "Do you want to continue? (Y/N): ", 0
    msgBye      BYTE    "Exiting program.", 0
.code
main PROC
compare_loop:
    mov edx, OFFSET msgPromptX
    call WriteString
    call ReadInt
    mov x, eax
    mov edx, OFFSET msgPromptY
    call WriteString
    call ReadInt
    mov y, eax
    mov eax, x
    cmp eax, y
    jg is_greater
    jl is_less
is_equal:
    mov edx, OFFSET msgEqual
    call WriteString
    call Crlf
    jmp ask_continue
is_greater:
    mov edx, OFFSET msgGreater
    call WriteString
    call Crlf
    jmp ask_continue
is_less:
    mov edx, OFFSET msgLess
    call WriteString
    call Crlf
ask_continue:
    mov edx, OFFSET msgContinue
    call WriteString
    call ReadChar
    call WriteChar
    call Crlf
    cmp al, 'Y'
    je compare_loop
    cmp al, 'y'
    je compare_loop
    mov edx, OFFSET msgBye
    call WriteString
    call Crlf
    exit
main ENDP
END main