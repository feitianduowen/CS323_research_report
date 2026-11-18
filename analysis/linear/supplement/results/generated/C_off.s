	.text
	.file	"C.c"
	.globl	C_off                           # -- Begin function C_off
	.p2align	4, 0x90
	.type	C_off,@function
C_off:                                  # @C_off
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
	subq	$1224, %rsp                     # imm = 0x4C8
	.cfi_def_cfa_offset 1280
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r8, 120(%rsp)                  # 8-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
                                        # kill: def $edx killed $edx def $rdx
	movq	1288(%rsp), %rbx
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	testl	%edi, %edi
	jle	.LBB0_52
# %bb.1:                                # %entry
	testl	%edx, %edx
	jle	.LBB0_52
# %bb.2:                                # %for.cond1.preheader.lr.ph.split.us
	movq	%r9, 144(%rsp)                  # 8-byte Spill
	movq	1280(%rsp), %r11
	movl	%edx, %ebp
	movl	12(%rsp), %r12d                 # 4-byte Reload
	testl	%esi, %esi
	movq	%rbp, 136(%rsp)                 # 8-byte Spill
	movq	%r12, 112(%rsp)                 # 8-byte Spill
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	jle	.LBB0_3
# %bb.16:                               # %for.cond1.preheader.us.us.preheader
	movl	%esi, %eax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax                 # 8-byte Reload
	addq	$28, %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	%rbp, %rax
	shlq	$7, %rax
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	leaq	(,%rbp,4), %r13
	leal	(,%rdx,8), %eax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	jmp	.LBB0_17
	.p2align	4, 0x90
