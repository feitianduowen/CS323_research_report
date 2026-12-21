; ModuleID = 'B.c'
source_filename = "B.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @B(i32 noundef %m, i32 noundef %k, i32 noundef %n, ptr noalias nocapture noundef readonly %x, ptr noalias nocapture noundef readonly %w, ptr noalias nocapture noundef readonly %b, ptr noalias nocapture noundef readnone %t, ptr noalias nocapture noundef readnone %u, ptr noalias nocapture noundef writeonly %y) local_unnamed_addr #0 {
entry:
  %cmp49 = icmp sgt i32 %m, 0
  %cmp247 = icmp sgt i32 %n, 0
  %or.cond = and i1 %cmp49, %cmp247
  br i1 %or.cond, label %for.cond1.preheader.lr.ph.split.us, label %for.cond.cleanup

for.cond1.preheader.lr.ph.split.us:               ; preds = %entry
  %cmp644 = icmp sgt i32 %k, 0
  br i1 %cmp644, label %for.cond1.preheader.us.us.preheader, label %for.cond1.preheader.us.preheader

for.cond1.preheader.us.preheader:                 ; preds = %for.cond1.preheader.lr.ph.split.us
  %wide.trip.count73 = zext nneg i32 %m to i64
  %wide.trip.count = zext nneg i32 %n to i64
  %min.iters.check = icmp ult i32 %n, 32
  %n.vec = and i64 %wide.trip.count, 2147483616
  %cmp.n = icmp eq i64 %n.vec, %wide.trip.count
  br label %for.cond1.preheader.us

for.cond1.preheader.us.us.preheader:              ; preds = %for.cond1.preheader.lr.ph.split.us
  %0 = zext nneg i32 %n to i64
  %wide.trip.count94 = zext nneg i32 %m to i64
  %wide.trip.count87 = zext nneg i32 %n to i64
  %wide.trip.count81 = zext nneg i32 %k to i64
  %xtraiter = and i64 %wide.trip.count81, 7
  %1 = icmp ult i32 %k, 8
  %unroll_iter = and i64 %wide.trip.count81, 2147483640
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br label %for.cond1.preheader.us.us

for.cond1.preheader.us.us:                        ; preds = %for.cond1.preheader.us.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
  %indvars.iv89 = phi i64 [ 0, %for.cond1.preheader.us.us.preheader ], [ %indvars.iv.next90, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us ]
  %2 = mul nsw i64 %indvars.iv89, %0
  %3 = trunc i64 %indvars.iv89 to i32
  %4 = mul i32 %3, %k
  %5 = zext i32 %4 to i64
  %invariant.gep97 = getelementptr float, ptr %x, i64 %5
  %invariant.gep101 = getelementptr float, ptr %y, i64 %2
  br label %for.cond5.preheader.us.us.us

for.cond5.preheader.us.us.us:                     ; preds = %for.cond5.for.cond.cleanup7_crit_edge.us.us.us, %for.cond1.preheader.us.us
  %indvars.iv83 = phi i64 [ %indvars.iv.next84, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us ], [ 0, %for.cond1.preheader.us.us ]
  %invariant.gep99 = getelementptr float, ptr %w, i64 %indvars.iv83
  br i1 %1, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa, label %for.body8.us.us.us

