	.text
	.file	"B.c"
	.globl	B                               # -- Begin function B
	.p2align	4, 0x90
	.type	B,@function
B:                                      # @B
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
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r8, -32(%rsp)                  # 8-byte Spill
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	testl	%edi, %edi
	jle	.LBB0_23
# %bb.1:                                # %entry
	testl	%edx, %edx
	jle	.LBB0_23
# %bb.2:                                # %for.cond1.preheader.lr.ph.split.us
	movq	72(%rsp), %r12
	testl	%esi, %esi
	jle	.LBB0_3
# %bb.6:                                # %for.cond1.preheader.us.us.preheader
	movl	%edx, %edx
	movl	%edi, %eax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	movl	%esi, %r10d
	movl	%r10d, %r11d
	andl	$7, %r11d
	andl	$2147483640, %r10d              # imm = 0x7FFFFFF8
	movq	-56(%rsp), %rax                 # 8-byte Reload
	addq	$28, %rax
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	movq	%rdx, %r14
	shlq	$5, %r14
	leaq	(,%rdx,4), %r15
	xorl	%eax, %eax
	vxorps	%xmm0, %xmm0, %xmm0
	xorl	%edi, %edi
	jmp	.LBB0_7
	.p2align	4, 0x90
.LBB0_16:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
                                        #   in Loop: Header=BB0_7 Depth=1
	movq	-24(%rsp), %rdi                 # 8-byte Reload
	incq	%rdi
	movq	-16(%rsp), %rax                 # 8-byte Reload
	addl	%esi, %eax
	cmpq	-40(%rsp), %rdi                 # 8-byte Folded Reload
	movq	72(%rsp), %r12
	je	.LBB0_23
.LBB0_7:                                # %for.cond1.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #       Child Loop BB0_11 Depth 3
                                        #       Child Loop BB0_14 Depth 3
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	movl	%eax, %ecx
	movq	-48(%rsp), %rax                 # 8-byte Reload
	leaq	(%rax,%rcx,4), %rbp
	movq	%rdi, -24(%rsp)                 # 8-byte Spill
	movq	%rdi, %rax
	imulq	%rdx, %rax
	leaq	(%r12,%rax,4), %rax
	movq	-56(%rsp), %rdi                 # 8-byte Reload
	leaq	(%rdi,%rcx,4), %rcx
	movq	%rcx, -8(%rsp)                  # 8-byte Spill
	movq	-32(%rsp), %r12                 # 8-byte Reload
	xorl	%ebx, %ebx
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_15:                               # %for.cond5.for.cond.cleanup7_crit_edge.us.us.us
                                        #   in Loop: Header=BB0_8 Depth=2
	vaddss	(%r9,%rbx,4), %xmm1, %xmm1
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rax,%rbx,4)
	incq	%rbx
	addq	$4, %r12
	cmpq	%rdx, %rbx
	je	.LBB0_16
.LBB0_8:                                # %for.cond5.preheader.us.us.us
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_11 Depth 3
                                        #       Child Loop BB0_14 Depth 3
	vxorps	%xmm1, %xmm1, %xmm1
	cmpl	$8, %esi
	jae	.LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_12
	.p2align	4, 0x90
.LBB0_10:                               # %for.body8.us.us.us.preheader
                                        #   in Loop: Header=BB0_8 Depth=2
	movq	%r12, %r8
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_11:                               # %for.body8.us.us.us
                                        #   Parent Loop BB0_7 Depth=1
                                        #     Parent Loop BB0_8 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	-28(%rbp,%rcx,4), %xmm2         # xmm2 = mem[0],zero,zero,zero
	vmovss	-24(%rbp,%rcx,4), %xmm3         # xmm3 = mem[0],zero,zero,zero
	vmulss	(%r8), %xmm2, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	leaq	(%r8,%r15), %r13
	vmulss	(%r8,%rdx,4), %xmm3, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	-20(%rbp,%rcx,4), %xmm2         # xmm2 = mem[0],zero,zero,zero
	addq	%r15, %r13
	vmulss	(%r8,%rdx,8), %xmm2, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	-16(%rbp,%rcx,4), %xmm2         # xmm2 = mem[0],zero,zero,zero
	vmulss	(%r13,%rdx,4), %xmm2, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	-12(%rbp,%rcx,4), %xmm2         # xmm2 = mem[0],zero,zero,zero
	leaq	(%r15,%r15), %rdi
	addq	%r13, %rdi
	vmulss	(%r13,%rdx,8), %xmm2, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	-8(%rbp,%rcx,4), %xmm2          # xmm2 = mem[0],zero,zero,zero
	leaq	(%rdi,%rdx,4), %r13
	vmulss	(%rdi,%rdx,4), %xmm2, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	-4(%rbp,%rcx,4), %xmm2          # xmm2 = mem[0],zero,zero,zero
	vmulss	(%r15,%r13), %xmm2, %xmm2
	addq	%r15, %r13
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	(%rbp,%rcx,4), %xmm2            # xmm2 = mem[0],zero,zero,zero
	vmulss	(%r15,%r13), %xmm2, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	addq	$8, %rcx
	addq	%r14, %r8
	cmpq	%rcx, %r10
	jne	.LBB0_11
