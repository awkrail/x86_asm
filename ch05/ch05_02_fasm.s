%include "ModX86ASm3eNASM.inc"

section .text
global CalcMeanF64_avx
CalcMeanF64_avx:
  test rdx,rdx  ; n == 0?
  mov rax, 0    ; i = 0
  jz .Done
  vxorps xmm0, xmm0, xmm0 ; sum = 0
  
.Loop:
  vmovsd xmm1, qword [rsi + rax*8] ; xmm1 = x[i]
  vaddsd xmm0, xmm0, xmm1 ; mean += x[i]
  add rax,1               ; i++
  cmp rax,rdx             ; i == n?
  jb .Loop


  vcvtsi2sd xmm1, rdx     ; (double)n
  vdivsd xmm0, xmm1       ; xmm0/n
  vmovsd qword [rdi], xmm0
  mov rax,1               ; success

.Done:
  ret
