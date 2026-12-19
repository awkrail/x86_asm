%include "ModX86ASm3eNASM.inc"

section .text
extern g_ValMax

global CalcSumCubes_a
CalcSumCubes_a:
; Check n is equal to zero
  test rsi,rsi ; n <= 0?
  jl BadArg
  cmp rsi,[g_ValMax]
  jg BadArg

; Initialize
  xor r10,r10  ; i = 0
  xor eax,eax  ; sum = 0
  test rsi,rsi
  jz Done

Loop1:
  add r10,1
  mov r11,r10
  imul r11,r10
  imul r11,r10
  add rax,r11
  cmp r10,rsi
  jl Loop1

Done:
  mov [rdi],rax
  mov eax,1
  ret

BadArg:
  xor eax,eax
  ret
