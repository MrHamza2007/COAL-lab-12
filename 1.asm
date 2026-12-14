INCLUDE Irvine32.inc
.data
    arr         SDWORD -71, -8, 0, 88, 42, -9
    arrLen      DWORD  LENGTHOF arr
    msgFound    BYTE   "First positive value found: ", 0
    msgNone     BYTE   "No positive value found in the array.", 0
.code
main PROC
    mov esi, OFFSET arr          
    mov ecx, arrLen              
search_loop:
    mov eax, [esi]               
    test eax, eax                
    js next_element              
    jz next_element              
    mov edx, OFFSET msgFound
    call WriteString
    call WriteInt               
    call Crlf
    jmp done_program
next_element:
    add esi, TYPE SDWORD         
    loop search_loop            
    mov edx, OFFSET msgNone
    call WriteString
    call Crlf
done_program:
    exit
main ENDP
END main


