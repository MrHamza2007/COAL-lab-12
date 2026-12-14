INCLUDE Irvine32.inc
.data
    arr         SDWORD  0, 0, -18, 25, 0, 9
    arrLen      DWORD   LENGTHOF arr
    msgFound    BYTE    "First non-zero value found: ", 0
    msgNone     BYTE    "No non-zero value found in the array.", 0
.code
main PROC
    mov esi, OFFSET arr          
    mov ecx, arrLen              
find_nonzero:
    mov eax, [esi]               
    add esi, TYPE SDWORD         
    cmp eax, 0                   
    loopz find_nonzero           
    cmp eax, 0
    je none_found
    mov edx, OFFSET msgFound
    call WriteString
    call WriteInt                
    call Crlf
    jmp done_program
none_found:
    mov edx, OFFSET msgNone
    call WriteString
    call Crlf
done_program:
    exit
main ENDP
END main


