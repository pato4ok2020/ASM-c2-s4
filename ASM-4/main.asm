format PE console NX
entry start

include 'WIN32A.INC'

section '.bss' data readable writeable

    hInput dd ?
    hOutput dd ?

    bufferStr db 1000 dup(?)
    readLength dd ?
    writeLength dd ?
    arrayLength dd ?
    array dd 1000 dup(?)

section '.data' data readable writeable

    template db "%d ",0
    a0 dd 18
    d dd 43

    notAPosDigit db 'Длина должна быть целым положительным числом не больше 1000!',13,10
    sizeof.notAPosDigit = $ - notAPosDigit

    enterStr db 13,10
    sizeof.enterStr = $ - enterStr

section '.text' code readable executable

arrayToStr: ; void arrayToStr(buffer, array, length)
    push EBP
    mov EBP, ESP

    .cycle:
        cmp dword ptr EBP + 16, 0
        je .end

        mov EAX, [ EBP + 12 ] 
        push dword [ EAX ]                   
        push template                         
        push dword [ EBP + 8 ]               
        call [ wsprintf ]     
        add ESP, 12
                   
        add [ EBP + 8 ], EAX                          
        add dword ptr EBP + 12, 4                       
        dec dword ptr EBP + 16    
        jmp .cycle

    .end:
        pop EBP
        ret 12

fillArray: ; void fillArray(array, length, a0, d)
    push ebp
    mov ebp, esp

    mov esi, [ebp + 8]
    mov ecx, 0
    .cycle:
        cmp ecx, [ebp + 12]
        jge .end

        mov eax, [ebp + 20]   
        imul eax, ecx
        add eax, [ebp + 16]    
        mov [esi], eax

        add esi, 4
        inc ecx
        jmp .cycle

    .end:
        pop ebp
        ret 16

sumArray: ; int sumArray(array, length)
    push ebp
    mov ebp, esp

    mov esi, [ebp + 8]
    mov ecx, 0
    mov eax, 0

    .cycle:
        cmp ecx, [ebp + 12]
        jge .end

        add eax, [esi]
        add esi, 4
        add ecx, 1
        jmp .cycle

    .end:
        pop ebp
        ret 8

modifyArray: ; void modifyArray(array, length)
    push ebp
    mov ebp, esp

    mov esi, [ebp + 8]     
    mov ecx, 0         

    .main_cycle:
        cmp ecx, [ebp + 12]
        jge .end_main_cycle

        mov eax, [esi + ecx*4]
        mov ebx, 0            

        .cycle:
            cmp eax, 0
            je .end_cycle

            mov edx, 0
            mov edi, 10
            div edi                
            add ebx, edx
            jmp .cycle

    .end_cycle:
        mov [esi + ecx*4], ebx

        add ecx, 9
        jmp .main_cycle

    .end_main_cycle:
        pop ebp
        ret 8

start: ; main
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

    mov ebx, 0
    cmp byte [bufferStr], '+'
    jne .no_sign
    inc ebx
    .no_sign:

        mov ecx, [readLength]
        sub ecx, 2

    .check:
        cmp ebx, ecx
        jge .convert

        mov al, [bufferStr + ebx]
        cmp al, '0'
        jl .bad
        cmp al, '9'
        jg .bad

        inc ebx
        jmp .check

    .convert:
        mov eax, [readLength]
        mov byte [bufferStr + eax - 2], 0

    push bufferStr
    call [atoi]
    add esp, 4

    cmp eax, 1
    jl .bad
    cmp eax, 1000
    jg .bad

    mov [arrayLength], eax

    push [d]
    push [a0]
    push [arrayLength]
    push array
    call fillArray

    push [arrayLength]
    push array
    push bufferStr
    call arrayToStr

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

    push [arrayLength]
    push array
    call sumArray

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

    push [arrayLength]
    push array
    call modifyArray

    push [arrayLength]
    push array
    push bufferStr
    call arrayToStr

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

    push [arrayLength]
    push array
    call sumArray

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

.bad:
    push 0
    push writeLength
    push sizeof.notAPosDigit
    push notAPosDigit
    push [hOutput]
    call [WriteConsole]

.end:
    push 0
    call [ExitProcess]


section '.idata' import data readable writeable
library kernel32, 'KERNEL32.DLL',\
        msvcrt, 'MSVCRT.DLL',\
        user32, 'USER32.DLL'

import kernel32,\
    lstrlen, 'lstrlenA',\
    ExitProcess, 'ExitProcess',\
    ReadConsole, 'ReadConsoleA',\
    WriteConsole, 'WriteConsoleA',\
    GetStdHandle, 'GetStdHandle'

import msvcrt,\
    atoi, 'atoi',\
    _itoa, '_itoa'

import user32,\
    wsprintf, 'wsprintfA'
