format PE console NX 

entry start

include 'WIN32A.INC' 
                     
section '.bss' data readable writeable ; секция неинициализированных данных
    
    hInput dd ? ; переменная для хранения дескриптора ввода      
    hOutput dd ? ; переменная для хранения дескриптора вывода

    buf dd ? 

    dwNumber1 dd ? 
    dwNumber2 dd ? 
    dwNumber3 dd ? 

    stroke1 db 1000 dup(" ")  
    stroke2 db 1000 dup(" ") 
    stroke3 db 1000 dup(" ") 

section '.data' data readable writeable ; секция инициализированных данных                    

    ; части картинки
    part1 db '    '
    sizeof.part1 = $ - part1

    part2 db 13,10,'┌────────────┐',13,10,'|░░░░░░░░░░░░|',13,10,'|░'
    sizeof.part2 = $ - part2

    part3 db '░|',13,10,'|░░░╔════════╧═══╗',13,10,'└───╢▒▒▒▒▒▒▒▒▒▒▒▒║',13,10,'    ║▒'
    sizeof.part3 = $ - part3

    part4 db '▒║',13,10,'    ║▒▒▒▒▒▒▒▒▒▒▒▒║',13,10,'    ╚════════════╝'
    sizeof.part4 = $ - part4
    
section '.text' code readable executable ; секция кода программы

start: ; <========================================================================================================
;     cccccccccc
; ┌────────────┐
; │░░░░░░░░░░░░│
; │░aaaaaaaaaa░│
; │░░░╔════════╧═══╗
; └───╢▒▒▒▒▒▒▒▒▒▒▒▒║
;     ║▒bbbbbbbbbb▒║
;     ║▒▒▒▒▒▒▒▒▒▒▒▒║
;     ╚════════════╝

    ; === ПОЛУЧЕНИЕ ДЕСКРИПТОРОВ ===
    ; получение дескриптора стандартного ввода
    push STD_INPUT_HANDLE
    call [GetStdHandle]
    mov [hInput], eax

    ; получение дескриптора стандартного вывода
    push STD_OUTPUT_HANDLE
    call [GetStdHandle]
    mov [hOutput], eax

    ; === ВВОД СТРОК ===
    ; ввод stroke1
    push 0                      
    push dwNumber1              ; количество прочитанных символов
    push 1000                   ; читаем 1000 символ
    push stroke1                ; буфер
    push [hInput]               
    call [ReadConsole]

    ; Отрезаем \r\n
    mov ebx, stroke1
    mov eax, [dwNumber1]
    mov byte [ ebx + eax - 1 ], ' '
    mov byte [ ebx + eax - 2 ], ' '

    ; ввод stroke2
    push 0                      
    push dwNumber2              ; количество прочитанных символов
    push 1000                   ; читаем 1000 символ
    push stroke2                ; буфер
    push [hInput]               
    call [ReadConsole]

    ; Отрезаем \r\n
    mov ebx, stroke2
    mov eax, [dwNumber2]
    mov byte [ EBX + EAX - 1 ], ' '
    mov byte [ EBX + EAX - 2 ], ' '

    ; ввод stroke3
    push 0                      
    push dwNumber3              ; количество прочитанных символов
    push 1000                   ; читаем 1000 символ
    push stroke3                ; буфер
    push [hInput]               
    call [ReadConsole]

    ; Отрезаем \r\n
    mov ebx, stroke3
    mov eax, [dwNumber3]
    mov byte [ EBX + EAX - 1 ], ' '
    mov byte [ EBX + EAX - 2 ], ' '

    ; === КРАСИВЫЙ ВЫВОД ===
    ; part1
    push 0                      
    push buf                    ; количество выведенных символов
    push sizeof.part1           ; сколько нужно вывести
    push part1                  ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    ; stroke1
    push 0                      
    push buf                    ; количество выведенных символов
    push 10                     ; сколько нужно вывести
    push stroke1                ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    ; part2
    push 0                      
    push buf                    ; количество выведенных символов
    push sizeof.part2           ; сколько нужно вывести
    push part2                  ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    ; stroke2
    push 0                      
    push buf                    ; количество выведенных символов
    push 10                     ; сколько нужно вывести
    push stroke2                ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    ; part3
    push 0                      
    push buf                    ; количество выведенных символов
    push sizeof.part3           ; сколько нужно вывести
    push part3                  ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    ; stroke3
    push 0                      
    push buf                    ; количество выведенных символов
    push 10                     ; сколько нужно вывести
    push stroke3                ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    ; part4
    push 0                      
    push buf                    ; количество выведенных символов
    push sizeof.part4           ; сколько нужно вывести
    push part4                  ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    ; Чтоб консоль не закрывалась
    push 0             
    push buf                
    push 1           
    push buf         
    push [hInput]       
    call [ReadConsole]

    push 0         
    call [ExitProcess] ; <=====================================================================================

section '.idata' import data readable writeable ; секция таблицы импорта
                                                ; здесь описываются используемые DLL

library kernel32, 'KERNEL32.DLL'
; kernel32 ? имя библиотеки
; KERNEL32.DLL ? системная библиотека Windows

import kernel32,\
    ExitProcess, 'ExitProcess',\
    GetStdHandle, 'GetStdHandle',\
    WriteConsole, 'WriteConsoleA',\
    ReadConsole, 'ReadConsoleA'
; описание импортируемых функций из kernel32.dll

; BOOL WINAPI ReadConsole(
;     HANDLE hConsoleInput,
;     LPVOID lpBuffer,
;     DWORD nNumberOfCharsToRead,
;     LPDWORD lpNumberOfCharsRead,
;     LPVOID pInputControl
; )

; BOOL WINAPI WriteConsole(
;     HANDLE hConsoleOutput,
;     const VOID *lpBuffer,
;     DWORD nNumberOfCharsToWrite,
;     LPDWORD lpNumberOfCharsWritten,
;     LPVOID lpReserved
; )

section '.reloc' fixups data readable discardable
; таблица релокаций (перемещения адресов)
; discardable ? может быть выгружена из памяти после загрузки