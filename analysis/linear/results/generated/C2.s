	.text
	.file	"C2.c"
	.globl	C2                              # -- Begin function C2
	.p2align	4, 0x90
	.type	C2,@function
C2:                                     # @C2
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
	subq	$1256, %rsp                     # imm = 0x4E8
	.cfi_def_cfa_offset 1312
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r8, 160(%rsp)                  # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movl	%edx, %ebx
	movq	1320(%rsp), %r14
	testl	%edi, %edi
	jle	.LBB0_60
# %bb.1:                                # %entry
	testl	%ebx, %ebx
	jle	.LBB0_60
# %bb.2:                                # %for.cond1.preheader.lr.ph.split.us
	movq	%r9, 192(%rsp)                  # 8-byte Spill
	movl	%ebx, %eax
	movl	%edi, 132(%rsp)                 # 4-byte Spill
	movl	%edi, %ecx
	testl	%esi, %esi
	movq	%rbx, 96(%rsp)                  # 8-byte Spill
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	jle	.LBB0_3
# %bb.10:                               # %for.cond1.preheader.us.us.preheader
	movl	%esi, %r15d
	leal	(,%rbx,8), %edx
	movq	%rdx, 152(%rsp)                 # 8-byte Spill
	movq	160(%rsp), %rdx                 # 8-byte Reload
	addq	$96, %rdx
	movq	%rdx, 200(%rsp)                 # 8-byte Spill
	movq	%rax, %rdx
	shlq	$7, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	leaq	(,%rax,4), %r13
	xorl	%eax, %eax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	xorl	%edx, %edx
	movq	%r15, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_39:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
                                        #   in Loop: Header=BB0_11 Depth=1
	movq	64(%rsp), %rdx                  # 8-byte Reload
	addq	$8, %rdx
	incq	144(%rsp)                       # 8-byte Folded Spill
	movq	88(%rsp), %rax                  # 8-byte Reload
	addq	152(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rcx                  # 8-byte Reload
	cmpq	%rcx, %rdx
	jae	.LBB0_42
.LBB0_11:                               # %for.cond1.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_13 Depth 2
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_16 Depth 4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
                                        #       Child Loop BB0_28 Depth 3
                                        #         Child Loop BB0_34 Depth 4
                                        #         Child Loop BB0_36 Depth 4
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	subq	%rdx, %rax
	jle	.LBB0_39
# %bb.12:                               # %for.body4.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_11 Depth=1
	movq	144(%rsp), %rcx                 # 8-byte Reload
	imulq	152(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 208(%rsp)                 # 8-byte Spill
	cmpl	$8, %eax
	movl	$8, %ecx
	cmovgel	%ecx, %eax
	cltq
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	movl	%ebx, %eax
	xorl	%r14d, %r14d
	jmp	.LBB0_13
	.p2align	4, 0x90
.LBB0_38:                               # %for.cond.cleanup56.us.us.us.us
                                        #   in Loop: Header=BB0_13 Depth=2
	movl	44(%rsp), %r14d                 # 4-byte Reload
	addl	$32, %r14d
	movq	176(%rsp), %rcx                 # 8-byte Reload
	incq	%rcx
	movl	140(%rsp), %eax                 # 4-byte Reload
	addl	$-32, %eax
	addq	$32, 168(%rsp)                  # 8-byte Folded Spill
	movq	96(%rsp), %rbx                  # 8-byte Reload
	cmpl	%ebx, %r14d
	jge	.LBB0_39
.LBB0_13:                               # %for.body4.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_16 Depth 4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
                                        #       Child Loop BB0_28 Depth 3
                                        #         Child Loop BB0_34 Depth 4
                                        #         Child Loop BB0_36 Depth 4
	cmpl	$32, %eax
	movl	$32, %edx
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	cmovll	%eax, %edx
	cmpq	$1, %rdx
	adcq	$0, %rdx
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
	movl	%ecx, %eax
	shll	$5, %eax
	movl	%ebx, %ebp
	subl	%eax, %ebp
	cmpl	$32, %ebp
	movl	$32, %eax
	cmovgel	%eax, %ebp
	cmpl	$1, %ebp
	movl	%ebp, %r12d
	adcl	$0, %r12d
	movl	$1024, %edx                     # imm = 0x400
	leaq	224(%rsp), %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movl	%ebx, %ecx
	movl	%r14d, 44(%rsp)                 # 4-byte Spill
	subl	%r14d, %ecx
	cmpl	$32, %ecx
	movl	$32, %eax
	cmovll	%ecx, %eax
	testl	%ecx, %ecx
	jle	.LBB0_38
# %bb.14:                               # %for.cond18.preheader.us.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_13 Depth=2
	movl	%ecx, 136(%rsp)                 # 4-byte Spill
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movl	%ecx, %edi
	shrl	$5, %edi
	andl	$-32, %ecx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movslq	44(%rsp), %rcx                  # 4-byte Folded Reload
	movq	160(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movq	200(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	shlq	$7, %rdi
	leaq	-1(%r12), %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	176(%rsp), %rcx                 # 8-byte Reload
	shlq	$5, %rcx
	addq	208(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 216(%rsp)                 # 8-byte Spill
	movl	%eax, %edx
	movl	%r12d, %r10d
	andl	$-32, %r10d
	xorl	%r11d, %r11d
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_25:                               # %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_15 Depth=3
	movq	48(%rsp), %rax                  # 8-byte Reload
	addq	%rax, 72(%rsp)                  # 8-byte Folded Spill
	addq	%rax, 32(%rsp)                  # 8-byte Folded Spill
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %r11
	cmpq	%r15, %rax
	jae	.LBB0_26
.LBB0_15:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_16 Depth 4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
	leaq	32(%r11), %rcx
	cmpq	%rcx, %r15
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	cmovbq	%r15, %rcx
	leaq	224(%rsp), %rax
	leaq	320(%rsp), %rsi
	xorl	%ebx, %ebx
	movq	%r11, 120(%rsp)                 # 8-byte Spill
	jmp	.LBB0_16
	.p2align	4, 0x90
.LBB0_24:                               # %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_16 Depth=4
	incq	%rbx
	subq	$-128, %rsi
	subq	$-128, %rax
	cmpq	24(%rsp), %rbx                  # 8-byte Folded Reload
	movq	112(%rsp), %r15                 # 8-byte Reload
	movq	120(%rsp), %r11                 # 8-byte Reload
	jge	.LBB0_25
.LBB0_16:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
	movq	64(%rsp), %r8                   # 8-byte Reload
	addq	%rbx, %r8
	imulq	%r15, %r8
	movq	16(%rsp), %r9                   # 8-byte Reload
	leaq	(%r9,%r8,4), %r14
	movq	32(%rsp), %r8                   # 8-byte Reload
	movq	72(%rsp), %r9                   # 8-byte Reload
	jmp	.LBB0_17
	.p2align	4, 0x90
.LBB0_23:                               # %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=5
	incq	%r11
	addq	%r13, %r9
	addq	%r13, %r8
	cmpq	%rcx, %r11
	jae	.LBB0_24
.LBB0_17:                               # %for.cond27.preheader.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        #         Parent Loop BB0_16 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
	vmovss	(%r14,%r11,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	cmpl	$32, %ebp
	jae	.LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=5
	xorl	%r15d, %r15d
	jmp	.LBB0_22
	.p2align	4, 0x90
.LBB0_19:                               # %vector.ph461
                                        #   in Loop: Header=BB0_17 Depth=5
	vbroadcastss	%xmm0, %ymm1
	xorl	%r15d, %r15d
	.p2align	4, 0x90
.LBB0_20:                               # %vector.body466
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        #         Parent Loop BB0_16 Depth=4
                                        #           Parent Loop BB0_17 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulps	-96(%r9,%r15), %ymm1, %ymm2
	vmulps	-64(%r9,%r15), %ymm1, %ymm3
	vmulps	-32(%r9,%r15), %ymm1, %ymm4
	vmulps	(%r9,%r15), %ymm1, %ymm5
	vaddps	-96(%rsi,%r15), %ymm2, %ymm2
	vaddps	-64(%rsi,%r15), %ymm3, %ymm3
	vaddps	-32(%rsi,%r15), %ymm4, %ymm4
	vaddps	(%rsi,%r15), %ymm5, %ymm5
	vmovups	%ymm2, -96(%rsi,%r15)
	vmovups	%ymm3, -64(%rsi,%r15)
	vmovups	%ymm4, -32(%rsi,%r15)
	vmovups	%ymm5, (%rsi,%r15)
	subq	$-128, %r15
	cmpq	%r15, %rdi
	jne	.LBB0_20
# %bb.21:                               # %middle.block458
                                        #   in Loop: Header=BB0_17 Depth=5
	movq	%r10, %r15
	cmpq	%r12, %r10
	je	.LBB0_23
	.p2align	4, 0x90
.LBB0_22:                               # %for.body30.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        #         Parent Loop BB0_16 Depth=4
                                        #           Parent Loop BB0_17 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulss	(%r8,%r15,4), %xmm0, %xmm1
	vaddss	(%rax,%r15,4), %xmm1, %xmm1
	vmovss	%xmm1, (%rax,%r15,4)
	incq	%r15
	cmpq	%rdx, %r15
	jb	.LBB0_22
	jmp	.LBB0_23
	.p2align	4, 0x90
.LBB0_26:                               # %for.cond59.preheader.lr.ph.us.us.us.us
                                        #   in Loop: Header=BB0_13 Depth=2
	cmpl	$0, 136(%rsp)                   # 4-byte Folded Reload
	movq	1312(%rsp), %r11
	movq	8(%rsp), %r14                   # 8-byte Reload
	movq	184(%rsp), %rbx                 # 8-byte Reload
	jle	.LBB0_38
# %bb.27:                               # %for.cond59.preheader.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_13 Depth=2
	movl	%r12d, %ecx
	andl	$-32, %ecx
	leaq	224(%rsp), %rsi
	movq	168(%rsp), %rdi                 # 8-byte Reload
	leaq	320(%rsp), %r8
	xorl	%r9d, %r9d
	jmp	.LBB0_28
	.p2align	4, 0x90
.LBB0_37:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us
                                        #   in Loop: Header=BB0_28 Depth=3
	incq	%r9
	subq	$-128, %r8
	addq	%r14, %rdi
	subq	$-128, %rsi
	cmpq	24(%rsp), %r9                   # 8-byte Folded Reload
	jge	.LBB0_38
.LBB0_28:                               # %for.cond59.preheader.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_34 Depth 4
                                        #         Child Loop BB0_36 Depth 4
	cmpl	$32, %ebp
	jae	.LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_28 Depth=3
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_36:                               # %for.body62.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_28 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%rdi,%rax), %r10d
	vmovss	(%rsi,%rax,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	movslq	%r10d, %r10
	vmovss	%xmm0, (%r11,%r10,4)
	incq	%rax
	cmpq	%rdx, %rax
	jb	.LBB0_36
	jmp	.LBB0_37
	.p2align	4, 0x90
.LBB0_30:                               # %vector.scevcheck430
                                        #   in Loop: Header=BB0_28 Depth=3
	movl	%r9d, %eax
	imull	%r14d, %eax
	addl	216(%rsp), %eax                 # 4-byte Folded Reload
	leal	(%rax,%rbx), %r10d
	cmpl	%eax, %r10d
	jl	.LBB0_31
# %bb.32:                               # %vector.scevcheck430
                                        #   in Loop: Header=BB0_28 Depth=3
	movq	%rbx, %rax
	shrq	$32, %rax
	movl	$0, %eax
	jne	.LBB0_36
# %bb.33:                               # %vector.body449.preheader
                                        #   in Loop: Header=BB0_28 Depth=3
	xorl	%eax, %eax
	movq	104(%rsp), %rbx                 # 8-byte Reload
	.p2align	4, 0x90
.LBB0_34:                               # %vector.body449
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_28 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%rdi,%rax), %r10d
	vmovups	-96(%r8,%rax,4), %ymm0
	vmovups	-64(%r8,%rax,4), %ymm1
	vmovups	-32(%r8,%rax,4), %ymm2
	vmovups	(%r8,%rax,4), %ymm3
	movslq	%r10d, %r10
	vmovups	%ymm0, (%r11,%r10,4)
	vmovups	%ymm1, 32(%r11,%r10,4)
	vmovups	%ymm2, 64(%r11,%r10,4)
	vmovups	%ymm3, 96(%r11,%r10,4)
	addq	$32, %rax
	cmpq	%rax, %rbx
	jne	.LBB0_34
# %bb.35:                               # %middle.block441
                                        #   in Loop: Header=BB0_28 Depth=3
	movq	%rcx, %rax
	cmpq	%r12, %rcx
	movq	184(%rsp), %rbx                 # 8-byte Reload
	jne	.LBB0_36
	jmp	.LBB0_37
.LBB0_31:                               #   in Loop: Header=BB0_28 Depth=3
	xorl	%eax, %eax
	jmp	.LBB0_36
.LBB0_3:                                # %for.cond1.preheader.us.preheader
	leal	(,%rbx,8), %eax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%edx, %edx
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_41:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us302
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	112(%rsp), %rdx                 # 8-byte Reload
	addq	$8, %rdx
	incq	48(%rsp)                        # 8-byte Folded Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	addq	56(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rcx                  # 8-byte Reload
	cmpq	%rcx, %rdx
	jae	.LBB0_42
.LBB0_4:                                # %for.cond1.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #       Child Loop BB0_8 Depth 3
                                        #         Child Loop BB0_50 Depth 4
                                        #         Child Loop BB0_52 Depth 4
	movq	%rcx, %rax
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	subq	%rdx, %rax
	jle	.LBB0_41
# %bb.5:                                # %for.body4.us255.us.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	imulq	56(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	cmpl	$8, %eax
	movl	$8, %ecx
	cmovgel	%ecx, %eax
	movslq	%eax, %r15
	xorl	%ecx, %ecx
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movl	%ebx, %eax
	xorl	%edx, %edx
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_40:                               # %for.cond54.for.cond.cleanup56_crit_edge.us270.us
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	120(%rsp), %edx                 # 4-byte Reload
	addl	$32, %edx
	movq	32(%rsp), %rcx                  # 8-byte Reload
	incq	%rcx
	movl	72(%rsp), %eax                  # 4-byte Reload
	addl	$-32, %eax
	addq	$32, 24(%rsp)                   # 8-byte Folded Spill
	movq	96(%rsp), %rbx                  # 8-byte Reload
	cmpl	%ebx, %edx
	jge	.LBB0_41
.LBB0_6:                                # %for.body4.us255.us
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_8 Depth 3
                                        #         Child Loop BB0_50 Depth 4
                                        #         Child Loop BB0_52 Depth 4
	cmpl	$32, %eax
	movl	$32, %r12d
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	cmovll	%eax, %r12d
	cmpq	$1, %r12
	adcq	$0, %r12
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movl	%ecx, %eax
	shll	$5, %eax
	movq	%rbx, %r13
	subl	%eax, %ebx
	cmpl	$32, %ebx
	movl	$32, %eax
	cmovgel	%eax, %ebx
	cmpl	$1, %ebx
	movl	%ebx, %r14d
	adcl	$0, %r14d
	movl	%edx, %ebp
	movl	$1024, %edx                     # imm = 0x400
	leaq	224(%rsp), %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movl	%r13d, %eax
	movl	%ebp, 120(%rsp)                 # 4-byte Spill
	subl	%ebp, %eax
	jle	.LBB0_40
# %bb.7:                                # %for.cond59.preheader.us.us272.us.preheader
                                        #   in Loop: Header=BB0_6 Depth=2
	andl	$-32, %r12d
	leaq	-1(%r14), %rcx
	movq	32(%rsp), %rdx                  # 8-byte Reload
	shlq	$5, %rdx
	addq	64(%rsp), %rdx                  # 8-byte Folded Reload
	cmpl	$32, %eax
	movl	$32, %esi
	cmovgel	%esi, %eax
	movl	%r14d, %esi
	andl	$-32, %esi
	leaq	224(%rsp), %rdi
	movq	24(%rsp), %r8                   # 8-byte Reload
	leaq	320(%rsp), %r9
	xorl	%r10d, %r10d
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_53:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us
                                        #   in Loop: Header=BB0_8 Depth=3
	incq	%r10
	subq	$-128, %r9
	addq	8(%rsp), %r8                    # 8-byte Folded Reload
	subq	$-128, %rdi
	cmpq	%r15, %r10
	jge	.LBB0_40
.LBB0_8:                                # %for.cond59.preheader.us.us272.us
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_50 Depth 4
                                        #         Child Loop BB0_52 Depth 4
	cmpl	$32, %ebx
	jae	.LBB0_47
.LBB0_9:                                #   in Loop: Header=BB0_8 Depth=3
	xorl	%r11d, %r11d
	movq	1312(%rsp), %rbp
	.p2align	4, 0x90
.LBB0_52:                               # %for.body62.us.us278.us
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_8 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%r8,%r11), %r13d
	vmovss	(%rdi,%r11,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	movslq	%r13d, %r13
	vmovss	%xmm0, (%rbp,%r13,4)
	incq	%r11
	cmpq	%rax, %r11
	jb	.LBB0_52
	jmp	.LBB0_53
	.p2align	4, 0x90
.LBB0_47:                               # %vector.scevcheck
                                        #   in Loop: Header=BB0_8 Depth=3
	movl	%r10d, %r11d
	imull	8(%rsp), %r11d                  # 4-byte Folded Reload
	addl	%edx, %r11d
	leal	(%r11,%rcx), %r13d
	cmpl	%r11d, %r13d
	jl	.LBB0_9
# %bb.48:                               # %vector.scevcheck
                                        #   in Loop: Header=BB0_8 Depth=3
	movq	%rcx, %r11
	shrq	$32, %r11
	movl	$0, %r11d
	movq	1312(%rsp), %rbp
	jne	.LBB0_52
# %bb.49:                               # %vector.body.preheader
                                        #   in Loop: Header=BB0_8 Depth=3
	xorl	%r11d, %r11d
	.p2align	4, 0x90
.LBB0_50:                               # %vector.body
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_8 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%r8,%r11), %r13d
	vmovups	-96(%r9,%r11,4), %ymm0
	vmovups	-64(%r9,%r11,4), %ymm1
	vmovups	-32(%r9,%r11,4), %ymm2
	vmovups	(%r9,%r11,4), %ymm3
	movslq	%r13d, %r13
	vmovups	%ymm0, (%rbp,%r13,4)
	vmovups	%ymm1, 32(%rbp,%r13,4)
	vmovups	%ymm2, 64(%rbp,%r13,4)
	vmovups	%ymm3, 96(%rbp,%r13,4)
	addq	$32, %r11
	cmpq	%r11, %r12
	jne	.LBB0_50
# %bb.51:                               # %middle.block
                                        #   in Loop: Header=BB0_8 Depth=3
	movq	%rsi, %r11
	cmpq	%r14, %rsi
	jne	.LBB0_52
	jmp	.LBB0_53
.LBB0_42:                               # %for.cond86.preheader
	movl	132(%rsp), %edi                 # 4-byte Reload
	testl	%edi, %edi
	movq	1320(%rsp), %r14
	movq	192(%rsp), %r15                 # 8-byte Reload
	jle	.LBB0_60
# %bb.43:                               # %for.cond86.preheader
	testl	%ebx, %ebx
	jle	.LBB0_60
# %bb.44:                               # %for.cond91.preheader.us.preheader
	movq	8(%rsp), %rax                   # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax def $rax
	andl	$2147483616, %eax               # imm = 0x7FFFFFE0
	leaq	96(%r14), %rcx
	movq	1312(%rsp), %rdx
	addq	$96, %rdx
	movl	%ebx, %esi
	shrl	$5, %esi
	andl	$67108863, %esi                 # imm = 0x3FFFFFF
	shlq	$7, %rsi
	xorl	%r12d, %r12d
	xorl	%r8d, %r8d
	jmp	.LBB0_45
	.p2align	4, 0x90
.LBB0_59:                               # %for.cond91.for.cond.cleanup93_crit_edge.us
                                        #   in Loop: Header=BB0_45 Depth=1
	incq	%r8
	addl	%ebx, %r12d
	cmpq	80(%rsp), %r8                   # 8-byte Folded Reload
	je	.LBB0_60
.LBB0_45:                               # %for.cond91.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_55 Depth 2
                                        #     Child Loop BB0_58 Depth 2
	movl	%r12d, %r9d
	cmpl	$32, %ebx
	jae	.LBB0_54
# %bb.46:                               #   in Loop: Header=BB0_45 Depth=1
	xorl	%r10d, %r10d
	movq	8(%rsp), %rbp                   # 8-byte Reload
	jmp	.LBB0_57
	.p2align	4, 0x90
.LBB0_54:                               # %vector.body484.preheader
                                        #   in Loop: Header=BB0_45 Depth=1
	leaq	(%rcx,%r9,4), %r10
	leaq	(%rdx,%r9,4), %r11
	xorl	%ebx, %ebx
	.p2align	4, 0x90
.LBB0_55:                               # %vector.body484
                                        #   Parent Loop BB0_45 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovups	-96(%r11,%rbx), %ymm0
	vmovups	-64(%r11,%rbx), %ymm1
	vmovups	-32(%r11,%rbx), %ymm2
	vmovups	(%r11,%rbx), %ymm3
	vaddps	(%r15,%rbx), %ymm0, %ymm0
	vaddps	32(%r15,%rbx), %ymm1, %ymm1
	vaddps	64(%r15,%rbx), %ymm2, %ymm2
	vaddps	96(%r15,%rbx), %ymm3, %ymm3
	vmovups	%ymm0, -96(%r10,%rbx)
	vmovups	%ymm1, -64(%r10,%rbx)
	vmovups	%ymm2, -32(%r10,%rbx)
	vmovups	%ymm3, (%r10,%rbx)
	subq	$-128, %rbx
	cmpq	%rbx, %rsi
	jne	.LBB0_55
# %bb.56:                               # %middle.block476
                                        #   in Loop: Header=BB0_45 Depth=1
	movq	%rax, %r10
	movq	8(%rsp), %rbp                   # 8-byte Reload
	cmpq	%rbp, %rax
	movq	96(%rsp), %rbx                  # 8-byte Reload
	je	.LBB0_59
.LBB0_57:                               # %for.body94.us.preheader
                                        #   in Loop: Header=BB0_45 Depth=1
	leaq	(%r14,%r9,4), %r11
	movq	1312(%rsp), %r13
	leaq	(,%r9,4), %r9
	addq	%r13, %r9
	.p2align	4, 0x90
.LBB0_58:                               # %for.body94.us
                                        #   Parent Loop BB0_45 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovss	(%r9,%r10,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	vaddss	(%r15,%r10,4), %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%r10,4)
	incq	%r10
	cmpq	%r10, %rbp
	jne	.LBB0_58
	jmp	.LBB0_59
.LBB0_60:                               # %for.cond113.preheader
	imull	%edi, %ebx
	testl	%ebx, %ebx
	jle	.LBB0_68
# %bb.61:                               # %for.body117.preheader
	movq	1328(%rsp), %rax
	movl	%ebx, %ecx
	cmpl	$32, %ebx
	jae	.LBB0_63
# %bb.62:
	xorl	%edx, %edx
	jmp	.LBB0_66
.LBB0_63:                               # %vector.ph498
	movl	%ecx, %edx
	andl	$2147483616, %edx               # imm = 0x7FFFFFE0
	xorl	%esi, %esi
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_64:                               # %vector.body503
                                        # =>This Inner Loop Header: Depth=1
	vmovups	(%r14,%rsi,4), %ymm1
	vmovups	32(%r14,%rsi,4), %ymm2
	vmovups	64(%r14,%rsi,4), %ymm3
	vmovups	96(%r14,%rsi,4), %ymm4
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
	jne	.LBB0_64
# %bb.65:                               # %middle.block495
	cmpq	%rcx, %rdx
	je	.LBB0_68
.LBB0_66:                               # %for.body117.preheader511
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_67:                               # %for.body117
                                        # =>This Inner Loop Header: Depth=1
	vmovss	(%r14,%rdx,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rax,%rdx,4)
	incq	%rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_67
.LBB0_68:                               # %for.cond.cleanup116
	addq	$1256, %rsp                     # imm = 0x4E8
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
	.size	C2, .Lfunc_end0-C2
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
