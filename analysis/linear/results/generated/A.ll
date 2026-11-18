; ModuleID = 'A.c'
source_filename = "A.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @A(i32 noundef %m, i32 noundef %k, i32 noundef %n, ptr noalias nocapture noundef readonly %x, ptr noalias nocapture noundef readonly %w, ptr noalias nocapture noundef readonly %b, ptr noalias nocapture noundef %t, ptr noalias nocapture noundef %u, ptr noalias nocapture noundef writeonly %y) local_unnamed_addr #0 {
entry:
  %cmp105 = icmp sgt i32 %m, 0
  %cmp2103 = icmp sgt i32 %n, 0
  %or.cond = and i1 %cmp105, %cmp2103
  br i1 %or.cond, label %for.cond1.preheader.lr.ph.split.us, label %for.cond52.preheader

for.cond1.preheader.lr.ph.split.us:               ; preds = %entry
  %cmp6100 = icmp sgt i32 %k, 0
  %0 = zext nneg i32 %n to i64
  br i1 %cmp6100, label %for.cond1.preheader.us.us.preheader, label %for.cond1.preheader.us.preheader

for.cond1.preheader.us.preheader:                 ; preds = %for.cond1.preheader.lr.ph.split.us
  %1 = shl nuw nsw i64 %0, 2
  %wide.trip.count = zext nneg i32 %m to i64
  %xtraiter = and i64 %wide.trip.count, 7
  %2 = icmp ult i32 %m, 8
  br i1 %2, label %for.cond26.preheader.loopexit198.unr-lcssa, label %for.cond1.preheader.us.preheader.new

for.cond1.preheader.us.preheader.new:             ; preds = %for.cond1.preheader.us.preheader
  %unroll_iter = and i64 %wide.trip.count, 2147483640
  br label %for.cond1.preheader.us

for.cond1.preheader.us.us.preheader:              ; preds = %for.cond1.preheader.lr.ph.split.us
  %wide.trip.count147 = zext nneg i32 %m to i64
  %wide.trip.count140 = zext nneg i32 %n to i64
  %wide.trip.count134 = zext nneg i32 %k to i64
  %xtraiter199 = and i64 %wide.trip.count134, 7
  %3 = icmp ult i32 %k, 8
  %unroll_iter203 = and i64 %wide.trip.count134, 2147483640
  %lcmp.mod201.not = icmp eq i64 %xtraiter199, 0
  br label %for.cond1.preheader.us.us

for.cond1.preheader.us.us:                        ; preds = %for.cond1.preheader.us.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
  %indvars.iv142 = phi i64 [ 0, %for.cond1.preheader.us.us.preheader ], [ %indvars.iv.next143, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us ]
  %4 = mul nsw i64 %indvars.iv142, %0
  %5 = trunc i64 %indvars.iv142 to i32
  %6 = mul i32 %5, %k
  %7 = zext i32 %6 to i64
  %invariant.gep = getelementptr float, ptr %x, i64 %7
  %invariant.gep171 = getelementptr float, ptr %t, i64 %4
  br label %for.cond5.preheader.us.us.us

for.cond5.preheader.us.us.us:                     ; preds = %for.cond5.for.cond.cleanup7_crit_edge.us.us.us, %for.cond1.preheader.us.us
  %indvars.iv136 = phi i64 [ %indvars.iv.next137, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us ], [ 0, %for.cond1.preheader.us.us ]
  %invariant.gep169 = getelementptr float, ptr %w, i64 %indvars.iv136
  br i1 %3, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa, label %for.body8.us.us.us

