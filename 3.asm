INCLUDE Irvine32.inc
.data
    num1        DWORD   00050000h
    num2        DWORD   00040000h
    msgUpper    BYTE    "Upper half (EDX) contains significant digits (CF = 1).", 0
    msgNoUpper  BYTE    "Upper half (EDX) does NOT contain significant digits (CF = 0).", 0
    msgEDX      BYTE    "Upper 32-bit half (EDX): ", 0
    msgEAX      BYTE    "Lower 32-bit half (EAX): ", 0
.code
main PROC
    mov eax, num1
    mul num2                     
    jc upper_has_digits          
    mov edx, OFFSET msgNoUpper
    call WriteString
    call Crlf
    jmp show_halves
upper_has_digits:
    push edx                     
    mov edx, OFFSET msgUpper
    call WriteString
    call Crlf
    pop edx
show_halves:
    push eax                   
    mov eax, edx
    mov edx, OFFSET msgEDX
    call WriteString
    call WriteHex
    call Crlf
    pop eax
    mov edx, OFFSET msgEAX
    call WriteString
    call WriteHex
    call Crlf
    exit
main ENDP
END main


