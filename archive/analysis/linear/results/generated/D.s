	.text
	.file	"D.c"
	.globl	D                               # -- Begin function D
	.p2align	4, 0x90
	.type	D,@function
D:                                      # @D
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
	subq	$1240, %rsp                     # imm = 0x4D8
	.cfi_def_cfa_offset 1296
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r9, 120(%rsp)                  # 8-byte Spill
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	testl	%edi, %edi
	jle	.LBB0_37
# %bb.1:                                # %entry
	movl	%edx, %ebx
	testl	%edx, %edx
	jle	.LBB0_37
# %bb.2:                                # %for.cond1.preheader.lr.ph.split.us
	movq	1312(%rsp), %r9
	movl	%ebx, %r8d
	movl	%edi, %ecx
	testl	%esi, %esi
	movq	%rbx, 136(%rsp)                 # 8-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	jle	.LBB0_3
# %bb.9:                                # %for.cond1.preheader.us.us.preheader
	movl	%esi, %eax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	32(%rsp), %rax                  # 8-byte Reload
	addq	$96, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	%r8, %rax
	shlq	$7, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	leaq	(,%r8,4), %r15
	leaq	64(%r9), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	shlq	$5, %r8
	movq	120(%rsp), %rax                 # 8-byte Reload
	addq	$96, %rax
	movq	%rax, 200(%rsp)                 # 8-byte Spill
	xorl	%edx, %edx
	movq	%r8, 192(%rsp)                  # 8-byte Spill
	jmp	.LBB0_10
	.p2align	4, 0x90
.LBB0_34:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
                                        #   in Loop: Header=BB0_10 Depth=1
	movq	88(%rsp), %rdx                  # 8-byte Reload
	addq	$8, %rdx
	movq	192(%rsp), %r8                  # 8-byte Reload
	addq	%r8, 40(%rsp)                   # 8-byte Folded Spill
	movq	48(%rsp), %r9                   # 8-byte Reload
	addq	%r8, %r9
	movq	184(%rsp), %rcx                 # 8-byte Reload
	cmpq	%rcx, %rdx
	jae	.LBB0_37
.LBB0_10:                               # %for.cond1.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #       Child Loop BB0_14 Depth 3
                                        #         Child Loop BB0_15 Depth 4
                                        #           Child Loop BB0_16 Depth 5
                                        #             Child Loop BB0_19 Depth 6
                                        #             Child Loop BB0_21 Depth 6
                                        #       Child Loop BB0_27 Depth 3
                                        #         Child Loop BB0_29 Depth 4
                                        #         Child Loop BB0_31 Depth 4
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	subq	%rdx, %rax
	jle	.LBB0_34
# %bb.11:                               # %for.body4.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_10 Depth=1
	cmpl	$8, %eax
	movl	$8, %ecx
	cmovgel	%ecx, %eax
	cltq
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	movl	%ebx, %ecx
	xorl	%edx, %edx
	jmp	.LBB0_12
	.p2align	4, 0x90
.LBB0_33:                               # %for.cond.cleanup56.us.us.us.us
                                        #   in Loop: Header=BB0_12 Depth=2
	movl	8(%rsp), %edx                   # 4-byte Reload
	addl	$32, %edx
	movl	64(%rsp), %eax                  # 4-byte Reload
	incl	%eax
	movl	56(%rsp), %ecx                  # 4-byte Reload
	addl	$-32, %ecx
	movq	136(%rsp), %rbx                 # 8-byte Reload
	cmpl	%ebx, %edx
	jge	.LBB0_34
.LBB0_12:                               # %for.body4.us.us.us.us
                                        #   Parent Loop BB0_10 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_14 Depth 3
                                        #         Child Loop BB0_15 Depth 4
                                        #           Child Loop BB0_16 Depth 5
                                        #             Child Loop BB0_19 Depth 6
                                        #             Child Loop BB0_21 Depth 6
                                        #       Child Loop BB0_27 Depth 3
                                        #         Child Loop BB0_29 Depth 4
                                        #         Child Loop BB0_31 Depth 4
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	cmpl	$32, %ecx
	movl	$32, %ebp
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	cmovll	%ecx, %ebp
	cmpq	$1, %rbp
	adcq	$0, %rbp
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	shll	$5, %eax
	movl	%ebx, %r12d
	subl	%eax, %r12d
	cmpl	$32, %r12d
	movl	$32, %eax
	cmovgel	%eax, %r12d
	cmpl	$1, %r12d
	movl	%r12d, %r14d
	adcl	$0, %r14d
	movl	$1024, %edx                     # imm = 0x400
	leaq	208(%rsp), %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	vxorps	%xmm7, %xmm7, %xmm7
	vxorps	%xmm6, %xmm6, %xmm6
	movl	%ebx, %ecx
	subl	8(%rsp), %ecx                   # 4-byte Folded Reload
	cmpl	$32, %ecx
	movl	$32, %eax
	cmovll	%ecx, %eax
	testl	%ecx, %ecx
	jle	.LBB0_33
