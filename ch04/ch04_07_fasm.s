%include "ModX86ASm3eNASM.inc"
section .text

global ReverseArrayI32_a
ReverseArrayI32_a:
  test edx, edx   ; n > 0?
  jle .Done       ; if n <= 0
  xor eax,eax     ; i = 0
  movsxd r10, edx      
  lea r9, [rsi + 4*r10 - 4] ; r9 = [n-1]

.Loop:
  mov r8d, dword [r9]      ; r8d = x[n-1-i]
  mov [rdi + 4*rax], r8d   ; y[i] = r8d  
  add rax, 1               ; i++
  sub r9, 4                ; n--
  cmp rax, r10             ; i < n?
  jl .Loop

.Done:
  ret