.LBB0_40:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	addq	$8, %rcx
	movq	72(%rsp), %rax                  # 8-byte Reload
	addq	152(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %r12                 # 8-byte Reload
	cmpq	%r12, %rcx
	jae	.LBB0_41
.LBB0_17:                               # %for.cond1.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_19 Depth 2
                                        #       Child Loop BB0_21 Depth 3
                                        #         Child Loop BB0_22 Depth 4
                                        #           Child Loop BB0_23 Depth 5
                                        #             Child Loop BB0_24 Depth 6
                                        #             Child Loop BB0_27 Depth 6
                                        #       Child Loop BB0_33 Depth 3
                                        #         Child Loop BB0_34 Depth 4
                                        #         Child Loop BB0_37 Depth 4
	movq	%r12, %rax
	movq	%rcx, %rsi
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	subq	%rcx, %rax
	jle	.LBB0_40
# %bb.18:                               # %for.body4.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	cmpl	$8, %eax
	movl	$8, %ecx
	cmovgel	%ecx, %eax
	cltq
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movl	%edx, %eax
	xorl	%r15d, %r15d
	jmp	.LBB0_19
	.p2align	4, 0x90
.LBB0_39:                               # %for.cond.cleanup56.us.us.us.us
                                        #   in Loop: Header=BB0_19 Depth=2
	movl	28(%rsp), %r15d                 # 4-byte Reload
	addl	$32, %r15d
	movl	108(%rsp), %ecx                 # 4-byte Reload
	incl	%ecx
	movl	104(%rsp), %eax                 # 4-byte Reload
	addl	$-32, %eax
	addq	$32, 128(%rsp)                  # 8-byte Folded Spill
	movq	80(%rsp), %rdx                  # 8-byte Reload
	cmpl	%edx, %r15d
	jge	.LBB0_40
.LBB0_19:                               # %for.body4.us.us.us.us
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_21 Depth 3
                                        #         Child Loop BB0_22 Depth 4
                                        #           Child Loop BB0_23 Depth 5
                                        #             Child Loop BB0_24 Depth 6
                                        #             Child Loop BB0_27 Depth 6
                                        #       Child Loop BB0_33 Depth 3
                                        #         Child Loop BB0_34 Depth 4
                                        #         Child Loop BB0_37 Depth 4
	cmpl	$32, %eax
	movl	$32, %r12d
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	cmovll	%eax, %r12d
	cmpq	$1, %r12
	adcq	$0, %r12
	movl	%ecx, 108(%rsp)                 # 4-byte Spill
	movl	%ecx, %eax
	shll	$5, %eax
	movl	%edx, %r14d
	subl	%eax, %r14d
	cmpl	$32, %r14d
	movl	$32, %eax
	cmovgel	%eax, %r14d
	cmpl	$1, %r14d
	movl	%r14d, %ebx
	adcl	$0, %ebx
	movl	$1024, %edx                     # imm = 0x400
	leaq	192(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movq	1280(%rsp), %r11
	movq	80(%rsp), %rax                  # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax
	movl	%r15d, 28(%rsp)                 # 4-byte Spill
	subl	%r15d, %eax
	testl	%eax, %eax
	jle	.LBB0_39
# %bb.20:                               # %for.cond18.preheader.us.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_19 Depth=2
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	movl	%r12d, %eax
	andl	$7, %eax
	andl	$-8, %r12d
	movslq	28(%rsp), %rcx                  # 4-byte Folded Reload
	movq	120(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rdx
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	160(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	xorl	%edi, %edi
	movq	40(%rsp), %rdx                  # 8-byte Reload
	jmp	.LBB0_21
	.p2align	4, 0x90
.LBB0_30:                               # %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_21 Depth=3
	movq	168(%rsp), %rcx                 # 8-byte Reload
	addq	%rcx, 48(%rsp)                  # 8-byte Folded Spill
	addq	%rcx, 56(%rsp)                  # 8-byte Folded Spill
	movq	176(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rdi
	cmpq	%rdx, %rcx
	jae	.LBB0_31
.LBB0_21:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_22 Depth 4
                                        #           Child Loop BB0_23 Depth 5
                                        #             Child Loop BB0_24 Depth 6
                                        #             Child Loop BB0_27 Depth 6
	leaq	32(%rdi), %r9
	cmpq	%r9, %rdx
	movq	%r9, 176(%rsp)                  # 8-byte Spill
	cmovbq	%rdx, %r9
	leaq	192(%rsp), %r10
	leaq	220(%rsp), %r11
	xorl	%esi, %esi
	movq	%rdi, 88(%rsp)                  # 8-byte Spill
	jmp	.LBB0_22
	.p2align	4, 0x90
.LBB0_29:                               # %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_22 Depth=4
	movq	64(%rsp), %rsi                  # 8-byte Reload
	incq	%rsi
	subq	$-128, %r11
	subq	$-128, %r10
	cmpq	16(%rsp), %rsi                  # 8-byte Folded Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	88(%rsp), %rdi                  # 8-byte Reload
	jge	.LBB0_30
.LBB0_22:                               # %for.cond22.preheader.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        #       Parent Loop BB0_21 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_23 Depth 5
                                        #             Child Loop BB0_24 Depth 6
                                        #             Child Loop BB0_27 Depth 6
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	addq	%rsi, %rcx
	imulq	%rdx, %rcx
	movq	184(%rsp), %rdx                 # 8-byte Reload
	leaq	(%rdx,%rcx,4), %r8
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rsi                  # 8-byte Reload
	jmp	.LBB0_23
	.p2align	4, 0x90
.LBB0_28:                               # %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us
                                        #   in Loop: Header=BB0_23 Depth=5
	incq	%rdi
	addq	%r13, %rsi
	addq	%r13, %rdx
	cmpq	%r9, %rdi
	jae	.LBB0_29
.LBB0_23:                               # %for.cond27.preheader.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        #       Parent Loop BB0_21 Depth=3
                                        #         Parent Loop BB0_22 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB0_24 Depth 6
                                        #             Child Loop BB0_27 Depth 6
	vmovss	(%r8,%rdi,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	xorl	%ebp, %ebp
	cmpl	$8, %r14d
	jb	.LBB0_25
	.p2align	4, 0x90
.LBB0_24:                               # %for.body30.us.us.us.us.us.us.us.us.us
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        #       Parent Loop BB0_21 Depth=3
                                        #         Parent Loop BB0_22 Depth=4
                                        #           Parent Loop BB0_23 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulss	-28(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	-28(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, -28(%r11,%rbp,4)
	vmulss	-24(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	-24(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, -24(%r11,%rbp,4)
	vmulss	-20(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	-20(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, -20(%r11,%rbp,4)
	vmulss	-16(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	-16(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, -16(%r11,%rbp,4)
	vmulss	-12(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	-12(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, -12(%r11,%rbp,4)
	vmulss	-8(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	-8(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, -8(%r11,%rbp,4)
	vmulss	-4(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	-4(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, -4(%r11,%rbp,4)
	vmulss	(%rsi,%rbp,4), %xmm0, %xmm1
	vaddss	(%r11,%rbp,4), %xmm1, %xmm1
	vmovss	%xmm1, (%r11,%rbp,4)
	addq	$8, %rbp
	cmpq	%rbp, %r12
	jne	.LBB0_24
.LBB0_25:                               # %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us.unr-lcssa
                                        #   in Loop: Header=BB0_23 Depth=5
	testb	$7, %bl
	je	.LBB0_28
# %bb.26:                               # %for.body30.us.us.us.us.us.us.us.us.us.epil.preheader
                                        #   in Loop: Header=BB0_23 Depth=5
	leaq	(%r10,%rbp,4), %r15
	leaq	(%rdx,%rbp,4), %rbp
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_27:                               # %for.body30.us.us.us.us.us.us.us.us.us.epil
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        #       Parent Loop BB0_21 Depth=3
                                        #         Parent Loop BB0_22 Depth=4
                                        #           Parent Loop BB0_23 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	vmulss	(%rbp,%rcx,4), %xmm0, %xmm1
	vaddss	(%r15,%rcx,4), %xmm1, %xmm1
	vmovss	%xmm1, (%r15,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB0_27
	jmp	.LBB0_28
	.p2align	4, 0x90
.LBB0_31:                               # %for.cond59.preheader.lr.ph.us.us.us.us
                                        #   in Loop: Header=BB0_19 Depth=2
	cmpl	$0, 100(%rsp)                   # 4-byte Folded Reload
	movq	1280(%rsp), %r11
	movq	136(%rsp), %rbp                 # 8-byte Reload
	jle	.LBB0_39
# %bb.32:                               # %for.cond59.preheader.us.us.us.us.us.preheader
                                        #   in Loop: Header=BB0_19 Depth=2
	leaq	192(%rsp), %rcx
	leaq	220(%rsp), %rdx
	movq	128(%rsp), %rsi                 # 8-byte Reload
	xorl	%edi, %edi
	jmp	.LBB0_33
	.p2align	4, 0x90
.LBB0_38:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us
                                        #   in Loop: Header=BB0_33 Depth=3
	incq	%rdi
	addq	%rbp, %rsi
	subq	$-128, %rdx
	subq	$-128, %rcx
	cmpq	16(%rsp), %rdi                  # 8-byte Folded Reload
	jge	.LBB0_39
.LBB0_33:                               # %for.cond59.preheader.us.us.us.us.us
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_34 Depth 4
                                        #         Child Loop BB0_37 Depth 4
	xorl	%r8d, %r8d
	cmpl	$8, %r14d
	jb	.LBB0_35
	.p2align	4, 0x90
.LBB0_34:                               # %for.body62.us.us.us.us.us
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        #       Parent Loop BB0_33 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%rsi,%r8), %r9d
	vmovss	-28(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	(%rsi,%r8), %r9d
	incl	%r9d
	vmovss	-24(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	2(%rsi,%r8), %r9d
	vmovss	-20(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	3(%rsi,%r8), %r9d
	vmovss	-16(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	4(%rsi,%r8), %r9d
	vmovss	-12(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	5(%rsi,%r8), %r9d
	vmovss	-8(%rdx,%r8,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	6(%rsi,%r8), %r9d
	vmovss	-4(%rdx,%r8,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	7(%rsi,%r8), %r9d
	vmovss	(%rdx,%r8,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	addq	$8, %r8
	cmpq	%r8, %r12
	jne	.LBB0_34
.LBB0_35:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us.unr-lcssa
                                        #   in Loop: Header=BB0_33 Depth=3
	testb	$7, %bl
	je	.LBB0_38
# %bb.36:                               # %for.body62.us.us.us.us.us.epil.preheader
                                        #   in Loop: Header=BB0_33 Depth=3
	leaq	(%rcx,%r8,4), %r9
	addl	%esi, %r8d
	xorl	%r10d, %r10d
	.p2align	4, 0x90
.LBB0_37:                               # %for.body62.us.us.us.us.us.epil
                                        #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        #       Parent Loop BB0_33 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%r8,%r10), %r11d
	vmovss	(%r9,%r10,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	movslq	%r11d, %r11
	movq	1280(%rsp), %r15
	vmovss	%xmm0, (%r15,%r11,4)
	movq	1280(%rsp), %r11
	incq	%r10
	cmpq	%r10, %rax
	jne	.LBB0_37
	jmp	.LBB0_38
.LBB0_3:                                # %for.cond1.preheader.us.preheader
	leal	(,%rdx,8), %eax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_15:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us302
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	addq	$8, %rcx
	movq	16(%rsp), %rax                  # 8-byte Reload
	addq	32(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %r12                 # 8-byte Reload
	cmpq	%r12, %rcx
	jae	.LBB0_41
.LBB0_4:                                # %for.cond1.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #       Child Loop BB0_8 Depth 3
                                        #         Child Loop BB0_9 Depth 4
                                        #         Child Loop BB0_12 Depth 4
	movq	%r12, %rax
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subq	%rcx, %rax
	jle	.LBB0_15
# %bb.5:                                # %for.body4.us255.us.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	cmpl	$8, %eax
	movl	$8, %ecx
	cmovgel	%ecx, %eax
	movslq	%eax, %r14
	xorl	%ecx, %ecx
	movl	%edx, %esi
	movq	16(%rsp), %r12                  # 8-byte Reload
	xorl	%eax, %eax
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_14:                               # %for.cond54.for.cond.cleanup56_crit_edge.us270.us
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	64(%rsp), %eax                  # 4-byte Reload
	addl	$32, %eax
	movl	56(%rsp), %ecx                  # 4-byte Reload
	incl	%ecx
	addq	$32, %r12
	movl	48(%rsp), %esi                  # 4-byte Reload
	addl	$-32, %esi
	movq	80(%rsp), %rdx                  # 8-byte Reload
	cmpl	%edx, %eax
	jge	.LBB0_15
.LBB0_6:                                # %for.body4.us255.us
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_8 Depth 3
                                        #         Child Loop BB0_9 Depth 4
                                        #         Child Loop BB0_12 Depth 4
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	movq	%r12, 88(%rsp)                  # 8-byte Spill
	cmpl	$32, %esi
	movl	$32, %r13d
	movl	%esi, 48(%rsp)                  # 4-byte Spill
	cmovll	%esi, %r13d
	cmpq	$1, %r13
	adcq	$0, %r13
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	movl	%ecx, %eax
	shll	$5, %eax
	movl	%edx, %r15d
	subl	%eax, %r15d
	cmpl	$32, %r15d
	movl	$32, %eax
	cmovgel	%eax, %r15d
	cmpl	$1, %r15d
	movq	%rdx, %r12
	movl	%r15d, %ebx
	adcl	$0, %ebx
	movl	$1024, %edx                     # imm = 0x400
	leaq	192(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movq	1280(%rsp), %r11
	cmpl	%r12d, 64(%rsp)                 # 4-byte Folded Reload
	movq	88(%rsp), %r12                  # 8-byte Reload
	jge	.LBB0_14
# %bb.7:                                # %for.cond59.preheader.us.us272.us.preheader
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	%r13d, %eax
	andl	$7, %eax
	andl	$-8, %r13d
	leaq	192(%rsp), %rcx
	leaq	220(%rsp), %rdx
	movq	%r12, %rsi
	xorl	%edi, %edi
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_13:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us
                                        #   in Loop: Header=BB0_8 Depth=3
	incq	%rdi
	movq	136(%rsp), %rbp                 # 8-byte Reload
	addq	%rbp, %rsi
	subq	$-128, %rdx
	subq	$-128, %rcx
	cmpq	%r14, %rdi
	jge	.LBB0_14
.LBB0_8:                                # %for.cond59.preheader.us.us272.us
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_9 Depth 4
                                        #         Child Loop BB0_12 Depth 4
	xorl	%r8d, %r8d
	cmpl	$8, %r15d
	jb	.LBB0_10
	.p2align	4, 0x90
.LBB0_9:                                # %for.body62.us.us278.us
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_8 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%rsi,%r8), %r9d
	vmovss	-28(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	(%rsi,%r8), %r9d
	incl	%r9d
	vmovss	-24(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	2(%rsi,%r8), %r9d
	vmovss	-20(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	3(%rsi,%r8), %r9d
	vmovss	-16(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	4(%rsi,%r8), %r9d
	vmovss	-12(%rdx,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	5(%rsi,%r8), %r9d
	vmovss	-8(%rdx,%r8,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	6(%rsi,%r8), %r9d
	vmovss	-4(%rdx,%r8,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	leal	7(%rsi,%r8), %r9d
	vmovss	(%rdx,%r8,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	movslq	%r9d, %r9
	vmovss	%xmm0, (%r11,%r9,4)
	addq	$8, %r8
	cmpq	%r8, %r13
	jne	.LBB0_9
.LBB0_10:                               # %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us.unr-lcssa
                                        #   in Loop: Header=BB0_8 Depth=3
	testb	$7, %bl
	je	.LBB0_13
# %bb.11:                               # %for.body62.us.us278.us.epil.preheader
                                        #   in Loop: Header=BB0_8 Depth=3
	leaq	(%rcx,%r8,4), %r9
	addl	%esi, %r8d
	xorl	%r10d, %r10d
	.p2align	4, 0x90
.LBB0_12:                               # %for.body62.us.us278.us.epil
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_8 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leal	(%r8,%r10), %r11d
	vmovss	(%r9,%r10,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	movslq	%r11d, %r11
	movq	1280(%rsp), %rbp
	vmovss	%xmm0, (%rbp,%r11,4)
	movq	1280(%rsp), %r11
	incq	%r10
	cmpq	%r10, %rax
	jne	.LBB0_12
	jmp	.LBB0_13
.LBB0_41:                               # %for.cond86.preheader
	cmpl	$0, 12(%rsp)                    # 4-byte Folded Reload
	movq	1288(%rsp), %rbx
	movq	144(%rsp), %r14                 # 8-byte Reload
	jle	.LBB0_52
# %bb.42:                               # %for.cond86.preheader
	testl	%edx, %edx
	jle	.LBB0_52
# %bb.43:                               # %for.cond91.preheader.us.preheader
	movl	%ebp, %eax
	andl	$7, %eax
	andl	$2147483640, %ebp               # imm = 0x7FFFFFF8
	leaq	28(%rbx), %rdi
	leaq	28(%r11), %r13
	xorl	%esi, %esi
	xorl	%r15d, %r15d
	jmp	.LBB0_44
	.p2align	4, 0x90
.LBB0_51:                               # %for.cond91.for.cond.cleanup93_crit_edge.us
                                        #   in Loop: Header=BB0_44 Depth=1
	incq	%r15
	movq	%rcx, %rdx
	addl	%edx, %esi
	cmpq	%r12, %r15
	je	.LBB0_52
.LBB0_44:                               # %for.cond91.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_50 Depth 2
	movl	%esi, %esi
	movq	%rdx, %rcx
	cmpl	$8, %edx
	jae	.LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_44 Depth=1
	xorl	%r8d, %r8d
	jmp	.LBB0_48
	.p2align	4, 0x90
.LBB0_46:                               # %for.body94.us.preheader
                                        #   in Loop: Header=BB0_44 Depth=1
	leaq	(%rdi,%rsi,4), %r9
	leaq	(,%rsi,4), %r10
	addq	%r13, %r10
	xorl	%r8d, %r8d
	.p2align	4, 0x90
.LBB0_47:                               # %for.body94.us
                                        #   Parent Loop BB0_44 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovss	-28(%r10,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, -28(%r9,%r8,4)
	vmovss	-24(%r10,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	4(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, -24(%r9,%r8,4)
	vmovss	-20(%r10,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	8(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, -20(%r9,%r8,4)
	vmovss	-16(%r10,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	12(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, -16(%r9,%r8,4)
	vmovss	-12(%r10,%r8,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	16(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, -12(%r9,%r8,4)
	vmovss	-8(%r10,%r8,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	vaddss	20(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, -8(%r9,%r8,4)
	vmovss	-4(%r10,%r8,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	vaddss	24(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, -4(%r9,%r8,4)
	vmovss	(%r10,%r8,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	vaddss	28(%r14,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, (%r9,%r8,4)
	addq	$8, %r8
	cmpq	%r8, %rbp
	jne	.LBB0_47
.LBB0_48:                               # %for.cond91.for.cond.cleanup93_crit_edge.us.unr-lcssa
                                        #   in Loop: Header=BB0_44 Depth=1
	testq	%rax, %rax
	je	.LBB0_51
# %bb.49:                               # %for.body94.us.epil.preheader
                                        #   in Loop: Header=BB0_44 Depth=1
	leaq	(%r14,%r8,4), %r9
	addq	%rsi, %r8
	leaq	(%rbx,%r8,4), %r10
	movq	1280(%rsp), %r11
	leaq	(%r11,%r8,4), %r8
	xorl	%r11d, %r11d
	.p2align	4, 0x90
.LBB0_50:                               # %for.body94.us.epil
                                        #   Parent Loop BB0_44 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovss	(%r8,%r11,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	vaddss	(%r9,%r11,4), %xmm0, %xmm0
	vmovss	%xmm0, (%r10,%r11,4)
	incq	%r11
	cmpq	%r11, %rax
	jne	.LBB0_50
	jmp	.LBB0_51
.LBB0_52:                               # %for.cond113.preheader
	imull	12(%rsp), %edx                  # 4-byte Folded Reload
	testl	%edx, %edx
	jle	.LBB0_58
# %bb.53:                               # %for.body117.preheader
	movq	1296(%rsp), %rcx
	movl	%edx, %edi
	movl	%edi, %eax
	andl	$7, %eax
	cmpl	$8, %edx
	jae	.LBB0_59
# %bb.54:
	xorl	%esi, %esi
	jmp	.LBB0_55
.LBB0_59:                               # %for.body117.preheader.new
	andl	$2147483640, %edi               # imm = 0x7FFFFFF8
	xorl	%esi, %esi
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_60:                               # %for.body117
                                        # =>This Inner Loop Header: Depth=1
	vmovss	(%rbx,%rsi,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rcx,%rsi,4)
	vmovss	4(%rbx,%rsi,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 4(%rcx,%rsi,4)
	vmovss	8(%rbx,%rsi,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 8(%rcx,%rsi,4)
	vmovss	12(%rbx,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 12(%rcx,%rsi,4)
	vmovss	16(%rbx,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 16(%rcx,%rsi,4)
	vmovss	20(%rbx,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 20(%rcx,%rsi,4)
	vmovss	24(%rbx,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 24(%rcx,%rsi,4)
	vmovss	28(%rbx,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 28(%rcx,%rsi,4)
	addq	$8, %rsi
	cmpq	%rsi, %rdi
	jne	.LBB0_60
.LBB0_55:                               # %for.cond.cleanup116.loopexit.unr-lcssa
	testq	%rax, %rax
	je	.LBB0_58
# %bb.56:                               # %for.body117.epil.preheader
	leaq	(%rcx,%rsi,4), %rcx
	leaq	(%rbx,%rsi,4), %rdx
	xorl	%esi, %esi
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_57:                               # %for.body117.epil
                                        # =>This Inner Loop Header: Depth=1
	vmovss	(%rdx,%rsi,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rcx,%rsi,4)
	incq	%rsi
	cmpq	%rsi, %rax
	jne	.LBB0_57
.LBB0_58:                               # %for.cond.cleanup116
	addq	$1224, %rsp                     # imm = 0x4C8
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
	retq
.Lfunc_end0:
	.size	C_off, .Lfunc_end0-C_off
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