for.body8.us.us.us:                               ; preds = %for.cond5.preheader.us.us.us, %for.body8.us.us.us
  %indvars.iv128 = phi i64 [ %indvars.iv.next129.7, %for.body8.us.us.us ], [ 0, %for.cond5.preheader.us.us.us ]
  %v.0101.us.us.us = phi float [ %add14.us.us.us.7, %for.body8.us.us.us ], [ 0.000000e+00, %for.cond5.preheader.us.us.us ]
  %niter204 = phi i64 [ %niter204.next.7, %for.body8.us.us.us ], [ 0, %for.cond5.preheader.us.us.us ]
  %gep = getelementptr float, ptr %invariant.gep, i64 %indvars.iv128
  %8 = load float, ptr %gep, align 4, !tbaa !5
  %9 = mul nsw i64 %indvars.iv128, %0
  %gep170 = getelementptr float, ptr %invariant.gep169, i64 %9
  %10 = load float, ptr %gep170, align 4, !tbaa !5
  %mul13.us.us.us = fmul float %8, %10
  %add14.us.us.us = fadd float %v.0101.us.us.us, %mul13.us.us.us
  %indvars.iv.next129 = or disjoint i64 %indvars.iv128, 1
  %gep.1 = getelementptr float, ptr %invariant.gep, i64 %indvars.iv.next129
  %11 = load float, ptr %gep.1, align 4, !tbaa !5
  %12 = mul nsw i64 %indvars.iv.next129, %0
  %gep170.1 = getelementptr float, ptr %invariant.gep169, i64 %12
  %13 = load float, ptr %gep170.1, align 4, !tbaa !5
  %mul13.us.us.us.1 = fmul float %11, %13
  %add14.us.us.us.1 = fadd float %add14.us.us.us, %mul13.us.us.us.1
  %indvars.iv.next129.1 = or disjoint i64 %indvars.iv128, 2
  %gep.2 = getelementptr float, ptr %invariant.gep, i64 %indvars.iv.next129.1
  %14 = load float, ptr %gep.2, align 4, !tbaa !5
  %15 = mul nsw i64 %indvars.iv.next129.1, %0
  %gep170.2 = getelementptr float, ptr %invariant.gep169, i64 %15
  %16 = load float, ptr %gep170.2, align 4, !tbaa !5
  %mul13.us.us.us.2 = fmul float %14, %16
  %add14.us.us.us.2 = fadd float %add14.us.us.us.1, %mul13.us.us.us.2
  %indvars.iv.next129.2 = or disjoint i64 %indvars.iv128, 3
  %gep.3 = getelementptr float, ptr %invariant.gep, i64 %indvars.iv.next129.2
  %17 = load float, ptr %gep.3, align 4, !tbaa !5
  %18 = mul nsw i64 %indvars.iv.next129.2, %0
  %gep170.3 = getelementptr float, ptr %invariant.gep169, i64 %18
  %19 = load float, ptr %gep170.3, align 4, !tbaa !5
  %mul13.us.us.us.3 = fmul float %17, %19
  %add14.us.us.us.3 = fadd float %add14.us.us.us.2, %mul13.us.us.us.3
  %indvars.iv.next129.3 = or disjoint i64 %indvars.iv128, 4
  %gep.4 = getelementptr float, ptr %invariant.gep, i64 %indvars.iv.next129.3
  %20 = load float, ptr %gep.4, align 4, !tbaa !5
  %21 = mul nsw i64 %indvars.iv.next129.3, %0
  %gep170.4 = getelementptr float, ptr %invariant.gep169, i64 %21
  %22 = load float, ptr %gep170.4, align 4, !tbaa !5
  %mul13.us.us.us.4 = fmul float %20, %22
  %add14.us.us.us.4 = fadd float %add14.us.us.us.3, %mul13.us.us.us.4
  %indvars.iv.next129.4 = or disjoint i64 %indvars.iv128, 5
  %gep.5 = getelementptr float, ptr %invariant.gep, i64 %indvars.iv.next129.4
  %23 = load float, ptr %gep.5, align 4, !tbaa !5
  %24 = mul nsw i64 %indvars.iv.next129.4, %0
  %gep170.5 = getelementptr float, ptr %invariant.gep169, i64 %24
  %25 = load float, ptr %gep170.5, align 4, !tbaa !5
  %mul13.us.us.us.5 = fmul float %23, %25
  %add14.us.us.us.5 = fadd float %add14.us.us.us.4, %mul13.us.us.us.5
  %indvars.iv.next129.5 = or disjoint i64 %indvars.iv128, 6
  %gep.6 = getelementptr float, ptr %invariant.gep, i64 %indvars.iv.next129.5
  %26 = load float, ptr %gep.6, align 4, !tbaa !5
  %27 = mul nsw i64 %indvars.iv.next129.5, %0
  %gep170.6 = getelementptr float, ptr %invariant.gep169, i64 %27
  %28 = load float, ptr %gep170.6, align 4, !tbaa !5
  %mul13.us.us.us.6 = fmul float %26, %28
  %add14.us.us.us.6 = fadd float %add14.us.us.us.5, %mul13.us.us.us.6
  %indvars.iv.next129.6 = or disjoint i64 %indvars.iv128, 7
  %gep.7 = getelementptr float, ptr %invariant.gep, i64 %indvars.iv.next129.6
  %29 = load float, ptr %gep.7, align 4, !tbaa !5
  %30 = mul nsw i64 %indvars.iv.next129.6, %0
  %gep170.7 = getelementptr float, ptr %invariant.gep169, i64 %30
  %31 = load float, ptr %gep170.7, align 4, !tbaa !5
  %mul13.us.us.us.7 = fmul float %29, %31
  %add14.us.us.us.7 = fadd float %add14.us.us.us.6, %mul13.us.us.us.7
  %indvars.iv.next129.7 = add nuw nsw i64 %indvars.iv128, 8
  %niter204.next.7 = add i64 %niter204, 8
  %niter204.ncmp.7 = icmp eq i64 %niter204.next.7, %unroll_iter203
  br i1 %niter204.ncmp.7, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa, label %for.body8.us.us.us, !llvm.loop !9

