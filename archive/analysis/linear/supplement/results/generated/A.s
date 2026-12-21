	.text
	.file	"A.c"
	.globl	A                               # -- Begin function A
	.p2align	4, 0x90
	.type	A,@function
A:                                      # @A
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
                                        # kill: def $edx killed $edx def $rdx
	movq	152(%rsp), %r12
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	testl	%edi, %edi
	jle	.LBB0_32
# %bb.1:                                # %entry
	testl	%edx, %edx
	jle	.LBB0_32
# %bb.2:                                # %for.cond1.preheader.lr.ph.split.us
	movq	%r9, %r14
	movq	144(%rsp), %r8
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movl	%edx, %ebp
	testl	%esi, %esi
	jle	.LBB0_3
# %bb.5:                                # %for.cond1.preheader.us.us.preheader
	movl	4(%rsp), %eax                   # 4-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	%esi, %edx
	movl	%edx, %edi
	andl	$7, %edi
	andl	$2147483640, %edx               # imm = 0x7FFFFFF8
	movq	24(%rsp), %rax                  # 8-byte Reload
	addq	$28, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rbp, %r10
	shlq	$5, %r10
	leaq	(,%rbp,4), %r11
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_15:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
                                        #   in Loop: Header=BB0_6 Depth=1
	movq	56(%rsp), %r9                   # 8-byte Reload
	incq	%r9
	movq	64(%rsp), %rax                  # 8-byte Reload
	addl	%esi, %eax
	cmpq	40(%rsp), %r9                   # 8-byte Folded Reload
	movq	144(%rsp), %r8
	je	.LBB0_21