for.body8.us.us.us:                               ; preds = %for.cond5.preheader.us.us.us, %for.body8.us.us.us
  %indvars.iv75 = phi i64 [ %indvars.iv.next76.7, %for.body8.us.us.us ], [ 0, %for.cond5.preheader.us.us.us ]
  %v.045.us.us.us = phi float [ %add14.us.us.us.7, %for.body8.us.us.us ], [ 0.000000e+00, %for.cond5.preheader.us.us.us ]
  %niter = phi i64 [ %niter.next.7, %for.body8.us.us.us ], [ 0, %for.cond5.preheader.us.us.us ]
  %gep98 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv75
  %6 = load float, ptr %gep98, align 4, !tbaa !5
  %7 = mul nsw i64 %indvars.iv75, %0
  %gep100 = getelementptr float, ptr %invariant.gep99, i64 %7
  %8 = load float, ptr %gep100, align 4, !tbaa !5
  %mul13.us.us.us = fmul float %6, %8
  %add14.us.us.us = fadd float %v.045.us.us.us, %mul13.us.us.us
  %indvars.iv.next76 = or disjoint i64 %indvars.iv75, 1
  %gep98.1 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv.next76
  %9 = load float, ptr %gep98.1, align 4, !tbaa !5
  %10 = mul nsw i64 %indvars.iv.next76, %0
  %gep100.1 = getelementptr float, ptr %invariant.gep99, i64 %10
  %11 = load float, ptr %gep100.1, align 4, !tbaa !5
  %mul13.us.us.us.1 = fmul float %9, %11
  %add14.us.us.us.1 = fadd float %add14.us.us.us, %mul13.us.us.us.1
  %indvars.iv.next76.1 = or disjoint i64 %indvars.iv75, 2
  %gep98.2 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv.next76.1
  %12 = load float, ptr %gep98.2, align 4, !tbaa !5
  %13 = mul nsw i64 %indvars.iv.next76.1, %0
  %gep100.2 = getelementptr float, ptr %invariant.gep99, i64 %13
  %14 = load float, ptr %gep100.2, align 4, !tbaa !5
  %mul13.us.us.us.2 = fmul float %12, %14
  %add14.us.us.us.2 = fadd float %add14.us.us.us.1, %mul13.us.us.us.2
  %indvars.iv.next76.2 = or disjoint i64 %indvars.iv75, 3
  %gep98.3 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv.next76.2
  %15 = load float, ptr %gep98.3, align 4, !tbaa !5
  %16 = mul nsw i64 %indvars.iv.next76.2, %0
  %gep100.3 = getelementptr float, ptr %invariant.gep99, i64 %16
  %17 = load float, ptr %gep100.3, align 4, !tbaa !5
  %mul13.us.us.us.3 = fmul float %15, %17
  %add14.us.us.us.3 = fadd float %add14.us.us.us.2, %mul13.us.us.us.3
  %indvars.iv.next76.3 = or disjoint i64 %indvars.iv75, 4
  %gep98.4 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv.next76.3
  %18 = load float, ptr %gep98.4, align 4, !tbaa !5
  %19 = mul nsw i64 %indvars.iv.next76.3, %0
  %gep100.4 = getelementptr float, ptr %invariant.gep99, i64 %19
  %20 = load float, ptr %gep100.4, align 4, !tbaa !5
  %mul13.us.us.us.4 = fmul float %18, %20
  %add14.us.us.us.4 = fadd float %add14.us.us.us.3, %mul13.us.us.us.4
  %indvars.iv.next76.4 = or disjoint i64 %indvars.iv75, 5
  %gep98.5 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv.next76.4
  %21 = load float, ptr %gep98.5, align 4, !tbaa !5
  %22 = mul nsw i64 %indvars.iv.next76.4, %0
  %gep100.5 = getelementptr float, ptr %invariant.gep99, i64 %22
  %23 = load float, ptr %gep100.5, align 4, !tbaa !5
  %mul13.us.us.us.5 = fmul float %21, %23
  %add14.us.us.us.5 = fadd float %add14.us.us.us.4, %mul13.us.us.us.5
  %indvars.iv.next76.5 = or disjoint i64 %indvars.iv75, 6
  %gep98.6 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv.next76.5
  %24 = load float, ptr %gep98.6, align 4, !tbaa !5
  %25 = mul nsw i64 %indvars.iv.next76.5, %0
  %gep100.6 = getelementptr float, ptr %invariant.gep99, i64 %25
  %26 = load float, ptr %gep100.6, align 4, !tbaa !5
  %mul13.us.us.us.6 = fmul float %24, %26
  %add14.us.us.us.6 = fadd float %add14.us.us.us.5, %mul13.us.us.us.6
  %indvars.iv.next76.6 = or disjoint i64 %indvars.iv75, 7
  %gep98.7 = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv.next76.6
  %27 = load float, ptr %gep98.7, align 4, !tbaa !5
  %28 = mul nsw i64 %indvars.iv.next76.6, %0
  %gep100.7 = getelementptr float, ptr %invariant.gep99, i64 %28
  %29 = load float, ptr %gep100.7, align 4, !tbaa !5
  %mul13.us.us.us.7 = fmul float %27, %29
  %add14.us.us.us.7 = fadd float %add14.us.us.us.6, %mul13.us.us.us.7
  %indvars.iv.next76.7 = add nuw nsw i64 %indvars.iv75, 8
  %niter.next.7 = add i64 %niter, 8
  %niter.ncmp.7 = icmp eq i64 %niter.next.7, %unroll_iter
  br i1 %niter.ncmp.7, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa, label %for.body8.us.us.us, !llvm.loop !9