# %bb.13:                               # %for.cond18.preheader.us.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_12 Depth=2
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movslq	8(%rsp), %rcx                   # 4-byte Folded Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 128(%rsp)                 # 8-byte Spill
	movq	120(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movq	200(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 144(%rsp)                 # 8-byte Spill
	andl	$-32, %ebp
	shlq	$2, %rbp
	movq	32(%rsp), %rdx                  # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	112(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movl	%eax, %edi
	movl	%r14d, %r11d
	andl	$-32, %r11d
	xorl	%r8d, %r8d
	movq	96(%rsp), %rsi                  # 8-byte Reload
	jmp	.LBB0_14
	.p2align	4, 0x90
.LBB0_24:                               # %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_14 Depth=3
	movq	152(%rsp), %rax                 # 8-byte Reload
	addq	%rax, 16(%rsp)                  # 8-byte Folded Spill
	addq	%rax, (%rsp)                    # 8-byte Folded Spill
	movq	160(%rsp), %rax                 # 8-byte Reload
	movq	%rax, %r8
	cmpq	%rsi, %rax
	jae	.LBB0_25
.LBB0_14:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_15 Depth 4
                                        #           Child Loop BB0_16 Depth 5
                                        #             Child Loop BB0_19 Depth 6
                                        #             Child Loop BB0_21 Depth 6
	leaq	32(%r8), %rcx
	cmpq	%rcx, %rsi
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	cmovbq	%rsi, %rcx
	leaq	208(%rsp), %rax
	leaq	304(%rsp), %rbx
	xorl	%r13d, %r13d
	movq	%r8, 176(%rsp)                  # 8-byte Spill
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_23:                               # %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_15 Depth=4
	incq	%r13
	subq	$-128, %rbx
	subq	$-128, %rax
	cmpq	104(%rsp), %r13                 # 8-byte Folded Reload
	movq	96(%rsp), %rsi                  # 8-byte Reload
	movq	176(%rsp), %r8                  # 8-byte Reload
	jge	.LBB0_24
.LBB0_15:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        #       Parent Loop BB0_14 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_16 Depth 5
                                        #             Child Loop BB0_19 Depth 6
                                        #             Child Loop BB0_21 Depth 6
	movq	88(%rsp), %rdx                  # 8-byte Reload
	addq	%r13, %rdx
	imulq	%rsi, %rdx
	movq	168(%rsp), %rsi                 # 8-byte Reload
	leaq	(%rsi,%rdx,4), %rsi
	movq	(%rsp), %r9                     # 8-byte Reload
	movq	16(%rsp), %r10                  # 8-byte Reload
	jmp	.LBB0_16
	.p2align	4, 0x90
.LBB0_22:                               # %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_16 Depth=5
	incq	%r8
	addq	%r15, %r10
	addq	%r15, %r9
	cmpq	%rcx, %r8
	jae	.LBB0_23
.LBB0_16:                               # %for.cond27.preheader.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        #       Parent Loop BB0_14 Depth=3
                                        #         Parent Loop BB0_15 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB0_19 Depth 6
                                        #             Child Loop BB0_21 Depth 6
	vmovss	(%rsi,%r8,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	cmpl	$32, %r12d
	jae	.LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=5
	xorl	%edx, %edx
	jmp	.LBB0_21
	.p2align	4, 0x90
.LBB0_18:                               # %vector.ph389
                                        #   in Loop: Header=BB0_16 Depth=5
	vbroadcastss	%xmm0, %ymm1
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_19:                               # %vector.body394
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        #       Parent Loop BB0_14 Depth=3
                                        #         Parent Loop BB0_15 Depth=4
                                        #           Parent Loop BB0_16 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulps	-96(%r10,%rdx), %ymm1, %ymm2
	vmulps	-64(%r10,%rdx), %ymm1, %ymm3
	vmulps	-32(%r10,%rdx), %ymm1, %ymm4
	vmulps	(%r10,%rdx), %ymm1, %ymm5
	vaddps	-96(%rbx,%rdx), %ymm2, %ymm2
	vaddps	-64(%rbx,%rdx), %ymm3, %ymm3
	vaddps	-32(%rbx,%rdx), %ymm4, %ymm4
	vaddps	(%rbx,%rdx), %ymm5, %ymm5
	vmovups	%ymm2, -96(%rbx,%rdx)
	vmovups	%ymm3, -64(%rbx,%rdx)
	vmovups	%ymm4, -32(%rbx,%rdx)
	vmovups	%ymm5, (%rbx,%rdx)
	subq	$-128, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_19
# %bb.20:                               # %middle.block386
                                        #   in Loop: Header=BB0_16 Depth=5
	movq	%r11, %rdx
	cmpq	%r14, %r11
	je	.LBB0_22
	.p2align	4, 0x90
.LBB0_21:                               # %for.body30.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        #       Parent Loop BB0_14 Depth=3
                                        #         Parent Loop BB0_15 Depth=4
                                        #           Parent Loop BB0_16 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulss	(%r9,%rdx,4), %xmm0, %xmm1
	vaddss	(%rax,%rdx,4), %xmm1, %xmm1
	vmovss	%xmm1, (%rax,%rdx,4)
	incq	%rdx
	cmpq	%rdi, %rdx
	jb	.LBB0_21
	jmp	.LBB0_22
	.p2align	4, 0x90
.LBB0_25:                               # %for.cond59.preheader.lr.ph.us.us.us.us
                                        #   in Loop: Header=BB0_12 Depth=2
	cmpl	$0, 28(%rsp)                    # 4-byte Folded Reload
	movq	128(%rsp), %r10                 # 8-byte Reload
	movq	80(%rsp), %r11                  # 8-byte Reload
	movq	72(%rsp), %rbx                  # 8-byte Reload
	jle	.LBB0_33
# %bb.26:                               # %for.cond59.preheader.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_12 Depth=2
	movl	%r14d, %eax
	andl	$-32, %eax
	leaq	208(%rsp), %rcx
	leaq	304(%rsp), %r8
	xorl	%r9d, %r9d
	jmp	.LBB0_27
	.p2align	4, 0x90
.LBB0_32:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us
                                        #   in Loop: Header=BB0_27 Depth=3
	incq	%r9
	subq	$-128, %r8
	addq	%r15, %rbx
	subq	$-128, %rcx
	addq	%r15, %r10
	cmpq	104(%rsp), %r9                  # 8-byte Folded Reload
	jge	.LBB0_33
.LBB0_27:                               # %for.cond59.preheader.us.us.us.us.us
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_29 Depth 4
                                        #         Child Loop BB0_31 Depth 4
	xorl	%edx, %edx
	cmpl	$32, %r12d
	jb	.LBB0_31
# %bb.28:                               # %vector.body373.preheader
                                        #   in Loop: Header=BB0_27 Depth=3
	movq	%rbx, %r13
	movq	144(%rsp), %rsi                 # 8-byte Reload
	.p2align	4, 0x90
.LBB0_29:                               # %vector.body373
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        #       Parent Loop BB0_27 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	vmovups	-96(%r8,%rdx), %ymm0
	vmovups	-64(%r8,%rdx), %ymm1
	vmovups	-32(%r8,%rdx), %ymm2
	vmovups	(%r8,%rdx), %ymm3
	vaddps	-96(%rsi,%rdx), %ymm0, %ymm0
	vaddps	-64(%rsi,%rdx), %ymm1, %ymm1
	vaddps	-32(%rsi,%rdx), %ymm2, %ymm2
	vaddps	(%rsi,%rdx), %ymm3, %ymm3
	vmaxps	%ymm7, %ymm0, %ymm0
	vmaxps	%ymm7, %ymm1, %ymm1
	vmaxps	%ymm7, %ymm2, %ymm2
	vmaxps	%ymm7, %ymm3, %ymm3
	vmovups	%ymm0, -64(%r13,%rdx)
	vmovups	%ymm1, -32(%r13,%rdx)
	vmovups	%ymm2, (%r13,%rdx)
	vmovups	%ymm3, 32(%r13,%rdx)
	subq	$-128, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_29
# %bb.30:                               # %middle.block365
                                        #   in Loop: Header=BB0_27 Depth=3
	movq	%rax, %rdx
	cmpq	%r14, %rax
	je	.LBB0_32
	.p2align	4, 0x90
.LBB0_31:                               # %for.body62.us.us.us.us.us
                                        #   Parent Loop BB0_10 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        #       Parent Loop BB0_27 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	vmovss	(%rcx,%rdx,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	vaddss	(%r11,%rdx,4), %xmm0, %xmm0
	vmaxss	%xmm6, %xmm0, %xmm0
	vmovss	%xmm0, (%r10,%rdx,4)
	incq	%rdx
	cmpq	%rdi, %rdx
	jb	.LBB0_31
	jmp	.LBB0_32
.LBB0_3:                                # %for.cond1.preheader.us.preheader
	leal	(,%rbx,8), %eax
	leal	(%rbx,%rbx), %edx
	leal	(%rbx,%rbx,2), %esi
	movl	%esi, 80(%rsp)                  # 4-byte Spill
	leal	(,%rbx,4), %esi
	movl	%esi, 72(%rsp)                  # 4-byte Spill
	leal	(%rbx,%rbx,4), %esi
	movl	%esi, 28(%rsp)                  # 4-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	leal	(%rdx,%rdx,2), %edx
	movl	%edx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	subl	%ebx, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movl	%ebx, %eax
	movl	%ebx, 32(%rsp)                  # 4-byte Spill
	xorl	%edx, %edx
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_36:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us250
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	128(%rsp), %rdx                 # 8-byte Reload
	addq	$8, %rdx
	movl	112(%rsp), %eax                 # 4-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	addl	%eax, %ecx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	addl	%eax, 32(%rsp)                  # 4-byte Folded Spill
	movq	64(%rsp), %rcx                  # 8-byte Reload
	addl	%eax, %ecx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	addl	%eax, 80(%rsp)                  # 4-byte Folded Spill
	addl	%eax, 72(%rsp)                  # 4-byte Folded Spill
	addl	%eax, 28(%rsp)                  # 4-byte Folded Spill
	addl	%eax, 48(%rsp)                  # 4-byte Folded Spill
	addl	%eax, 40(%rsp)                  # 4-byte Folded Spill
	movq	184(%rsp), %rcx                 # 8-byte Reload
	cmpq	%rcx, %rdx
	jae	.LBB0_37
.LBB0_4:                                # %for.cond1.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #       Child Loop BB0_39 Depth 3
                                        #       Child Loop BB0_41 Depth 3
                                        #       Child Loop BB0_46 Depth 3
                                        #       Child Loop BB0_48 Depth 3
                                        #       Child Loop BB0_53 Depth 3
                                        #       Child Loop BB0_55 Depth 3
                                        #       Child Loop BB0_60 Depth 3
                                        #       Child Loop BB0_62 Depth 3
                                        #       Child Loop BB0_67 Depth 3
                                        #       Child Loop BB0_69 Depth 3
                                        #       Child Loop BB0_74 Depth 3
                                        #       Child Loop BB0_76 Depth 3
                                        #       Child Loop BB0_81 Depth 3
                                        #       Child Loop BB0_83 Depth 3
                                        #       Child Loop BB0_88 Depth 3
                                        #       Child Loop BB0_90 Depth 3
	movq	%rdx, 128(%rsp)                 # 8-byte Spill
	subq	%rdx, %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jle	.LBB0_36
# %bb.5:                                # %for.body4.us198.us.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	movq	1312(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rsi
	movl	48(%rsp), %eax                  # 4-byte Reload
	leaq	(%rcx,%rax,4), %rdi
	movl	28(%rsp), %eax                  # 4-byte Reload
	leaq	(%rcx,%rax,4), %r9
	movl	72(%rsp), %eax                  # 4-byte Reload
	leaq	(%rcx,%rax,4), %r10
	movl	80(%rsp), %eax                  # 4-byte Reload
	leaq	(%rcx,%rax,4), %r11
	movl	64(%rsp), %eax                  # 4-byte Reload
	leaq	(%rcx,%rax,4), %r14
	movl	32(%rsp), %eax                  # 4-byte Reload
	leaq	(%rcx,%rax,4), %r15
	movl	56(%rsp), %eax                  # 4-byte Reload
	leaq	(%rcx,%rax,4), %r12
	xorl	%ecx, %ecx
	movq	136(%rsp), %rax                 # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax
	movq	120(%rsp), %rbx                 # 8-byte Reload
	xorl	%r13d, %r13d
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_35:                               # %for.cond54.for.cond.cleanup56_crit_edge.us213.us
                                        #   in Loop: Header=BB0_6 Depth=2
	addq	$32, %r13
	movq	168(%rsp), %rcx                 # 8-byte Reload
	incl	%ecx
	subq	$-128, %r12
	subq	$-128, %rbx
	movl	160(%rsp), %eax                 # 4-byte Reload
	addl	$-32, %eax
	subq	$-128, %r15
	subq	$-128, %r14
	subq	$-128, %r11
	subq	$-128, %r10
	subq	$-128, %r9
	subq	$-128, %rdi
	subq	$-128, %rsi
	cmpq	%r8, %r13
	jae	.LBB0_36
.LBB0_6:                                # %for.body4.us198.us
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_39 Depth 3
                                        #       Child Loop BB0_41 Depth 3
                                        #       Child Loop BB0_46 Depth 3
                                        #       Child Loop BB0_48 Depth 3
                                        #       Child Loop BB0_53 Depth 3
                                        #       Child Loop BB0_55 Depth 3
                                        #       Child Loop BB0_60 Depth 3
                                        #       Child Loop BB0_62 Depth 3
                                        #       Child Loop BB0_67 Depth 3
                                        #       Child Loop BB0_69 Depth 3
                                        #       Child Loop BB0_74 Depth 3
                                        #       Child Loop BB0_76 Depth 3
                                        #       Child Loop BB0_81 Depth 3
                                        #       Child Loop BB0_83 Depth 3
                                        #       Child Loop BB0_88 Depth 3
                                        #       Child Loop BB0_90 Depth 3
	movq	%r13, 152(%rsp)                 # 8-byte Spill
	movq	%r12, 88(%rsp)                  # 8-byte Spill
	movq	%r15, 96(%rsp)                  # 8-byte Spill
	movq	%r14, 104(%rsp)                 # 8-byte Spill
	movq	%rdi, 176(%rsp)                 # 8-byte Spill
	cmpl	$32, %eax
	movl	$32, %edi
	movl	%eax, 160(%rsp)                 # 4-byte Spill
	cmovll	%eax, %edi
	cmpl	$2, %edi
	movl	$1, %edx
	cmovll	%edx, %edi
	movq	%rdi, 144(%rsp)                 # 8-byte Spill
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	movl	%ecx, %eax
	shll	$5, %eax
	movq	136(%rsp), %rcx                 # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx
	subl	%eax, %ecx
	cmpl	$32, %ecx
	movl	$32, %eax
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	cmovll	%ecx, %eax
	cmpl	$2, %eax
	cmovll	%edx, %eax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movl	$1024, %edx                     # imm = 0x400
	leaq	208(%rsp), %rdi
	movq	%rsi, %r14
	xorl	%esi, %esi
	movq	%r8, %r12
	movq	%r9, %r13
	movq	%r10, %rbp
	movq	%r11, %r15
	vzeroupper
	callq	memset@PLT
	movq	%r15, %r11
	movq	96(%rsp), %r15                  # 8-byte Reload
	movq	%rbp, %r10
	movq	%r13, %r9
	movq	152(%rsp), %r13                 # 8-byte Reload
	movq	176(%rsp), %rdi                 # 8-byte Reload
	movq	%r14, %rsi
	movq	104(%rsp), %r14                 # 8-byte Reload
	vxorps	%xmm2, %xmm2, %xmm2
	vxorps	%xmm1, %xmm1, %xmm1
	movq	%r12, %r8
	movq	88(%rsp), %r12                  # 8-byte Reload
	movq	%r8, %rax
	subq	%r13, %rax
	jle	.LBB0_35
# %bb.7:                                # %for.cond59.preheader.us.us215.us.preheader
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	144(%rsp), %rbp                 # 8-byte Reload
	andl	$56, %ebp
	cmpl	$32, %eax
	movl	$32, %ecx
	cmovgel	%ecx, %eax
	cltq
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_38
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_41
	.p2align	4, 0x90
.LBB0_38:                               # %vector.ph
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_39:                               # %vector.body
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	208(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%r12,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_39
# %bb.40:                               # %middle.block
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_42
	.p2align	4, 0x90
.LBB0_41:                               # %for.body62.us.us220.us
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	208(%rsp,%rcx,4), %xmm0         # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r12,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_41
.LBB0_42:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$2, 8(%rsp)                     # 4-byte Folded Reload
	jl	.LBB0_35
# %bb.43:                               # %for.cond59.preheader.us.us215.us.1
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_48
.LBB0_45:                               # %vector.ph.1
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_46:                               # %vector.body.1
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	336(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%r15,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_46
# %bb.47:                               # %middle.block.1
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_49
	.p2align	4, 0x90
.LBB0_48:                               # %for.body62.us.us220.us.1
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	336(%rsp,%rcx,4), %xmm0         # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r15,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_48
.LBB0_49:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.1
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$2, 8(%rsp)                     # 4-byte Folded Reload
	je	.LBB0_35
# %bb.50:                               # %for.cond59.preheader.us.us215.us.2
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_55
.LBB0_52:                               # %vector.ph.2
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_53:                               # %vector.body.2
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	464(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%r14,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_53
# %bb.54:                               # %middle.block.2
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_56
	.p2align	4, 0x90
.LBB0_55:                               # %for.body62.us.us220.us.2
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	464(%rsp,%rcx,4), %xmm0         # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r14,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_55
.LBB0_56:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.2
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$4, 8(%rsp)                     # 4-byte Folded Reload
	jl	.LBB0_35
# %bb.57:                               # %for.cond59.preheader.us.us215.us.3
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_62
.LBB0_59:                               # %vector.ph.3
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_60:                               # %vector.body.3
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	592(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%r11,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_60
# %bb.61:                               # %middle.block.3
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_63
	.p2align	4, 0x90
.LBB0_62:                               # %for.body62.us.us220.us.3
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	592(%rsp,%rcx,4), %xmm0         # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_62
.LBB0_63:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.3
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$4, 8(%rsp)                     # 4-byte Folded Reload
	je	.LBB0_35
# %bb.64:                               # %for.cond59.preheader.us.us215.us.4
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_69
.LBB0_66:                               # %vector.ph.4
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_67:                               # %vector.body.4
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	720(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%r10,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_67
# %bb.68:                               # %middle.block.4
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_70
	.p2align	4, 0x90
.LBB0_69:                               # %for.body62.us.us220.us.4
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	720(%rsp,%rcx,4), %xmm0         # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r10,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_69
.LBB0_70:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.4
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$6, 8(%rsp)                     # 4-byte Folded Reload
	jl	.LBB0_35
# %bb.71:                               # %for.cond59.preheader.us.us215.us.5
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_76
.LBB0_73:                               # %vector.ph.5
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_74:                               # %vector.body.5
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	848(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%r9,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_74
# %bb.75:                               # %middle.block.5
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_77
	.p2align	4, 0x90
.LBB0_76:                               # %for.body62.us.us220.us.5
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	848(%rsp,%rcx,4), %xmm0         # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r9,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_76
.LBB0_77:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.5
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$6, 8(%rsp)                     # 4-byte Folded Reload
	je	.LBB0_35
# %bb.78:                               # %for.cond59.preheader.us.us215.us.6
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_83
.LBB0_80:                               # %vector.ph.6
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_81:                               # %vector.body.6
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	976(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%rdi,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_81
# %bb.82:                               # %middle.block.6
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_84
	.p2align	4, 0x90
.LBB0_83:                               # %for.body62.us.us220.us.6
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	976(%rsp,%rcx,4), %xmm0         # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rdi,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_83
.LBB0_84:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.6
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 8(%rsp)                     # 4-byte Folded Reload
	jl	.LBB0_35
# %bb.85:                               # %for.cond59.preheader.us.us215.us.7
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpl	$8, 16(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_6 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_90
.LBB0_87:                               # %vector.ph.7
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	andl	$56, %ecx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_88:                               # %vector.body.7
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovups	1104(%rsp,%rdx,4), %ymm0
	vaddps	(%rbx,%rdx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%rsi,%rdx,4)
	addq	$8, %rdx
	cmpq	%rdx, %rbp
	jne	.LBB0_88
# %bb.89:                               # %middle.block.7
                                        #   in Loop: Header=BB0_6 Depth=2
	cmpq	(%rsp), %rcx                    # 8-byte Folded Reload
	je	.LBB0_35
	.p2align	4, 0x90
.LBB0_90:                               # %for.body62.us.us220.us.7
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	vmovss	1104(%rsp,%rcx,4), %xmm0        # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbx,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rsi,%rcx,4)
	incq	%rcx
	cmpq	%rax, %rcx
	jl	.LBB0_90
	jmp	.LBB0_35
.LBB0_37:                               # %for.cond.cleanup
	addq	$1240, %rsp                     # imm = 0x4D8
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
	.size	D, .Lfunc_end0-D
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
