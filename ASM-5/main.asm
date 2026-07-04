format PE console NX
entry start

include 'WIN32A.INC'

section '.bss' data readable writeable

    hInput  dd ?
    hOutput dd ?
    bufferStr db 1000 dup(?)
    readLength dd ?
    writeLength dd ?
    n dd ?
    q dd ?

section '.data' data readable writeable

    enterStr db 13,10
    sizeof.enterStr = $ - enterStr
    error db 'Введите натуральное число!';
    sizeof.error = $ - error
    
section '.text' code readable executable

; int digitSum(int x)
digitSum:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]  
    mov ebx, 0         

    .cycle:
        test eax, eax
        jz .end

        mov edx, 0
        mov ecx, 10
        div ecx            
        add ebx, edx
        jmp .cycle

    .end:
        mov eax, ebx       
        pop ebp
        ret 4

; int countEvenDigitWhereSumGeQ(int n, int q)
countEvenDigitWhereSumGeQ:
    push ebp
    mov ebp, esp

    mov esi, 2
    mov edi, 0

    .cycle:
        cmp esi, [ebp + 8]
        jg .end

        push esi
        call digitSum

        cmp eax, [ebp + 12]
        jl .next
        inc edi
    .next:
        add esi, 2
        jmp .cycle

    .end:
        mov eax, edi
        pop ebp
        ret 8

; int sumEvenOctDigits(int n)
sumEvenOctDigits:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]
    mov ebx, 0

    .cycle:
        cmp eax, 0
        je .end

        mov edx, 0
        mov ecx, 8
        div ecx

        test edx, 1
        jnz .odd
        add ebx, edx
    .odd:
        jmp .cycle

    .end:
        mov eax, ebx
        pop ebp
        ret 4

; -------------------------------------------------------
start:

    push STD_INPUT_HANDLE
    call [GetStdHandle]
    mov [hInput], eax

    push STD_OUTPUT_HANDLE
    call [GetStdHandle]
    mov [hOutput], eax

    push 0
    push readLength
    push 1000
    push bufferStr
    push [hInput]
    call [ReadConsole]

;--
    mov ebx, 0
    cmp byte [bufferStr], '+'
    jne .not_have_sign1
    inc ebx
.not_have_sign1:
    mov ecx, [readLength]
    sub ecx, 2
    cmp ecx, 0
    jle .bad_input

.check1:
    cmp ebx, ecx
    jge .check_ok1
    mov al, byte [bufferStr + ebx]
    cmp al, '0'
    jl .bad_input
    cmp al, '9'
    jg .bad_input
    inc ebx
    jmp .check1

.check_ok1:
;--

    mov ebx, bufferStr
    mov eax, [readLength]
    mov byte [ebx + eax - 2], 0

    push bufferStr
    call [atoi]
    add esp, 4
    cmp eax, 2
    jl .bad_input
    mov [n], eax

    push 0
    push readLength
    push 1000
    push bufferStr
    push [hInput]
    call [ReadConsole]

    mov ebx, bufferStr
    mov eax, [readLength]
    mov byte [ebx + eax - 2], 0

    push bufferStr
    call [atoi]
    add esp, 4
    mov [q], eax

    push [q]
    push [n]
    call countEvenDigitWhereSumGeQ

    push 10
    push bufferStr
    push eax
    call [_itoa]
    add esp, 12

    push bufferStr
    call [lstrlen]

    push 0
    push writeLength
    push eax
    push bufferStr
    push [hOutput]
    call [WriteConsole]

    push 0
    push writeLength
    push sizeof.enterStr
    push enterStr
    push [hOutput]
    call [WriteConsole]

    push 0
    push readLength
    push 1000
    push bufferStr
    push [hInput]
    call [ReadConsole]

;--
    mov ebx, 0
    cmp byte [bufferStr], '+'
    jne .not_have_sign2
    inc ebx
.not_have_sign2:
    mov ecx, [readLength]
    sub ecx, 2
    cmp ecx, 0
    jle .bad_input

.check2:
    cmp ebx, ecx
    jge .check_ok2
    mov al, byte [bufferStr + ebx]
    cmp al, '0'
    jl .bad_input
    cmp al, '9'
    jg .bad_input
    inc ebx
    jmp .check2

.check_ok2:
;--

    mov ebx, bufferStr
    mov eax, [readLength]
    mov byte [ebx + eax - 2], 0

    push bufferStr
    call [atoi]
    add esp, 4
    test eax, eax
    jz .bad_input
    mov [n], eax

    push [n]
    call sumEvenOctDigits

    push 10
    push bufferStr
    push eax
    call [_itoa]
    add esp, 12

    push bufferStr
    call [lstrlen]

    push 0
    push writeLength
    push eax
    push bufferStr
    push [hOutput]
    call [WriteConsole]
    jmp .end

.bad_input:
    push 0
    push writeLength
    push sizeof.error
    push error
    push [hOutput]
    call [WriteConsole]

.end:
    push 0
    push writeLength
    push sizeof.enterStr
    push enterStr
    push [hOutput]
    call [WriteConsole]

    push 0
    call [ExitProcess]

section '.idata' import data readable writeable

library kernel32, 'KERNEL32.DLL',\
        msvcrt,  'MSVCRT.DLL'

import kernel32,\
    lstrlen,      'lstrlenA',\
    ExitProcess,  'ExitProcess',\
    ReadConsole,  'ReadConsoleA',\
    WriteConsole, 'WriteConsoleA',\
    GetStdHandle, 'GetStdHandle'

import msvcrt,\
    atoi,  'atoi',\
    _itoa, '_itoa'

section '.reloc' fixups data readable discardable