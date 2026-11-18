	.text
	.file	"D2.c"
	.globl	D2                              # -- Begin function D2
	.p2align	4, 0x90
	.type	D2,@function
D2:                                     # @D2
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
	subq	$1288, %rsp                     # imm = 0x508
	.cfi_def_cfa_offset 1344
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r9, 144(%rsp)                  # 8-byte Spill
	movq	%r8, 192(%rsp)                  # 8-byte Spill
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
                                        # kill: def $edx killed $edx def $rdx
	testl	%edi, %edi
	jle	.LBB0_39
# %bb.1:                                # %entry
	testl	%edx, %edx
	jle	.LBB0_39
# %bb.2:                                # %for.cond1.preheader.lr.ph.split.us
	movl	%edi, %eax
	movq	1360(%rsp), %rcx
	testl	%esi, %esi
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	jle	.LBB0_3
# %bb.10:                               # %for.cond1.preheader.us.us.preheader
	movl	%edx, %edi
	movl	%esi, %esi
	movq	%rsi, 120(%rsp)                 # 8-byte Spill
	leal	(,%rdx,8), %esi
	movl	%esi, 184(%rsp)                 # 4-byte Spill
	movl	%eax, %esi
	movq	%rsi, 216(%rsp)                 # 8-byte Spill
	decl	%eax
	shrl	$3, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movq	192(%rsp), %rax                 # 8-byte Reload
	addq	$96, %rax
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	movq	%rdi, %rax
	shlq	$7, %rax
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	leaq	(,%rdi,4), %r13
	movq	%rcx, 208(%rsp)                 # 8-byte Spill
	leaq	64(%rcx), %rax
	movq	%rax, 200(%rsp)                 # 8-byte Spill
	shlq	$5, %rdi
	movq	%rdi, 224(%rsp)                 # 8-byte Spill
	movq	144(%rsp), %rax                 # 8-byte Reload
	addq	$96, %rax
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	xorl	%esi, %esi
	xorl	%eax, %eax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_36:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
                                        #   in Loop: Header=BB0_11 Depth=1
	movq	80(%rsp), %rsi                  # 8-byte Reload
	addq	$8, %rsi
	movq	136(%rsp), %rdi                 # 8-byte Reload
	leal	1(%rdi), %eax
	movq	224(%rsp), %rcx                 # 8-byte Reload
	addq	%rcx, 200(%rsp)                 # 8-byte Folded Spill
	addq	%rcx, 208(%rsp)                 # 8-byte Folded Spill
	cmpl	36(%rsp), %edi                  # 4-byte Folded Reload
                                        # kill: def $eax killed $eax def $rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	je	.LBB0_39
.LBB0_11:                               # %for.cond1.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_13 Depth 2
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_16 Depth 4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
                                        #       Child Loop BB0_28 Depth 3
                                        #         Child Loop BB0_31 Depth 4
                                        #         Child Loop BB0_33 Depth 4
	movq	216(%rsp), %rax                 # 8-byte Reload
	movq	%rsi, %rcx
	movq	%rsi, 80(%rsp)                  # 8-byte Spill
	subq	%rsi, %rax
	jle	.LBB0_36
# %bb.12:                               # %for.body4.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	184(%rsp), %ecx                 # 4-byte Reload
                                        # kill: def $ecx killed $ecx def $rcx
	imull	136(%rsp), %ecx                 # 4-byte Folded Reload
	movq	%rcx, 248(%rsp)                 # 8-byte Spill
	cmpl	$8, %eax
	movl	$8, %ecx
	cmovgel	%ecx, %eax
	cltq
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	movl	%edx, %ecx
	xorl	%r14d, %r14d
	jmp	.LBB0_13
	.p2align	4, 0x90
.LBB0_35:                               # %for.cond.cleanup56.us.us.us.us
                                        #   in Loop: Header=BB0_13 Depth=2
	movq	96(%rsp), %r14                  # 8-byte Reload
	addl	$32, %r14d
	movl	12(%rsp), %eax                  # 4-byte Reload
	incl	%eax
	movl	152(%rsp), %ecx                 # 4-byte Reload
	addl	$-32, %ecx
	cmpl	%edx, %r14d
	jge	.LBB0_36