for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa: ; preds = %for.body8.us.us.us, %for.cond5.preheader.us.us.us
  %add14.us.us.us.lcssa.ph = phi float [ undef, %for.cond5.preheader.us.us.us ], [ %add14.us.us.us.7, %for.body8.us.us.us ]
  %indvars.iv128.unr = phi i64 [ 0, %for.cond5.preheader.us.us.us ], [ %indvars.iv.next129.7, %for.body8.us.us.us ]
  %v.0101.us.us.us.unr = phi float [ 0.000000e+00, %for.cond5.preheader.us.us.us ], [ %add14.us.us.us.7, %for.body8.us.us.us ]
  br i1 %lcmp.mod201.not, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us, label %for.body8.us.us.us.epil

for.body8.us.us.us.epil:                          ; preds = %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa, %for.body8.us.us.us.epil
  %indvars.iv128.epil = phi i64 [ %indvars.iv.next129.epil, %for.body8.us.us.us.epil ], [ %indvars.iv128.unr, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ]
  %v.0101.us.us.us.epil = phi float [ %add14.us.us.us.epil, %for.body8.us.us.us.epil ], [ %v.0101.us.us.us.unr, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ]
  %epil.iter200 = phi i64 [ %epil.iter200.next, %for.body8.us.us.us.epil ], [ 0, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ]
  %gep.epil = getelementptr float, ptr %invariant.gep, i64 %indvars.iv128.epil
  %32 = load float, ptr %gep.epil, align 4, !tbaa !5
  %33 = mul nsw i64 %indvars.iv128.epil, %0
  %gep170.epil = getelementptr float, ptr %invariant.gep169, i64 %33
  %34 = load float, ptr %gep170.epil, align 4, !tbaa !5
  %mul13.us.us.us.epil = fmul float %32, %34
  %add14.us.us.us.epil = fadd float %v.0101.us.us.us.epil, %mul13.us.us.us.epil
  %indvars.iv.next129.epil = add nuw nsw i64 %indvars.iv128.epil, 1
  %epil.iter200.next = add i64 %epil.iter200, 1
  %epil.iter200.cmp.not = icmp eq i64 %epil.iter200.next, %xtraiter199
  br i1 %epil.iter200.cmp.not, label %for.cond5.for.cond.cleanup7_crit_edge.us.us.us, label %for.body8.us.us.us.epil, !llvm.loop !11