for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa: ; preds = %for.body8.us.us.us, %for.cond5.preheader.us.us.us
  %add14.us.us.us.lcssa.ph = phi float [ undef, %for.cond5.preheader.us.us.us ], [ %add14.us.us.us.7, %for.body8.us.us.us ]
  %indvars.iv75.unr = phi i64 [ 0, %for.cond5.preheader.us.us.us ], [ %indvars.iv.next76.7, %for.body8.us.us.us ]
  %v.045.us.us.us.unr = phi float [ 0.000000e+00, %for.cond5.preheader.us.us.us ], [ %add14.us.us.us.7, %for.body8.us.us.us ]
  br i1 %lcmp.mod.not, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us, label %for.body8.us.us.us.epil

for.body8.us.us.us.epil:                          ; preds = %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa, %for.body8.us.us.us.epil
  %indvars.iv75.epil = phi i64 [ %indvars.iv.next76.epil, %for.body8.us.us.us.epil ], [ %indvars.iv75.unr, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ]
  %v.045.us.us.us.epil = phi float [ %add14.us.us.us.epil, %for.body8.us.us.us.epil ], [ %v.045.us.us.us.unr, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.next, %for.body8.us.us.us.epil ], [ 0, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ]
  %gep98.epil = getelementptr float, ptr %invariant.gep97, i64 %indvars.iv75.epil
  %30 = load float, ptr %gep98.epil, align 4, !tbaa !5
  %31 = mul nsw i64 %indvars.iv75.epil, %0
  %gep100.epil = getelementptr float, ptr %invariant.gep99, i64 %31
  %32 = load float, ptr %gep100.epil, align 4, !tbaa !5
  %mul13.us.us.us.epil = fmul float %30, %32
  %add14.us.us.us.epil = fadd float %v.045.us.us.us.epil, %mul13.us.us.us.epil
  %indvars.iv.next76.epil = add nuw nsw i64 %indvars.iv75.epil, 1
  %epil.iter.next = add i64 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i64 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us, label %for.body8.us.us.us.epil, !llvm.loop !11

for.cond5.for.cond.cleanup7_crit_edge.us.us.us:   ; preds = %for.body8.us.us.us.epil, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa
  %add14.us.us.us.lcssa = phi float [ %add14.us.us.us.lcssa.ph, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ], [ %add14.us.us.us.epil, %for.body8.us.us.us.epil ]
  %arrayidx18.us.us.us = getelementptr inbounds float, ptr %b, i64 %indvars.iv83
  %33 = load float, ptr %arrayidx18.us.us.us, align 4, !tbaa !5
  %add19.us.us.us = fadd float %add14.us.us.us.lcssa, %33
  %cmp20.us.us.us = fcmp ogt float %add19.us.us.us, 0.000000e+00
  %cond.us.us.us = select i1 %cmp20.us.us.us, float %add19.us.us.us, float 0.000000e+00
  %gep102 = getelementptr float, ptr %invariant.gep101, i64 %indvars.iv83
  store float %cond.us.us.us, ptr %gep102, align 4, !tbaa !5
  %indvars.iv.next84 = add nuw nsw i64 %indvars.iv83, 1
  %exitcond88.not = icmp eq i64 %indvars.iv.next84, %wide.trip.count87
  br i1 %exitcond88.not, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, label %for.cond5.preheader.us.us.us, !llvm.loop !13

