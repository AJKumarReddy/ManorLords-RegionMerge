    .text
    .globl worker_distance_trampoline
    .seh_proc worker_distance_trampoline
worker_distance_trampoline:
    // This call is inserted into the game's inner loop. Preserve live
    // volatile registers across the C score helper. XMM0 carries its result.
    subq $0xb8, %rsp
    .seh_stackalloc 0xb8
    .seh_endprologue
    movq %rax, 0x20(%rsp)
    movq %rcx, 0x28(%rsp)
    movq %rdx, 0x30(%rsp)
    movq %r8,  0x38(%rsp)
    movq %r9,  0x40(%rsp)
    movq %r10, 0x48(%rsp)
    movq %r11, 0x50(%rsp)
    movaps %xmm1, 0x60(%rsp)
    movaps %xmm2, 0x70(%rsp)
    movaps %xmm3, 0x80(%rsp)
    movaps %xmm4, 0x90(%rsp)
    movaps %xmm5, 0xa0(%rsp)
    movq %r14, %rcx
    movq %rdi, %rdx
    movl %r9d, %r8d
    xorps %xmm3, %xmm3
    cvtsd2ss %xmm2, %xmm3
    call worker_score_for_building
    movaps 0xa0(%rsp), %xmm5
    movaps 0x90(%rsp), %xmm4
    movaps 0x80(%rsp), %xmm3
    movaps 0x70(%rsp), %xmm2
    movaps 0x60(%rsp), %xmm1
    movq 0x50(%rsp), %r11
    movq 0x48(%rsp), %r10
    movq 0x40(%rsp), %r9
    movq 0x38(%rsp), %r8
    movq 0x30(%rsp), %rdx
    movq 0x28(%rsp), %rcx
    movq 0x20(%rsp), %rax
    addq $0xb8, %rsp
    ret
    .seh_endproc