for.cond5.for.cond.cleanup7_crit_edge.us.us.us:   ; preds = %for.body8.us.us.us.epil, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa
  %add14.us.us.us.lcssa = phi float [ %add14.us.us.us.lcssa.ph, %for.cond5.for.cond.cleanup7_crit_edge.us.us.us.unr-lcssa ], [ %add14.us.us.us.epil, %for.body8.us.us.us.epil ]
  %gep172 = getelementptr float, ptr %invariant.gep171, i64 %indvars.iv136
  store float %add14.us.us.us.lcssa, ptr %gep172, align 4, !tbaa !5
  %indvars.iv.next137 = add nuw nsw i64 %indvars.iv136, 1
  %exitcond141.not = icmp eq i64 %indvars.iv.next137, %wide.trip.count140
  br i1 %exitcond141.not, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, label %for.cond5.preheader.us.us.us, !llvm.loop !13

for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us: ; preds = %for.cond5.for.cond.cleanup7_crit_edge.us.us.us
  %indvars.iv.next143 = add nuw nsw i64 %indvars.iv142, 1
  %exitcond148.not = icmp eq i64 %indvars.iv.next143, %wide.trip.count147
  br i1 %exitcond148.not, label %for.cond26.preheader, label %for.cond1.preheader.us.us, !llvm.loop !14

for.cond1.preheader.us:                           ; preds = %for.cond1.preheader.us, %for.cond1.preheader.us.preheader.new
  %indvars.iv = phi i64 [ 0, %for.cond1.preheader.us.preheader.new ], [ %indvars.iv.next.7, %for.cond1.preheader.us ]
  %niter = phi i64 [ 0, %for.cond1.preheader.us.preheader.new ], [ %niter.next.7, %for.cond1.preheader.us ]
  %35 = trunc i64 %indvars.iv to i32
  %36 = mul i32 %35, %n
  %37 = zext i32 %36 to i64
  %38 = shl nuw nsw i64 %37, 2
  %scevgep = getelementptr i8, ptr %t, i64 %38
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep, i8 0, i64 %1, i1 false), !tbaa !5
  %39 = trunc i64 %indvars.iv to i32
  %40 = or disjoint i32 %39, 1
  %41 = mul i32 %40, %n
  %42 = zext i32 %41 to i64
  %43 = shl nuw nsw i64 %42, 2
  %scevgep.1 = getelementptr i8, ptr %t, i64 %43
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.1, i8 0, i64 %1, i1 false), !tbaa !5
  %44 = trunc i64 %indvars.iv to i32
  %45 = or disjoint i32 %44, 2
  %46 = mul i32 %45, %n
  %47 = zext i32 %46 to i64
  %48 = shl nuw nsw i64 %47, 2
  %scevgep.2 = getelementptr i8, ptr %t, i64 %48
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.2, i8 0, i64 %1, i1 false), !tbaa !5
  %49 = trunc i64 %indvars.iv to i32
  %50 = or disjoint i32 %49, 3
  %51 = mul i32 %50, %n
  %52 = zext i32 %51 to i64
  %53 = shl nuw nsw i64 %52, 2
  %scevgep.3 = getelementptr i8, ptr %t, i64 %53
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.3, i8 0, i64 %1, i1 false), !tbaa !5
  %54 = trunc i64 %indvars.iv to i32
  %55 = or disjoint i32 %54, 4
  %56 = mul i32 %55, %n
  %57 = zext i32 %56 to i64
  %58 = shl nuw nsw i64 %57, 2
  %scevgep.4 = getelementptr i8, ptr %t, i64 %58
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.4, i8 0, i64 %1, i1 false), !tbaa !5
  %59 = trunc i64 %indvars.iv to i32
  %60 = or disjoint i32 %59, 5
  %61 = mul i32 %60, %n
  %62 = zext i32 %61 to i64
  %63 = shl nuw nsw i64 %62, 2
  %scevgep.5 = getelementptr i8, ptr %t, i64 %63
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.5, i8 0, i64 %1, i1 false), !tbaa !5
  %64 = trunc i64 %indvars.iv to i32
  %65 = or disjoint i32 %64, 6
  %66 = mul i32 %65, %n
  %67 = zext i32 %66 to i64
  %68 = shl nuw nsw i64 %67, 2
  %scevgep.6 = getelementptr i8, ptr %t, i64 %68
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.6, i8 0, i64 %1, i1 false), !tbaa !5
  %69 = trunc i64 %indvars.iv to i32
  %70 = or disjoint i32 %69, 7
  %71 = mul i32 %70, %n
  %72 = zext i32 %71 to i64
  %73 = shl nuw nsw i64 %72, 2
  %scevgep.7 = getelementptr i8, ptr %t, i64 %73
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.7, i8 0, i64 %1, i1 false), !tbaa !5
  %indvars.iv.next.7 = add nuw nsw i64 %indvars.iv, 8
  %niter.next.7 = add i64 %niter, 8
  %niter.ncmp.7 = icmp eq i64 %niter.next.7, %unroll_iter
  br i1 %niter.ncmp.7, label %for.cond26.preheader.loopexit198.unr-lcssa, label %for.cond1.preheader.us, !llvm.loop !14