.LBB0_13:                               # %for.body4.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_16 Depth 4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
                                        #       Child Loop BB0_28 Depth 3
                                        #         Child Loop BB0_31 Depth 4
                                        #         Child Loop BB0_33 Depth 4
	cmpl	$32, %ecx
	movl	$32, %ebx
	movl	%ecx, 152(%rsp)                 # 4-byte Spill
	cmovll	%ecx, %ebx
	cmpq	$1, %rbx
	adcq	$0, %rbx
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	shll	$5, %eax
	movl	%edx, %r12d
	subl	%eax, %r12d
	cmpl	$32, %r12d
	movl	$32, %eax
	cmovgel	%eax, %r12d
	cmpl	$2, %r12d
	movl	$1, %ebp
	cmovael	%r12d, %ebp
	movl	$1, %eax
	cmovgel	%r12d, %eax
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movl	$1024, %edx                     # imm = 0x400
	leaq	256(%rsp), %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	%edx, %ecx
	movq	%r14, 96(%rsp)                  # 8-byte Spill
	subl	%r14d, %ecx
	cmpl	$32, %ecx
	movl	$32, %eax
	cmovll	%ecx, %eax
	testl	%ecx, %ecx
	jle	.LBB0_35
# %bb.14:                               # %for.cond18.preheader.us.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_13 Depth=2
	movl	%ecx, 188(%rsp)                 # 4-byte Spill
	movq	96(%rsp), %rsi                  # 8-byte Reload
	movslq	%esi, %rcx
	movq	208(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movq	144(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	200(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	232(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	andl	$-32, %ebx
	shlq	$2, %rbx
	movq	192(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	240(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	248(%rsp), %rcx                 # 8-byte Reload
	addl	%esi, %ecx
	movl	%ecx, 160(%rsp)                 # 4-byte Spill
	shlq	$2, 104(%rsp)                   # 8-byte Folded Spill
	movl	%eax, %r14d
	movl	%ebp, %esi
	andl	$-32, %esi
	xorl	%edi, %edi
	movq	120(%rsp), %rcx                 # 8-byte Reload
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_25:                               # %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_15 Depth=3
	movq	168(%rsp), %rax                 # 8-byte Reload
	addq	%rax, 48(%rsp)                  # 8-byte Folded Spill
	addq	%rax, 16(%rsp)                  # 8-byte Folded Spill
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, %rdi
	cmpq	%rcx, %rax
	jae	.LBB0_26
.LBB0_15:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_16 Depth 4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
	leaq	32(%rdi), %r9
	cmpq	%r9, %rcx
	movq	%r9, 112(%rsp)                  # 8-byte Spill
	cmovbq	%rcx, %r9
	leaq	256(%rsp), %r10
	leaq	352(%rsp), %r11
	xorl	%r15d, %r15d
	movq	%rdi, 88(%rsp)                  # 8-byte Spill
	jmp	.LBB0_16
	.p2align	4, 0x90
.LBB0_24:                               # %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_16 Depth=4
	incq	%r15
	subq	$-128, %r11
	subq	$-128, %r10
	cmpq	128(%rsp), %r15                 # 8-byte Folded Reload
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	88(%rsp), %rdi                  # 8-byte Reload
	jge	.LBB0_25
.LBB0_16:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_17 Depth 5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
	movq	80(%rsp), %rax                  # 8-byte Reload
	addq	%r15, %rax
	imulq	%rcx, %rax
	movq	176(%rsp), %rcx                 # 8-byte Reload
	leaq	(%rcx,%rax,4), %rax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	jmp	.LBB0_17
	.p2align	4, 0x90
.LBB0_23:                               # %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=5
	incq	%rdi
	addq	%r13, %rdx
	addq	%r13, %rcx
	cmpq	%r9, %rdi
	jae	.LBB0_24
.LBB0_17:                               # %for.cond27.preheader.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        #         Parent Loop BB0_16 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB0_20 Depth 6
                                        #             Child Loop BB0_22 Depth 6
	vmovss	(%rax,%rdi,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	cmpl	$32, %r12d
	jae	.LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=5
	xorl	%r8d, %r8d
	jmp	.LBB0_22
	.p2align	4, 0x90
.LBB0_19:                               # %vector.ph408
                                        #   in Loop: Header=BB0_17 Depth=5
	vbroadcastss	%xmm0, %ymm1
	xorl	%r8d, %r8d
	.p2align	4, 0x90
.LBB0_20:                               # %vector.body413
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        #         Parent Loop BB0_16 Depth=4
                                        #           Parent Loop BB0_17 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulps	-96(%rdx,%r8), %ymm1, %ymm2
	vmulps	-64(%rdx,%r8), %ymm1, %ymm3
	vmulps	-32(%rdx,%r8), %ymm1, %ymm4
	vmulps	(%rdx,%r8), %ymm1, %ymm5
	vaddps	-96(%r11,%r8), %ymm2, %ymm2
	vaddps	-64(%r11,%r8), %ymm3, %ymm3
	vaddps	-32(%r11,%r8), %ymm4, %ymm4
	vaddps	(%r11,%r8), %ymm5, %ymm5
	vmovups	%ymm2, -96(%r11,%r8)
	vmovups	%ymm3, -64(%r11,%r8)
	vmovups	%ymm4, -32(%r11,%r8)
	vmovups	%ymm5, (%r11,%r8)
	subq	$-128, %r8
	cmpq	%r8, %rbx
	jne	.LBB0_20
# %bb.21:                               # %middle.block405
                                        #   in Loop: Header=BB0_17 Depth=5
	movq	%rsi, %r8
	cmpq	%rbp, %rsi
	je	.LBB0_23
	.p2align	4, 0x90
.LBB0_22:                               # %for.body30.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        #         Parent Loop BB0_16 Depth=4
                                        #           Parent Loop BB0_17 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulss	(%rcx,%r8,4), %xmm0, %xmm1
	vaddss	(%r10,%r8,4), %xmm1, %xmm1
	vmovss	%xmm1, (%r10,%r8,4)
	incq	%r8
	cmpq	%r14, %r8
	jb	.LBB0_22
	jmp	.LBB0_23
	.p2align	4, 0x90
.LBB0_26:                               # %for.cond59.preheader.lr.ph.us.us.us.us
                                        #   in Loop: Header=BB0_13 Depth=2
	cmpl	$0, 188(%rsp)                   # 4-byte Folded Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	jle	.LBB0_35
# %bb.27:                               # %for.cond59.preheader.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_13 Depth=2
	movl	%ebp, %eax
	andl	$-32, %eax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	leaq	256(%rsp), %r8
	leaq	352(%rsp), %r15
	xorl	%esi, %esi
	jmp	.LBB0_28
	.p2align	4, 0x90
.LBB0_34:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us
                                        #   in Loop: Header=BB0_28 Depth=3
	movq	48(%rsp), %rsi                  # 8-byte Reload
	incq	%rsi
	subq	$-128, %r15
	addq	%r13, %rdi
	movq	%rdi, 64(%rsp)                  # 8-byte Spill
	subq	$-128, %r8
	addq	%r13, %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	cmpq	128(%rsp), %rsi                 # 8-byte Folded Reload
	jge	.LBB0_35
.LBB0_28:                               # %for.cond59.preheader.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_31 Depth 4
                                        #         Child Loop BB0_33 Depth 4
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	movl	%esi, %eax
	imull	%edx, %eax
	addl	160(%rsp), %eax                 # 4-byte Folded Reload
	cltq
	movq	1344(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rdi
	movq	%rsi, 48(%rsp)                  # 8-byte Spill
	movq	%rsi, %rax
	shlq	$7, %rax
	leaq	(%rsp,%rax), %rsi
	addq	$256, %rsi                      # imm = 0x100
	movq	104(%rsp), %rdx                 # 8-byte Reload
	vzeroupper
	callq	memcpy@PLT
	xorl	%eax, %eax
	cmpl	$32, %r12d
	jae	.LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_28 Depth=3
	movq	24(%rsp), %rdx                  # 8-byte Reload
	vxorps	%xmm1, %xmm1, %xmm1
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rsi                  # 8-byte Reload
	movq	64(%rsp), %rdi                  # 8-byte Reload
	movq	16(%rsp), %r8                   # 8-byte Reload
	jmp	.LBB0_33
	.p2align	4, 0x90
.LBB0_30:                               # %vector.body392.preheader
                                        #   in Loop: Header=BB0_28 Depth=3
	vxorps	%xmm4, %xmm4, %xmm4
	movq	40(%rsp), %rsi                  # 8-byte Reload
	movq	64(%rsp), %rdi                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	.p2align	4, 0x90
.LBB0_31:                               # %vector.body392
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_28 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	vmovups	-96(%r15,%rax), %ymm0
	vmovups	-64(%r15,%rax), %ymm1
	vmovups	-32(%r15,%rax), %ymm2
	vmovups	(%r15,%rax), %ymm3
	vaddps	-96(%rcx,%rax), %ymm0, %ymm0
	vaddps	-64(%rcx,%rax), %ymm1, %ymm1
	vaddps	-32(%rcx,%rax), %ymm2, %ymm2
	vaddps	(%rcx,%rax), %ymm3, %ymm3
	vmaxps	%ymm4, %ymm0, %ymm0
	vmaxps	%ymm4, %ymm1, %ymm1
	vmaxps	%ymm4, %ymm2, %ymm2
	vmaxps	%ymm4, %ymm3, %ymm3
	vmovups	%ymm0, -64(%rdi,%rax)
	vmovups	%ymm1, -32(%rdi,%rax)
	vmovups	%ymm2, (%rdi,%rax)
	vmovups	%ymm3, 32(%rdi,%rax)
	subq	$-128, %rax
	cmpq	%rax, %rbx
	jne	.LBB0_31
# %bb.32:                               # %middle.block384
                                        #   in Loop: Header=BB0_28 Depth=3
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, %rax
	cmpq	%rbp, %rcx
	movq	24(%rsp), %rdx                  # 8-byte Reload
	vxorps	%xmm1, %xmm1, %xmm1
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	16(%rsp), %r8                   # 8-byte Reload
	je	.LBB0_34
	.p2align	4, 0x90
.LBB0_33:                               # %for.body62.us.us.us.us.us
                                        #   Parent Loop BB0_11 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        #       Parent Loop BB0_28 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	vmovss	(%r8,%rax,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rsi,%rax,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rcx,%rax,4)
	incq	%rax
	cmpq	%r14, %rax
	jb	.LBB0_33
	jmp	.LBB0_34
.LBB0_3:                                # %for.cond1.preheader.us.preheader
	leal	(,%rdx,8), %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%edx, %ecx
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	leal	-1(%rdx), %ecx
	shrl	$5, %ecx
	movl	%ecx, 104(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movq	%rcx, 152(%rsp)                 # 8-byte Spill
	decl	%eax
	shrl	$3, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%esi, %esi
	xorl	%eax, %eax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_38:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us255
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	96(%rsp), %rsi                  # 8-byte Reload
	addq	$8, %rsi
	movq	56(%rsp), %rdi                  # 8-byte Reload
	leal	1(%rdi), %eax
	movq	40(%rsp), %rcx                  # 8-byte Reload
	addl	12(%rsp), %ecx                  # 4-byte Folded Reload
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	cmpl	36(%rsp), %edi                  # 4-byte Folded Reload
                                        # kill: def $eax killed $eax def $rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	je	.LBB0_39
.LBB0_4:                                # %for.cond1.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #       Child Loop BB0_8 Depth 3
                                        #         Child Loop BB0_41 Depth 4
                                        #         Child Loop BB0_43 Depth 4
	movq	152(%rsp), %rax                 # 8-byte Reload
	movq	%rsi, 96(%rsp)                  # 8-byte Spill
	subq	%rsi, %rax
	jle	.LBB0_38
# %bb.5:                                # %for.body4.us202.us.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	movl	12(%rsp), %ecx                  # 4-byte Reload
                                        # kill: def $ecx killed $ecx def $rcx
	imull	56(%rsp), %ecx                  # 4-byte Folded Reload
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	cmpl	$8, %eax
	movl	$8, %ecx
	cmovgel	%ecx, %eax
	cltq
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	xorl	%ebx, %ebx
	movl	%edx, %ecx
	movq	144(%rsp), %rbp                 # 8-byte Reload
	movq	1360(%rsp), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_37:                               # %for.cond54.for.cond.cleanup56_crit_edge.us217.us
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	112(%rsp), %rbx                 # 8-byte Reload
	addq	$32, %rbx
	movq	64(%rsp), %rsi                  # 8-byte Reload
	leal	1(%rsi), %eax
	subq	$-128, 16(%rsp)                 # 8-byte Folded Spill
	subq	$-128, %rbp
	movl	72(%rsp), %ecx                  # 4-byte Reload
	addl	$-32, %ecx
	cmpl	104(%rsp), %esi                 # 4-byte Folded Reload
                                        # kill: def $eax killed $eax def $rax
	je	.LBB0_38
.LBB0_6:                                # %for.body4.us202.us
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_8 Depth 3
                                        #         Child Loop BB0_41 Depth 4
                                        #         Child Loop BB0_43 Depth 4
	cmpl	$32, %ecx
	movl	$32, %r13d
	movl	%ecx, 72(%rsp)                  # 4-byte Spill
	cmovll	%ecx, %r13d
	cmpl	$2, %r13d
	movl	$1, %ecx
	cmovll	%ecx, %r13d
	movq	%rax, 64(%rsp)                  # 8-byte Spill
                                        # kill: def $eax killed $eax killed $rax
	shll	$5, %eax
                                        # kill: def $edx killed $edx killed $rdx
	subl	%eax, %edx
	cmpl	$32, %edx
	movl	$32, %eax
	movl	%edx, 48(%rsp)                  # 4-byte Spill
	cmovll	%edx, %eax
	cmpl	$2, %eax
	cmovll	%ecx, %eax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movl	$1024, %edx                     # imm = 0x400
	leaq	256(%rsp), %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	168(%rsp), %rax                 # 8-byte Reload
	movq	%rbx, %rcx
	movq	%rbx, 112(%rsp)                 # 8-byte Spill
	subq	%rbx, %rax
	jle	.LBB0_37
# %bb.7:                                # %for.cond59.preheader.us.us219.us.preheader
                                        #   in Loop: Header=BB0_6 Depth=2
	andl	$56, %r13d
	movq	160(%rsp), %rcx                 # 8-byte Reload
	movq	112(%rsp), %rsi                 # 8-byte Reload
	addl	%esi, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movq	80(%rsp), %rsi                  # 8-byte Reload
	leaq	(,%rsi,4), %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	cmpl	$32, %eax
	movl	$32, %ecx
	cmovgel	%ecx, %eax
	movslq	%eax, %rbx
                                        # kill: def $esi killed $esi killed $rsi def $rsi
	andl	$56, %esi
	movq	%rsi, 176(%rsp)                 # 8-byte Spill
	leaq	256(%rsp), %r15
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	%eax, %r12d
	xorl	%r14d, %r14d
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_44:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us240.us
                                        #   in Loop: Header=BB0_8 Depth=3
	incq	%r14
	addl	%edx, %r12d
	subq	$-128, %r15
	cmpq	120(%rsp), %r14                 # 8-byte Folded Reload
	jge	.LBB0_37
.LBB0_8:                                # %for.cond59.preheader.us.us219.us
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_41 Depth 4
                                        #         Child Loop BB0_43 Depth 4
	movl	%r14d, %eax
	imull	%edx, %eax
	addl	88(%rsp), %eax                  # 4-byte Folded Reload
	movq	1344(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rdi
	movq	%r14, %rax
	shlq	$7, %rax
	leaq	(%rsp,%rax), %rsi
	addq	$256, %rsi                      # imm = 0x100
	movq	128(%rsp), %rdx                 # 8-byte Reload
	vzeroupper
	callq	memcpy@PLT
	movl	%r12d, %eax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %rax
	cmpl	$8, 48(%rsp)                    # 4-byte Folded Reload
	jge	.LBB0_40
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=3
	xorl	%ecx, %ecx
	movq	24(%rsp), %rdx                  # 8-byte Reload
	vxorps	%xmm1, %xmm1, %xmm1
	jmp	.LBB0_43
	.p2align	4, 0x90
.LBB0_40:                               # %vector.body.preheader
                                        #   in Loop: Header=BB0_8 Depth=3
	xorl	%ecx, %ecx
	vxorps	%xmm1, %xmm1, %xmm1
	vxorps	%xmm2, %xmm2, %xmm2
	.p2align	4, 0x90
.LBB0_41:                               # %vector.body
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_8 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	vmovups	(%r15,%rcx,4), %ymm0
	vaddps	(%rbp,%rcx,4), %ymm0, %ymm0
	vmaxps	%ymm2, %ymm0, %ymm0
	vmovups	%ymm0, (%rax,%rcx,4)
	addq	$8, %rcx
	cmpq	%rcx, %r13
	jne	.LBB0_41
# %bb.42:                               # %middle.block
                                        #   in Loop: Header=BB0_8 Depth=3
	movq	176(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, %rcx
	cmpq	80(%rsp), %rdx                  # 8-byte Folded Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	je	.LBB0_44
	.p2align	4, 0x90
.LBB0_43:                               # %for.body62.us.us224.us
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_8 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	vmovss	(%r15,%rcx,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	vaddss	(%rbp,%rcx,4), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rax,%rcx,4)
	incq	%rcx
	cmpq	%rbx, %rcx
	jl	.LBB0_43
	jmp	.LBB0_44
.LBB0_39:                               # %for.cond.cleanup
	addq	$1288, %rsp                     # imm = 0x508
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
	.size	D2, .Lfunc_end0-D2
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
