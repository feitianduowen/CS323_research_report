	.text
	.file	"A.c"
	.globl	A_off                           # -- Begin function A_off
	.p2align	4, 0x90
	.type	A_off,@function
A_off:                                  # @A_off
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
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
                                        # kill: def $edx killed $edx def $rdx
	movq	152(%rsp), %r15
	testl	%edi, %edi
	jle	.LBB0_32
# %bb.1:                                # %entry
	testl	%edx, %edx
	jle	.LBB0_32
# %bb.2:                                # %for.cond1.preheader.lr.ph.split.us
	movq	%r9, %r14
	movq	144(%rsp), %r8
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movl	%edx, %ebp
	testl	%esi, %esi
	movl	%edi, 68(%rsp)                  # 4-byte Spill
	jle	.LBB0_3
# %bb.5:                                # %for.cond1.preheader.us.us.preheader
	movl	%edi, %eax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movl	%esi, %edx
	movl	%edx, %edi
	andl	$7, %edi
	andl	$2147483640, %edx               # imm = 0x7FFFFFF8
	movq	16(%rsp), %rax                  # 8-byte Reload
	addq	$28, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	%rbp, %r10
	shlq	$5, %r10
	leaq	(,%rbp,4), %r11
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_15:                               # %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
                                        #   in Loop: Header=BB0_6 Depth=1
	movq	48(%rsp), %r9                   # 8-byte Reload
	incq	%r9
	movq	56(%rsp), %rax                  # 8-byte Reload
	addl	%esi, %eax
	cmpq	32(%rsp), %r9                   # 8-byte Folded Reload
	movq	144(%rsp), %r8
	je	.LBB0_21