for.cond26.preheader.loopexit198.unr-lcssa:       ; preds = %for.cond1.preheader.us, %for.cond1.preheader.us.preheader
  %indvars.iv.unr = phi i64 [ 0, %for.cond1.preheader.us.preheader ], [ %indvars.iv.next.7, %for.cond1.preheader.us ]
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.cond26.preheader, label %for.cond1.preheader.us.epil

for.cond1.preheader.us.epil:                      ; preds = %for.cond26.preheader.loopexit198.unr-lcssa, %for.cond1.preheader.us.epil
  %indvars.iv.epil = phi i64 [ %indvars.iv.next.epil, %for.cond1.preheader.us.epil ], [ %indvars.iv.unr, %for.cond26.preheader.loopexit198.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.next, %for.cond1.preheader.us.epil ], [ 0, %for.cond26.preheader.loopexit198.unr-lcssa ]
  %74 = trunc i64 %indvars.iv.epil to i32
  %75 = mul i32 %74, %n
  %76 = zext i32 %75 to i64
  %77 = shl nuw nsw i64 %76, 2
  %scevgep.epil = getelementptr i8, ptr %t, i64 %77
  tail call void @llvm.memset.p0.i64(ptr align 4 %scevgep.epil, i8 0, i64 %1, i1 false), !tbaa !5
  %indvars.iv.next.epil = add nuw nsw i64 %indvars.iv.epil, 1
  %epil.iter.next = add i64 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i64 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %for.cond26.preheader, label %for.cond1.preheader.us.epil, !llvm.loop !15

for.cond26.preheader:                             ; preds = %for.cond26.preheader.loopexit198.unr-lcssa, %for.cond1.preheader.us.epil, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
  %cmp31116 = icmp sgt i32 %n, 0
  %or.cond173 = and i1 %cmp105, %cmp31116
  br i1 %or.cond173, label %for.cond30.preheader.us.preheader, label %for.cond52.preheader

for.cond30.preheader.us.preheader:                ; preds = %for.cond26.preheader
  %wide.trip.count159 = zext nneg i32 %m to i64
  %wide.trip.count153 = zext nneg i32 %n to i64
  %min.iters.check = icmp ult i32 %n, 32
  %n.vec = and i64 %wide.trip.count153, 2147483616
  %cmp.n = icmp eq i64 %n.vec, %wide.trip.count153
  br label %for.cond30.preheader.us