for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us: ; preds = %for.cond5.for.cond.cleanup7_crit_edge.us.us.us
  %indvars.iv.next90 = add nuw nsw i64 %indvars.iv89, 1
  %exitcond95.not = icmp eq i64 %indvars.iv.next90, %wide.trip.count94
  br i1 %exitcond95.not, label %for.cond.cleanup, label %for.cond1.preheader.us.us, !llvm.loop !14

for.cond1.preheader.us:                           ; preds = %for.cond1.preheader.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us63
  %indvars.iv69 = phi i64 [ 0, %for.cond1.preheader.us.preheader ], [ %indvars.iv.next70, %for.cond1.for.cond.cleanup3_crit_edge.split.us63 ]
  %34 = trunc i64 %indvars.iv69 to i32
  %35 = mul i32 %34, %n
  %36 = zext i32 %35 to i64
  %invariant.gep = getelementptr float, ptr %y, i64 %36
  br i1 %min.iters.check, label %for.cond5.preheader.us51.preheader, label %vector.body

vector.body:                                      ; preds = %for.cond1.preheader.us, %vector.body
  %index = phi i64 [ %index.next, %vector.body ], [ 0, %for.cond1.preheader.us ]
  %37 = getelementptr inbounds float, ptr %b, i64 %index
  %38 = getelementptr inbounds float, ptr %37, i64 8
  %39 = getelementptr inbounds float, ptr %37, i64 16
  %40 = getelementptr inbounds float, ptr %37, i64 24
  %wide.load = load <8 x float>, ptr %37, align 4, !tbaa !5
  %wide.load104 = load <8 x float>, ptr %38, align 4, !tbaa !5
  %wide.load105 = load <8 x float>, ptr %39, align 4, !tbaa !5
  %wide.load106 = load <8 x float>, ptr %40, align 4, !tbaa !5
  %41 = fadd <8 x float> %wide.load, zeroinitializer
  %42 = fadd <8 x float> %wide.load104, zeroinitializer
  %43 = fadd <8 x float> %wide.load105, zeroinitializer
  %44 = fadd <8 x float> %wide.load106, zeroinitializer
  %45 = fcmp ogt <8 x float> %41, zeroinitializer
  %46 = fcmp ogt <8 x float> %42, zeroinitializer
  %47 = fcmp ogt <8 x float> %43, zeroinitializer
  %48 = fcmp ogt <8 x float> %44, zeroinitializer
  %49 = select <8 x i1> %45, <8 x float> %41, <8 x float> zeroinitializer
  %50 = select <8 x i1> %46, <8 x float> %42, <8 x float> zeroinitializer
  %51 = select <8 x i1> %47, <8 x float> %43, <8 x float> zeroinitializer
  %52 = select <8 x i1> %48, <8 x float> %44, <8 x float> zeroinitializer
  %53 = getelementptr float, ptr %invariant.gep, i64 %index
  %54 = getelementptr float, ptr %53, i64 8
  %55 = getelementptr float, ptr %53, i64 16
  %56 = getelementptr float, ptr %53, i64 24
  store <8 x float> %49, ptr %53, align 4, !tbaa !5
  store <8 x float> %50, ptr %54, align 4, !tbaa !5
  store <8 x float> %51, ptr %55, align 4, !tbaa !5
  store <8 x float> %52, ptr %56, align 4, !tbaa !5
  %index.next = add nuw i64 %index, 32
  %57 = icmp eq i64 %index.next, %n.vec
  br i1 %57, label %middle.block, label %vector.body, !llvm.loop !15

