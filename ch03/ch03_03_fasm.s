%include "ModX86ASm3eNASM.inc"

section .rdata
PrimeNums:  dd 2, 3, 5, 7, 11, 13, 17, 19, 23
            dd 29, 31, 37, 41, 43, 47, 53, 59
            dd 61, 67, 71, 73, 79, 83, 89, 97

global g_NumPrimes_a
g_NumPrimes_a: dd ($ - PrimeNums) / 4

section .data
global g_SumPrimes_a
g_SumPrimes_a: dd - 9999
section .text

global MemAddressing_a
MemAddressing_a:

; Make sure i is valid
  cmp edi,-1
  jle InvalidIndex
  cmp edi,[g_NumPrimes_a]
  jge InvalidIndex

; Initialize
  movsxd r10,edi
  lea r11,[PrimeNums]

; Memory addressing
  mov rdi,r10   ; rdi = i
  shl rdi,2     ; rdi = i * 4
  mov rax,r11   ; rax = PrimeNums
  add rax,rdi   ; rax = PrimeNums + i * 4
  mov eax,[rax] ; eax = PrimeNums[i]
  mov [rsi],eax ; save to v1

; Memory addressing - base + index_register
  mov rdi,r10        ; rdi = i
  shl rdi,2          ; rdi = i * 4
  mov eax,[r11+rdi]  ; eax = PrimeNums[i]
  mov [rdx],eax      ; save to v2

; Memory addressing - base + index*scale
  mov eax,[r11+r10*4]
  mov [rcx],eax

; Memory addressing - base + index*scale + disp
  sub r11,42
  mov eax,[r11+r10*4+42]
  mov [r8],eax

; Memory addressing - RIP relative
  add [g_SumPrimes_a],eax
  mov eax,1
  ret

InvalidIndex:
  xor eax,eax
  ret