for.cond30.preheader.us:                          ; preds = %for.cond30.preheader.us.preheader, %for.cond30.for.cond.cleanup32_crit_edge.us
  %indvars.iv155 = phi i64 [ 0, %for.cond30.preheader.us.preheader ], [ %indvars.iv.next156, %for.cond30.for.cond.cleanup32_crit_edge.us ]
  %78 = trunc i64 %indvars.iv155 to i32
  %79 = mul i32 %78, %n
  %80 = zext i32 %79 to i64
  br i1 %min.iters.check, label %for.body33.us.preheader, label %vector.body

vector.body:                                      ; preds = %for.cond30.preheader.us, %vector.body
  %index = phi i64 [ %index.next, %vector.body ], [ 0, %for.cond30.preheader.us ]
  %81 = add nuw nsw i64 %index, %80
  %82 = getelementptr inbounds float, ptr %t, i64 %81
  %83 = getelementptr inbounds float, ptr %82, i64 8
  %84 = getelementptr inbounds float, ptr %82, i64 16
  %85 = getelementptr inbounds float, ptr %82, i64 24
  %wide.load = load <8 x float>, ptr %82, align 4, !tbaa !5
  %wide.load175 = load <8 x float>, ptr %83, align 4, !tbaa !5
  %wide.load176 = load <8 x float>, ptr %84, align 4, !tbaa !5
  %wide.load177 = load <8 x float>, ptr %85, align 4, !tbaa !5
  %86 = getelementptr inbounds float, ptr %b, i64 %index
  %87 = getelementptr inbounds float, ptr %86, i64 8
  %88 = getelementptr inbounds float, ptr %86, i64 16
  %89 = getelementptr inbounds float, ptr %86, i64 24
  %wide.load178 = load <8 x float>, ptr %86, align 4, !tbaa !5
  %wide.load179 = load <8 x float>, ptr %87, align 4, !tbaa !5
  %wide.load180 = load <8 x float>, ptr %88, align 4, !tbaa !5
  %wide.load181 = load <8 x float>, ptr %89, align 4, !tbaa !5
  %90 = fadd <8 x float> %wide.load, %wide.load178
  %91 = fadd <8 x float> %wide.load175, %wide.load179
  %92 = fadd <8 x float> %wide.load176, %wide.load180
  %93 = fadd <8 x float> %wide.load177, %wide.load181
  %94 = getelementptr inbounds float, ptr %u, i64 %81
  %95 = getelementptr inbounds float, ptr %94, i64 8
  %96 = getelementptr inbounds float, ptr %94, i64 16
  %97 = getelementptr inbounds float, ptr %94, i64 24
  store <8 x float> %90, ptr %94, align 4, !tbaa !5
  store <8 x float> %91, ptr %95, align 4, !tbaa !5
  store <8 x float> %92, ptr %96, align 4, !tbaa !5
  store <8 x float> %93, ptr %97, align 4, !tbaa !5
  %index.next = add nuw i64 %index, 32
  %98 = icmp eq i64 %index.next, %n.vec
  br i1 %98, label %middle.block, label %vector.body, !llvm.loop !16

middle.block:                                     ; preds = %vector.body
  br i1 %cmp.n, label %for.cond30.for.cond.cleanup32_crit_edge.us, label %for.body33.us.preheader

for.body33.us.preheader:                          ; preds = %for.cond30.preheader.us, %middle.block
  %indvars.iv149.ph = phi i64 [ 0, %for.cond30.preheader.us ], [ %n.vec, %middle.block ]
  br label %for.body33.us

