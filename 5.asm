INCLUDE Irvine32.inc
.data
    plainText   BYTE    "This is a Plaintext message", 0
    msgLen      EQU     ($ - plainText) - 1
    keyStr      BYTE    "ABXmv#7"
    keyLen      EQU     $ - keyStr
    cipherText  BYTE    msgLen DUP(0), 0
    decrypted   BYTE    msgLen DUP(0), 0
    msgOrig     BYTE    "Original Plaintext : ", 0
    msgEnc      BYTE    "Encrypted Ciphertext: ", 0
    msgDec      BYTE    "Decrypted Plaintext: ", 0
.code
main PROC
    mov esi, OFFSET plainText
    mov ebx, OFFSET cipherText
    mov ecx, msgLen
    xor edi, edi                 
encrypt_loop:
    mov al, [esi]
    xor al, keyStr[edi]          
    mov [ebx], al
    inc esi
    inc ebx
    inc edi
    cmp edi, keyLen
    jb encrypt_next
    xor edi, edi                 
encrypt_next:
    loop encrypt_loop
    mov esi, OFFSET cipherText
    mov ebx, OFFSET decrypted
    mov ecx, msgLen
    xor edi, edi                 
decrypt_loop:
    mov al, [esi]
    xor al, keyStr[edi]          
    mov [ebx], al
    inc esi
    inc ebx
    inc edi
    cmp edi, keyLen
    jb decrypt_next
    xor edi, edi               
decrypt_next:
    loop decrypt_loop
    mov edx, OFFSET msgOrig
    call WriteString
    mov edx, OFFSET plainText
    call WriteString
    call Crlf
    mov edx, OFFSET msgEnc
    call WriteString
    mov edx, OFFSET cipherText
    call WriteString
    call Crlf
    mov edx, OFFSET msgDec
    call WriteString
    mov edx, OFFSET decrypted
    call WriteString
    call Crlf
    exit
main ENDP
END main



