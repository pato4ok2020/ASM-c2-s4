format PE console NX

entry start 

include 'WIN32A.INC' 

section '.bss' data readable writeable ; секция неинициализированных данных

    hInput dd ? ; переменная для хранения дескриптора ввода
    hOutput dd ? ; переменная для хранения дескриптора вывода
    dwNumber dd ?
    buf dd ?     
    stroke db 1000 dup(?)

section '.data' data readable writeable 

    figure_open_bracket db '{'
    figure_close_bracket db '}'

section '.text' code readable executable 

start: ; <========================================================================================================

    ; получение дескриптора стандартного ввода
    push STD_INPUT_HANDLE
    call [GetStdHandle]
    mov [hInput], eax

    ; получение дескриптора стандартного вывода
    push STD_OUTPUT_HANDLE
    call [GetStdHandle]
    mov [hOutput], eax

    ; ввод строки
    push 0              
    push dwNumber       ; количество прочитанных символов
    push 1000           ; сколько нужно прочитать
    push stroke         ; куда записать
    push [hInput]       
    call [ReadConsole]

    ; {
    push 0                     
    push buf                    ; количество выведенных символов
    push 1                      ; сколько нужно вывести
    push figure_open_bracket    ; что нужно вывести
    push [hOutput]              
    call [WriteConsole]

    mov eax, [dwNumber]
    sub eax, 2

    ; Строка
    push 0              
    push dwNumber       ; количество выведенных символов
    push eax            ; сколько нужно вывести
    push stroke         ; что нужно вывести
    push [hOutput]      
    call [WriteConsole]

    ; }
    push 0                      
    push buf                    ; количество выведенных символов
    push 1                      ; сколько нужно вывести
    push figure_close_bracket   ; что нужно вывести
    push [hOutput]             
    call [WriteConsole]

    push 0         
    call [ExitProcess] ; <=====================================================================================

section '.idata' import data readable writeable 
                                                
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