for.body33.us:                                    ; preds = %for.body33.us.preheader, %for.body33.us
  %indvars.iv149 = phi i64 [ %indvars.iv.next150, %for.body33.us ], [ %indvars.iv149.ph, %for.body33.us.preheader ]
  %99 = add nuw nsw i64 %indvars.iv149, %80
  %arrayidx37.us = getelementptr inbounds float, ptr %t, i64 %99
  %100 = load float, ptr %arrayidx37.us, align 4, !tbaa !5
  %arrayidx39.us = getelementptr inbounds float, ptr %b, i64 %indvars.iv149
  %101 = load float, ptr %arrayidx39.us, align 4, !tbaa !5
  %add40.us = fadd float %100, %101
  %arrayidx44.us = getelementptr inbounds float, ptr %u, i64 %99
  store float %add40.us, ptr %arrayidx44.us, align 4, !tbaa !5
  %indvars.iv.next150 = add nuw nsw i64 %indvars.iv149, 1
  %exitcond154.not = icmp eq i64 %indvars.iv.next150, %wide.trip.count153
  br i1 %exitcond154.not, label %for.cond30.for.cond.cleanup32_crit_edge.us, label %for.body33.us, !llvm.loop !19

for.cond30.for.cond.cleanup32_crit_edge.us:       ; preds = %for.body33.us, %middle.block
  %indvars.iv.next156 = add nuw nsw i64 %indvars.iv155, 1
  %exitcond160.not = icmp eq i64 %indvars.iv.next156, %wide.trip.count159
  br i1 %exitcond160.not, label %for.cond52.preheader, label %for.cond30.preheader.us, !llvm.loop !20

for.cond52.preheader:                             ; preds = %for.cond30.for.cond.cleanup32_crit_edge.us, %entry, %for.cond26.preheader
  %mul53 = mul nsw i32 %n, %m
  %cmp54120 = icmp sgt i32 %mul53, 0
  br i1 %cmp54120, label %for.body56.preheader, label %for.cond.cleanup55

for.body56.preheader:                             ; preds = %for.cond52.preheader
  %wide.trip.count164 = zext nneg i32 %mul53 to i64
  %min.iters.check184 = icmp ult i32 %mul53, 32
  br i1 %min.iters.check184, label %for.body56.preheader197, label %vector.ph185

vector.ph185:                                     ; preds = %for.body56.preheader
  %n.vec187 = and i64 %wide.trip.count164, 2147483616
  br label %vector.body190

vector.body190:                                   ; preds = %vector.body190, %vector.ph185
  %index191 = phi i64 [ 0, %vector.ph185 ], [ %index.next196, %vector.body190 ]
  %102 = getelementptr inbounds float, ptr %u, i64 %index191
  %103 = getelementptr inbounds float, ptr %102, i64 8
  %104 = getelementptr inbounds float, ptr %102, i64 16
  %105 = getelementptr inbounds float, ptr %102, i64 24
  %wide.load192 = load <8 x float>, ptr %102, align 4, !tbaa !5
  %wide.load193 = load <8 x float>, ptr %103, align 4, !tbaa !5
  %wide.load194 = load <8 x float>, ptr %104, align 4, !tbaa !5
  %wide.load195 = load <8 x float>, ptr %105, align 4, !tbaa !5
  %106 = fcmp ogt <8 x float> %wide.load192, zeroinitializer
  %107 = fcmp ogt <8 x float> %wide.load193, zeroinitializer
  %108 = fcmp ogt <8 x float> %wide.load194, zeroinitializer
  %109 = fcmp ogt <8 x float> %wide.load195, zeroinitializer
  %110 = select <8 x i1> %106, <8 x float> %wide.load192, <8 x float> zeroinitializer
  %111 = select <8 x i1> %107, <8 x float> %wide.load193, <8 x float> zeroinitializer
  %112 = select <8 x i1> %108, <8 x float> %wide.load194, <8 x float> zeroinitializer
  %113 = select <8 x i1> %109, <8 x float> %wide.load195, <8 x float> zeroinitializer
  %114 = getelementptr inbounds float, ptr %y, i64 %index191
  %115 = getelementptr inbounds float, ptr %114, i64 8
  %116 = getelementptr inbounds float, ptr %114, i64 16
  %117 = getelementptr inbounds float, ptr %114, i64 24
  store <8 x float> %110, ptr %114, align 4, !tbaa !5
  store <8 x float> %111, ptr %115, align 4, !tbaa !5
  store <8 x float> %112, ptr %116, align 4, !tbaa !5
  store <8 x float> %113, ptr %117, align 4, !tbaa !5
  %index.next196 = add nuw i64 %index191, 32
  %118 = icmp eq i64 %index.next196, %n.vec187
  br i1 %118, label %middle.block182, label %vector.body190, !llvm.loop !21