.LBB0_12:                               # %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa
                                        #   in Loop: Header=BB0_8 Depth=2
	testq	%r11, %r11
	je	.LBB0_15
# %bb.13:                               # %for.body8.us.us.us.epil.preheader
                                        #   in Loop: Header=BB0_8 Depth=2
	movq	%r15, %r8
	imulq	%rcx, %r8
	addq	%r12, %r8
	movq	-8(%rsp), %rdi                  # 8-byte Reload
	leaq	(%rdi,%rcx,4), %rcx
	xorl	%r13d, %r13d
	.p2align	4, 0x90
.LBB0_14:                               # %for.body8.us.us.us.epil
                                        #   Parent Loop BB0_7 Depth=1
                                        #     Parent Loop BB0_8 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	(%rcx,%r13,4), %xmm2            # xmm2 = mem[0],zero,zero,zero
	vmulss	(%r8), %xmm2, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	incq	%r13
	addq	%r15, %r8
	cmpq	%r13, %r11
	jne	.LBB0_14
	jmp	.LBB0_15
.LBB0_3:                                # %for.cond1.preheader.us.preheader
	movl	%edi, %eax
	movl	%edx, %ecx
	movl	%ecx, %esi
	andl	$2147483616, %esi               # imm = 0x7FFFFFE0
	leaq	96(%r12), %rdi
	movl	%edx, %r8d
	shrl	$5, %r8d
	andl	$67108863, %r8d                 # imm = 0x3FFFFFF
	shlq	$7, %r8
	xorl	%r10d, %r10d
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	xorl	%r11d, %r11d
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_22:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us63
                                        #   in Loop: Header=BB0_4 Depth=1
	incq	%r11
	addl	%edx, %r10d
	cmpq	%rax, %r11
	je	.LBB0_23
.LBB0_4:                                # %for.cond1.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_21 Depth 2
	movl	%r10d, %ebx
	cmpl	$32, %edx
	jae	.LBB0_17
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	xorl	%r14d, %r14d
	jmp	.LBB0_20
	.p2align	4, 0x90
.LBB0_17:                               # %vector.body.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	leaq	(%rdi,%rbx,4), %r14
	xorl	%r15d, %r15d
	.p2align	4, 0x90
.LBB0_18:                               # %vector.body
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vaddps	(%r9,%r15), %ymm1, %ymm2
	vaddps	32(%r9,%r15), %ymm1, %ymm3
	vaddps	64(%r9,%r15), %ymm1, %ymm4
	vaddps	96(%r9,%r15), %ymm1, %ymm5
	vmaxps	%ymm1, %ymm2, %ymm2
	vmaxps	%ymm1, %ymm3, %ymm3
	vmaxps	%ymm1, %ymm4, %ymm4
	vmaxps	%ymm1, %ymm5, %ymm5
	vmovups	%ymm2, -96(%r14,%r15)
	vmovups	%ymm3, -64(%r14,%r15)
	vmovups	%ymm4, -32(%r14,%r15)
	vmovups	%ymm5, (%r14,%r15)
	subq	$-128, %r15
	cmpq	%r15, %r8
	jne	.LBB0_18
# %bb.19:                               # %middle.block
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	%rsi, %r14
	cmpq	%rcx, %rsi
	je	.LBB0_22
.LBB0_20:                               # %for.cond5.preheader.us51.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	leaq	(%r12,%rbx,4), %rbx
	.p2align	4, 0x90
.LBB0_21:                               # %for.cond5.preheader.us51
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vaddss	(%r9,%r14,4), %xmm0, %xmm2
	vmaxss	%xmm0, %xmm2, %xmm2
	vmovss	%xmm2, (%rbx,%r14,4)
	incq	%r14
	cmpq	%r14, %rcx
	jne	.LBB0_21
	jmp	.LBB0_22
.LBB0_23:                               # %for.cond.cleanup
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
	.size	B, .Lfunc_end0-B
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