.LBB0_6:                                # %for.cond1.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #       Child Loop BB0_10 Depth 3
                                        #       Child Loop BB0_13 Depth 3
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movl	%eax, %eax
	movq	24(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %rbx
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r9, %rcx
	imulq	%rbp, %rcx
	leaq	(%r8,%rcx,4), %r12
	movq	16(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	40(%rsp), %r15                  # 8-byte Reload
	xorl	%ecx, %ecx
	jmp	.LBB0_7
	.p2align	4, 0x90
.LBB0_14:                               # %for.cond5.for.cond.cleanup7_crit_edge.us.us.us
                                        #   in Loop: Header=BB0_7 Depth=2
	vmovss	%xmm0, (%r12,%rcx,4)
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
	vmovss	-28(%rbx,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmovss	-24(%rbx,%r9,4), %xmm2          # xmm2 = mem[0],zero,zero,zero
	vmulss	(%r8), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	leaq	(%r8,%r11), %r13
	vmulss	(%r8,%rbp,4), %xmm2, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-20(%rbx,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	addq	%r11, %r13
	vmulss	(%r8,%rbp,8), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-16(%rbx,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmulss	(%r13,%rbp,4), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-12(%rbx,%r9,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	leaq	(%r11,%r11), %rax
	addq	%r13, %rax
	vmulss	(%r13,%rbp,8), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-8(%rbx,%r9,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	leaq	(%rax,%rbp,4), %r13
	vmulss	(%rax,%rbp,4), %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	-4(%rbx,%r9,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	vmulss	(%r11,%r13), %xmm1, %xmm1
	addq	%r11, %r13
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	(%rbx,%r9,4), %xmm1             # xmm1 = mem[0],zero,zero,zero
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
	movq	8(%rsp), %rax                   # 8-byte Reload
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
	movl	%edi, %eax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
                                        # kill: def $eax killed $eax killed $rax def $rax
	andl	$7, %eax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	xorl	%r12d, %r12d
	cmpl	$8, %edi
	jae	.LBB0_16
# %bb.4:
	xorl	%ebx, %ebx
	movq	144(%rsp), %r13
	jmp	.LBB0_18
.LBB0_16:                               # %for.cond1.preheader.us.preheader.new
	movq	8(%rsp), %rax                   # 8-byte Reload
	andl	$2147483640, %eax               # imm = 0x7FFFFFF8
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	(%rsp), %rax                    # 8-byte Reload
	leal	(,%rax,8), %ecx
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
                                        # kill: def $ecx killed $ecx def $rcx
	subl	%eax, %ecx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	leal	(%rax,%rax), %ecx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	leal	(%rcx,%rcx,2), %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	leal	(%rax,%rax,4), %ecx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	leal	(,%rax,4), %ecx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	leal	(%rax,%rax,2), %eax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorl	%ebx, %ebx
	movq	144(%rsp), %r13
	.p2align	4, 0x90
.LBB0_17:                               # %for.cond1.preheader.us
                                        # =>This Inner Loop Header: Depth=1
	movl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	(%rsp), %rax                    # 8-byte Reload
	addl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	16(%rsp), %rax                  # 8-byte Reload
	addl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	80(%rsp), %rax                  # 8-byte Reload
	addl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	24(%rsp), %rax                  # 8-byte Reload
	addl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	32(%rsp), %rax                  # 8-byte Reload
	addl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	40(%rsp), %rax                  # 8-byte Reload
	addl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	movq	48(%rsp), %rax                  # 8-byte Reload
	addl	%r12d, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	addq	$8, %rbx
	addl	56(%rsp), %r12d                 # 4-byte Folded Reload
	cmpq	%rbx, 8(%rsp)                   # 8-byte Folded Reload
	jne	.LBB0_17
.LBB0_18:                               # %for.cond26.preheader.loopexit175.unr-lcssa
	movq	72(%rsp), %r12                  # 8-byte Reload
	testq	%r12, %r12
	je	.LBB0_21
# %bb.19:                               # %for.cond1.preheader.us.epil.preheader
	imull	(%rsp), %ebx                    # 4-byte Folded Reload
	.p2align	4, 0x90
.LBB0_20:                               # %for.cond1.preheader.us.epil
                                        # =>This Inner Loop Header: Depth=1
	movl	%ebx, %eax
	leaq	(,%rax,4), %rdi
	addq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
	addl	(%rsp), %ebx                    # 4-byte Folded Reload
	decq	%r12
	jne	.LBB0_20
.LBB0_21:                               # %for.cond26.preheader
	movl	68(%rsp), %edi                  # 4-byte Reload
	testl	%edi, %edi
	movq	152(%rsp), %r15
	movq	(%rsp), %rdx                    # 8-byte Reload
	jle	.LBB0_32
# %bb.22:                               # %for.cond26.preheader
	testl	%edx, %edx
	jle	.LBB0_32
# %bb.23:                               # %for.cond30.preheader.us.preheader
	movl	%edi, %eax
	movl	%ebp, %ecx
	andl	$7, %ecx
	andl	$2147483640, %ebp               # imm = 0x7FFFFFF8
	leaq	28(%r15), %r12
	movq	144(%rsp), %rsi
	addq	$28, %rsi
	xorl	%r13d, %r13d
	xorl	%r8d, %r8d
	jmp	.LBB0_24
	.p2align	4, 0x90
.LBB0_31:                               # %for.cond30.for.cond.cleanup32_crit_edge.us
                                        #   in Loop: Header=BB0_24 Depth=1
	incq	%r8
	addl	%edx, %r13d
	cmpq	%rax, %r8
	je	.LBB0_32
.LBB0_24:                               # %for.cond30.preheader.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_30 Depth 2
	movl	%r13d, %r13d
	cmpl	$8, %edx
	jae	.LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=1
	xorl	%r9d, %r9d
	jmp	.LBB0_28
	.p2align	4, 0x90
.LBB0_26:                               # %for.body33.us.preheader
                                        #   in Loop: Header=BB0_24 Depth=1
	leaq	(%r12,%r13,4), %r10
	leaq	(%rsi,%r13,4), %r11
	xorl	%r9d, %r9d
	.p2align	4, 0x90
.LBB0_27:                               # %for.body33.us
                                        #   Parent Loop BB0_24 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovss	-28(%r11,%r9,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, -28(%r10,%r9,4)
	vmovss	-24(%r11,%r9,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	4(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, -24(%r10,%r9,4)
	vmovss	-20(%r11,%r9,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	8(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, -20(%r10,%r9,4)
	vmovss	-16(%r11,%r9,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	12(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, -16(%r10,%r9,4)
	vmovss	-12(%r11,%r9,4), %xmm0          # xmm0 = mem[0],zero,zero,zero
	vaddss	16(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, -12(%r10,%r9,4)
	vmovss	-8(%r11,%r9,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	vaddss	20(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, -8(%r10,%r9,4)
	vmovss	-4(%r11,%r9,4), %xmm0           # xmm0 = mem[0],zero,zero,zero
	vaddss	24(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, -4(%r10,%r9,4)
	vmovss	(%r11,%r9,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	vaddss	28(%r14,%r9,4), %xmm0, %xmm0
	vmovss	%xmm0, (%r10,%r9,4)
	addq	$8, %r9
	cmpq	%r9, %rbp
	jne	.LBB0_27
.LBB0_28:                               # %for.cond30.for.cond.cleanup32_crit_edge.us.unr-lcssa
                                        #   in Loop: Header=BB0_24 Depth=1
	testq	%rcx, %rcx
	je	.LBB0_31
# %bb.29:                               # %for.body33.us.epil.preheader
                                        #   in Loop: Header=BB0_24 Depth=1
	leaq	(%r14,%r9,4), %r10
	addq	%r13, %r9
	leaq	(%r15,%r9,4), %r11
	movq	144(%rsp), %rbx
	leaq	(%rbx,%r9,4), %r9
	xorl	%ebx, %ebx
	.p2align	4, 0x90
.LBB0_30:                               # %for.body33.us.epil
                                        #   Parent Loop BB0_24 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vmovss	(%r9,%rbx,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	vaddss	(%r10,%rbx,4), %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%rbx,4)
	incq	%rbx
	cmpq	%rbx, %rcx
	jne	.LBB0_30
	jmp	.LBB0_31
.LBB0_32:                               # %for.cond52.preheader
	imull	%edi, %edx
	testl	%edx, %edx
	jle	.LBB0_38
# %bb.33:                               # %for.body56.preheader
	movq	160(%rsp), %rcx
	movl	%edx, %edi
	movl	%edi, %eax
	andl	$7, %eax
	cmpl	$8, %edx
	jae	.LBB0_39
# %bb.34:
	xorl	%esi, %esi
	jmp	.LBB0_35
.LBB0_39:                               # %for.body56.preheader.new
	andl	$2147483640, %edi               # imm = 0x7FFFFFF8
	xorl	%esi, %esi
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_40:                               # %for.body56
                                        # =>This Inner Loop Header: Depth=1
	vmovss	(%r15,%rsi,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rcx,%rsi,4)
	vmovss	4(%r15,%rsi,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 4(%rcx,%rsi,4)
	vmovss	8(%r15,%rsi,4), %xmm1           # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 8(%rcx,%rsi,4)
	vmovss	12(%r15,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 12(%rcx,%rsi,4)
	vmovss	16(%r15,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 16(%rcx,%rsi,4)
	vmovss	20(%r15,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 20(%rcx,%rsi,4)
	vmovss	24(%r15,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 24(%rcx,%rsi,4)
	vmovss	28(%r15,%rsi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, 28(%rcx,%rsi,4)
	addq	$8, %rsi
	cmpq	%rsi, %rdi
	jne	.LBB0_40
.LBB0_35:                               # %for.cond.cleanup55.loopexit.unr-lcssa
	testq	%rax, %rax
	je	.LBB0_38
# %bb.36:                               # %for.body56.epil.preheader
	leaq	(%rcx,%rsi,4), %rcx
	leaq	(%r15,%rsi,4), %rdx
	xorl	%esi, %esi
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_37:                               # %for.body56.epil
                                        # =>This Inner Loop Header: Depth=1
	vmovss	(%rdx,%rsi,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	vmaxss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rcx,%rsi,4)
	incq	%rsi
	cmpq	%rsi, %rax
	jne	.LBB0_37
.LBB0_38:                               # %for.cond.cleanup55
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
	retq
.Lfunc_end0:
	.size	A_off, .Lfunc_end0-A_off
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
