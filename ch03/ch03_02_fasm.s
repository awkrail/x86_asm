%include "ModX86ASm3eNASM.inc"
section .text
global CalcResultI64_a
CalcResultI64_a:
  movsx rax,dil   ; a
  movsx rsi,si    ; b
  movsxd rdx,edx  ; c
  imul rax,rsi
  imul rax,rdx
  imul rax,rcx    ; a*b*c*d

  movsx r8,r8b    ; e
  movsx r9,r9w    ; f
  movsxd r10,dword [rsp+8] ; g
  imul r8,r9
  imul r8,r10
  imul r8,[rsp+16] ; e*f*g*h

  add rax,r8
  ret

global CalcResultU64_a
CalcResultU64_a:
  movzx rax,dil   ; a
  movzx rsi,si    ; b
  mov edx,edx     ; c
  add rax,rsi
  add rax,rdx
  add rax,rcx     ; a+b+c+d

  movzx r8,r8b    ; e
  movzx r9,r9w    ; f
  mov r10d,[rsp+8] ; g
  add r8,r9
  add r8,r10
  add r8,[rsp+16] ; e+f+g+h

  xor edx,edx
  div r8

  mov r10,[rsp+24]
  mov r11,[rsp+32]
  mov [r10],rax
  mov [r11],rdx
  ret