.LBB0_6:                                # %for.cond1.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #       Child Loop BB0_10 Depth 3
                                        #       Child Loop BB0_13 Depth 3
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movl	%eax, %eax
	movq	32(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %r12
	movq	%r9, 56(%rsp)                   # 8-byte Spill
	movq	%r9, %rcx
	imulq	%rbp, %rcx
	leaq	(%r8,%rcx,4), %rbx
	movq	24(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	48(%rsp), %r15                  # 8-byte Reload
	xorl	%ecx, %ecx
	jmp	.LBB0_7
	.p2align	4, 0x90
.LBB0_14:                               # %for.cond5.for.cond.cleanup7_crit_edge.us.us.us
                                        #   in Loop: Header=BB0_7 Depth=2
	vmovss	%xmm0, (%rbx,%rcx,4)
	incq	%rcx
	addq	$4, %r15
	cmpq	%rbp, %rcx
	je	.LBB0_15
.LBB0_7:                                # %for.cond5.preheader.us.us.us
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_10 Depth 3
                                        #       Child Loop BB0_13 Depth 3
	vxorps	%xmm0, %xmm0, %xmm0
	cmpl	$8, %esi
	jae	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	xorl	%r9d, %r9d
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_9:                                # %for.body8.us.us.us.preheader
                                        #   in Loop: Header=BB0_7 Depth=2
	movq	%r15, %r8
	xorl	%r9d, %r9d
	.p2align	4, 0x90
.LBB0_10:                               # %for.body8.us.us.us
                                        #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_7 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	-28(%r12,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmovss	-24(%r12,%r9,4), %xmm2          # xmm2 = mem[0],zero,zero,zero
	vmulss	(%r8), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	leaq	(%r8,%r11), %r13
	vmulss	(%r8,%rbp,4), %xmm2, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-20(%r12,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	addq	%r11, %r13
	vmulss	(%r8,%rbp,8), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-16(%r12,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmulss	(%r13,%rbp,4), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-12(%r12,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	leaq	(%r11,%r11), %rax
	addq	%r13, %rax
	vmulss	(%r13,%rbp,8), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-8(%r12,%r9,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	leaq	(%rax,%rbp,4), %r13
	vmulss	(%rax,%rbp,4), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-4(%r12,%r9,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	vmulss	(%r11,%r13), %xmm1, %xmm1
	addq	%r11, %r13
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	(%r12,%r9,4), %xmm1             # xmm1 = mem[0],zero,zero,zero
	vmulss	(%r11,%r13), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	addq	$8, %r9
	addq	%r10, %r8
	cmpq	%r9, %rdx
	jne	.LBB0_10
.LBB0_11:                               # %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa
                                        #   in Loop: Header=BB0_7 Depth=2
	testq	%rdi, %rdi
	je	.LBB0_14
# %bb.12:                               # %for.body8.us.us.us.epil.preheader
                                        #   in Loop: Header=BB0_7 Depth=2
	movq	%r11, %r8
	imulq	%r9, %r8
	addq	%r15, %r8
	movq	16(%rsp), %rax                  # 8-byte Reload
	leaq	(%rax,%r9,4), %r9
	xorl	%r13d, %r13d
	.p2align	4, 0x90
.LBB0_13:                               # %for.body8.us.us.us.epil
                                        #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_7 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	(%r9,%r13,4), %xmm1             # xmm1 = mem[0],zero,zero,zero
	vmulss	(%r8), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	incq	%r13
	addq	%r11, %r8
	cmpq	%r13, %rdi
	jne	.LBB0_13
	jmp	.LBB0_14
.LBB0_3:                                # %for.cond1.preheader.us.preheader
	leaq	(,%rbp,4), %r15
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%eax, %ecx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$7, %ecx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	xorl	%ebx, %ebx
	cmpl	$8, %eax
	jae	.LBB0_16
# %bb.4:
	xorl	%r12d, %r12d
	movq	144(%rsp), %r13
	jmp	.LBB0_18
.LBB0_16:                               # %for.cond1.preheader.us.preheader.new
	movq	16(%rsp), %rax                  # 8-byte Reload
	andl	$2147483640, %eax               # imm = 0x7FFFFFF8
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	leal	(,%rax,8), %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
                                        # kill: def $ecx killed $ecx def $rcx
	subl	%eax, %ecx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	leal	(%rax,%rax), %ecx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	leal	(%rcx,%rcx,2), %ecx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	leal	(%rax,%rax,4), %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	leal	(,%rax,4), %ecx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	leal	(%rax,%rax,2), %eax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorl	%r12d, %r12d
	movq	144(%rsp), %r13
	.p2align	4, 0x90
.LBB0_17:                               # %for.cond1.preheader.us
                                        # =>This Inner Loop Header: Depth=1
	movl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	8(%rsp), %rax                   # 8-byte Reload
	addl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	24(%rsp), %rax                  # 8-byte Reload
	addl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	80(%rsp), %rax                  # 8-byte Reload
	addl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	32(%rsp), %rax                  # 8-byte Reload
	addl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	40(%rsp), %rax                  # 8-byte Reload
	addl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	48(%rsp), %rax                  # 8-byte Reload
	addl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	56(%rsp), %rax                  # 8-byte Reload
	addl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	addq	$8, %r12
	addl	64(%rsp), %ebx                  # 4-byte Folded Reload
	cmpq	%r12, 16(%rsp)                  # 8-byte Folded Reload
	jne	.LBB0_17
.LBB0_18:                               # %for.cond26.preheader.loopexit198.unr-lcssa
	movq	72(%rsp), %rbx                  # 8-byte Reload
	testq	%rbx, %rbx
	je	.LBB0_21
# %bb.19:                               # %for.cond1.preheader.us.epil.preheader
	imull	8(%rsp), %r12d                  # 4-byte Folded Reload
	.p2align	4, 0x90
.LBB0_20:                               # %for.cond1.preheader.us.epil
                                        # =>This Inner Loop Header: Depth=1
	movl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	addl	8(%rsp), %r12d                  # 4-byte Folded Reload
	decq	%rbx
	jne	.LBB0_20
.LBB0_21:                               # %for.cond26.preheader
	cmpl	$0, 4(%rsp)                     # 4-byte Folded Reload
	movq	152(%rsp), %r12
	movq	8(%rsp), %rdx                   # 8-byte Reload
	jle	.LBB0_32
# %bb.22:                               # %for.cond26.preheader
	testl	%edx, %edx
	jle	.LBB0_32
# %bb.23:                               # %for.cond30.preheader.us.preheader
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%ebp, %ecx
	andl	$2147483616, %ecx               # imm = 0x7FFFFFE0
	leaq	96(%r12), %r13
	movq	144(%rsp), %rsi
	addq	$96, %rsi
	movl	%edx, %edi
	shrl	$5, %edi
	andl	$67108863, %edi                 # imm = 0x3FFFFFF
	shlq	$7, %rdi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	jmp	.LBB0_24
	.p2align	4, 0x90
.LBB0_31:                               # %for.cond30.for.cond.cleanup32_crit_edge.us
                                        #   in Loop: Header=BB0_24 Depth=1
	incq	%r9
	addl	%edx, %r8d
	cmpq	%rax, %r9
	je	.LBB0_32
.LBB0_24:                               # %for.cond30.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_30 Depth 2
	movl	%r8d, %r10d
	cmpl	$32, %edx
	jae	.LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=1
	xorl	%r11d, %r11d
	jmp	.LBB0_29
	.p2align	4, 0x90
.LBB0_26:                               # %vector.body.preheader
                                        #   in Loop: Header=BB0_24 Depth=1
	leaq	(,%r10,4), %r11
	addq	%r13, %r11
	leaq	(%rsi,%r10,4), %rbx
	xorl	%r15d, %r15d
	.p2align	4, 0x90
.LBB0_27:                               # %vector.body
                                        #   Parent Loop BB0_24 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovups	-96(%rbx,%r15), %ymm0
	vmovups	-64(%rbx,%r15), %ymm1
	vmovups	-32(%rbx,%r15), %ymm2
	vmovups	(%rbx,%r15), %ymm3
	vaddps	(%r14,%r15), %ymm0, %ymm0
	vaddps	32(%r14,%r15), %ymm1, %ymm1
	vaddps	64(%r14,%r15), %ymm2, %ymm2
	vaddps	96(%r14,%r15), %ymm3, %ymm3
	vmovups	%ymm0, -96(%r11,%r15)
	vmovups	%ymm1, -64(%r11,%r15)
	vmovups	%ymm2, -32(%r11,%r15)
	vmovups	%ymm3, (%r11,%r15)
	subq	$-128, %r15
	cmpq	%r15, %rdi
	jne	.LBB0_27
# %bb.28:                               # %middle.block
                                        #   in Loop: Header=BB0_24 Depth=1
	movq	%rcx, %r11
	cmpq	%rbp, %rcx
	je	.LBB0_31
.LBB0_29:                               # %for.body33.us.preheader
                                        #   in Loop: Header=BB0_24 Depth=1
	leaq	(%r12,%r10,4), %rbx
	movq	144(%rsp), %r15
	leaq	(%r15,%r10,4), %r10
	.p2align	4, 0x90
.LBB0_30:                               # %for.body33.us
                                        #   Parent Loop BB0_24 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovss	(%r10,%r11,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	vaddss	(%r14,%r11,4), %xmm0, %xmm0
	vmovss	%xmm0, (%rbx,%r11,4)
	incq	%r11
	cmpq	%r11, %rbp
	jne	.LBB0_30
	jmp	.LBB0_31
.LBB0_32:                               # %for.cond52.preheader
	imull	4(%rsp), %edx                   # 4-byte Folded Reload
	testl	%edx, %edx
	jle	.LBB0_40
# %bb.33:                               # %for.body56.preheader
	movq	160(%rsp), %rax
	movl	%edx, %ecx
	cmpl	$32, %edx
	jae	.LBB0_35
# %bb.34:
	xorl	%edx, %edx
	jmp	.LBB0_38
.LBB0_35:                               # %vector.ph185
	movl	%ecx, %edx
	andl	$2147483616, %edx               # imm = 0x7FFFFFE0
	xorl	%esi, %esi
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_36:                               # %vector.body190
                                        # =>This Inner Loop Header: Depth=1
	vmovups	(%r12,%rsi,4), %ymm1
	vmovups	32(%r12,%rsi,4), %ymm2
	vmovups	64(%r12,%rsi,4), %ymm3
	vmovups	96(%r12,%rsi,4), %ymm4
	vmaxps	%ymm0, %ymm1, %ymm1
	vmaxps	%ymm0, %ymm2, %ymm2
	vmaxps	%ymm0, %ymm3, %ymm3
	vmaxps	%ymm0, %ymm4, %ymm4
	vmovups	%ymm1, (%rax,%rsi,4)
	vmovups	%ymm2, 32(%rax,%rsi,4)
	vmovups	%ymm3, 64(%rax,%rsi,4)
	vmovups	%ymm4, 96(%rax,%rsi,4)
	addq	$32, %rsi
	cmpq	%rsi, %rdx
	jne	.LBB0_36
# %bb.37:                               # %middle.block182
	cmpq	%rcx, %rdx
	je	.LBB0_40
.LBB0_38:                               # %for.body56.preheader197
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_39:                               # %for.body56
                                        # =>This Inner Loop Header: Depth=1
	vmovss	(%r12,%rdx,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rax,%rdx,4)
	incq	%rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_39
.LBB0_40:                               # %for.cond.cleanup55
	addq	$88, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	vzeroupper
	retq
.Lfunc_end0:
	.size	A, .Lfunc_end0-A
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