middle.block182:                                  ; preds = %vector.body190
  %cmp.n189 = icmp eq i64 %n.vec187, %wide.trip.count164
  br i1 %cmp.n189, label %for.cond.cleanup55, label %for.body56.preheader197

for.body56.preheader197:                          ; preds = %for.body56.preheader, %middle.block182
  %indvars.iv161.ph = phi i64 [ 0, %for.body56.preheader ], [ %n.vec187, %middle.block182 ]
  br label %for.body56

for.cond.cleanup55:                               ; preds = %for.body56, %middle.block182, %for.cond52.preheader
  ret void

for.body56:                                       ; preds = %for.body56.preheader197, %for.body56
  %indvars.iv161 = phi i64 [ %indvars.iv.next162, %for.body56 ], [ %indvars.iv161.ph, %for.body56.preheader197 ]
  %arrayidx58 = getelementptr inbounds float, ptr %u, i64 %indvars.iv161
  %119 = load float, ptr %arrayidx58, align 4, !tbaa !5
  %cmp59 = fcmp ogt float %119, 0.000000e+00
  %cond = select i1 %cmp59, float %119, float 0.000000e+00
  %arrayidx63 = getelementptr inbounds float, ptr %y, i64 %indvars.iv161
  store float %cond, ptr %arrayidx63, align 4, !tbaa !5
  %indvars.iv.next162 = add nuw nsw i64 %indvars.iv161, 1
  %exitcond165.not = icmp eq i64 %indvars.iv.next162, %wide.trip.count164
  br i1 %exitcond165.not, label %for.cond.cleanup55, label %for.body56, !llvm.loop !22
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #1

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="alderlake" "target-features"="+64bit,+adx,+aes,+avx,+avx2,+avxvnni,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+f16c,+fma,+fsgsbase,+fxsr,+gfni,+invpcid,+lzcnt,+mmx,+movbe,+movdir64b,+movdiri,+pclmul,+popcnt,+prfchw,+rdpid,+rdrnd,+rdseed,+sahf,+serialize,+sha,+shstk,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+vaes,+vpclmulqdq,+waitpkg,+x87,+xsave,+xsavec,+xsaveopt,+xsaves,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx10.1-256,-avx10.1-512,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512er,-avx512f,-avx512fp16,-avx512ifma,-avx512pf,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnniint16,-avxvnniint8,-cldemote,-clzero,-cmpccxadd,-enqcmd,-fma4,-hreset,-kl,-lwp,-mwaitx,-pconfig,-pku,-prefetchi,-prefetchwt1,-ptwrite,-raoint,-rdpru,-rtm,-sgx,-sha512,-sm3,-sm4,-sse4a,-tbm,-tsxldtrk,-uintr,-usermsr,-wbnoinvd,-widekl,-xop" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: write) }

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
!15 = distinct !{!15, !12}
!16 = distinct !{!16, !10, !17, !18}
!17 = !{!"llvm.loop.isvectorized", i32 1}
!18 = !{!"llvm.loop.unroll.runtime.disable"}
!19 = distinct !{!19, !10, !18, !17}
!20 = distinct !{!20, !10}
!21 = distinct !{!21, !10, !17, !18}
!22 = distinct !{!22, !10, !18, !17}