middle.block:                                     ; preds = %vector.body
  br i1 %cmp.n, label %for.cond1.for.cond.cleanup3_crit_edge.split.us63, label %for.cond5.preheader.us51.preheader

for.cond5.preheader.us51.preheader:               ; preds = %for.cond1.preheader.us, %middle.block
  %indvars.iv.ph = phi i64 [ 0, %for.cond1.preheader.us ], [ %n.vec, %middle.block ]
  br label %for.cond5.preheader.us51

for.cond5.preheader.us51:                         ; preds = %for.cond5.preheader.us51.preheader, %for.cond5.preheader.us51
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.cond5.preheader.us51 ], [ %indvars.iv.ph, %for.cond5.preheader.us51.preheader ]
  %arrayidx18.us55 = getelementptr inbounds float, ptr %b, i64 %indvars.iv
  %58 = load float, ptr %arrayidx18.us55, align 4, !tbaa !5
  %add19.us56 = fadd float %58, 0.000000e+00
  %cmp20.us57 = fcmp ogt float %add19.us56, 0.000000e+00
  %cond.us58 = select i1 %cmp20.us57, float %add19.us56, float 0.000000e+00
  %gep = getelementptr float, ptr %invariant.gep, i64 %indvars.iv
  store float %cond.us58, ptr %gep, align 4, !tbaa !5
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %wide.trip.count
  br i1 %exitcond.not, label %for.cond1.for.cond.cleanup3_crit_edge.split.us63, label %for.cond5.preheader.us51, !llvm.loop !18

for.cond1.for.cond.cleanup3_crit_edge.split.us63: ; preds = %for.cond5.preheader.us51, %middle.block
  %indvars.iv.next70 = add nuw nsw i64 %indvars.iv69, 1
  %exitcond74.not = icmp eq i64 %indvars.iv.next70, %wide.trip.count73
  br i1 %exitcond74.not, label %for.cond.cleanup, label %for.cond1.preheader.us, !llvm.loop !14

for.cond.cleanup:                                 ; preds = %for.cond1.for.cond.cleanup3_crit_edge.split.us63, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, %entry
  ret void
}

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="alderlake" "target-features"="+64bit,+adx,+aes,+avx,+avx2,+avxvnni,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+f16c,+fma,+fsgsbase,+fxsr,+gfni,+invpcid,+lzcnt,+mmx,+movbe,+movdir64b,+movdiri,+pclmul,+popcnt,+prfchw,+rdpid,+rdrnd,+rdseed,+sahf,+serialize,+sha,+shstk,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+vaes,+vpclmulqdq,+waitpkg,+x87,+xsave,+xsavec,+xsaveopt,+xsaves,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx10.1-256,-avx10.1-512,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512er,-avx512f,-avx512fp16,-avx512ifma,-avx512pf,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnniint16,-avxvnniint8,-cldemote,-clzero,-cmpccxadd,-enqcmd,-fma4,-hreset,-kl,-lwp,-mwaitx,-pconfig,-pku,-prefetchi,-prefetchwt1,-ptwrite,-raoint,-rdpru,-rtm,-sgx,-sha512,-sm3,-sm4,-sse4a,-tbm,-tsxldtrk,-uintr,-usermsr,-wbnoinvd,-widekl,-xop" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!5 = !{!6, !6, i64 0}
!6 = !{!"float", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !12}
!12 = !{!"llvm.loop.unroll.disable"}
!13 = distinct !{!13, !10}
!14 = distinct !{!14, !10}
!15 = distinct !{!15, !10, !16, !17}
!16 = !{!"llvm.loop.isvectorized", i32 1}
!17 = !{!"llvm.loop.unroll.runtime.disable"}
!18 = distinct !{!18, !10, !17, !16}
