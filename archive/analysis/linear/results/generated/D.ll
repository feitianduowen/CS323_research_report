; ModuleID = 'D.c'
source_filename = "D.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @D(i32 noundef %m, i32 noundef %k, i32 noundef %n, ptr noalias nocapture noundef readonly %x, ptr noalias nocapture noundef readonly %w, ptr noalias nocapture noundef readonly %b, ptr noalias nocapture noundef readnone %t, ptr noalias nocapture noundef readnone %u, ptr noalias nocapture noundef writeonly %y) local_unnamed_addr #0 {
entry:
  %acc = alloca [8 x [32 x float]], align 16
  %cmp239 = icmp sgt i32 %m, 0
  %cmp2167 = icmp sgt i32 %n, 0
  %or.cond = and i1 %cmp239, %cmp2167
  br i1 %or.cond, label %for.cond1.preheader.lr.ph.split.us, label %for.cond.cleanup

for.cond1.preheader.lr.ph.split.us:               ; preds = %entry
  %cmp15147 = icmp sgt i32 %k, 0
  %0 = zext nneg i32 %n to i64
  br i1 %cmp15147, label %for.cond1.preheader.us.us.preheader, label %for.cond1.preheader.us.preheader

for.cond1.preheader.us.preheader:                 ; preds = %for.cond1.preheader.lr.ph.split.us
  %1 = zext nneg i32 %m to i64
  br label %for.cond1.preheader.us

for.cond1.preheader.us.us.preheader:              ; preds = %for.cond1.preheader.lr.ph.split.us
  %2 = zext nneg i32 %k to i64
  %3 = zext nneg i32 %m to i64
  br label %for.cond1.preheader.us.us

for.cond1.preheader.us.us:                        ; preds = %for.cond1.preheader.us.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
  %indvars.iv345 = phi i64 [ 0, %for.cond1.preheader.us.us.preheader ], [ %indvars.iv.next346, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us ]
  %4 = sub nsw i64 %3, %indvars.iv345
  %cmp19138.us.us = icmp sgt i64 %4, 0
  br i1 %cmp19138.us.us, label %for.body4.us.us.us.us.preheader, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us

for.body4.us.us.us.us.preheader:                  ; preds = %for.cond1.preheader.us.us
  %5 = trunc i64 %4 to i32
  %cond.us.us = tail call i32 @llvm.smin.i32(i32 %5, i32 8)
  %6 = sext i32 %cond.us.us to i64
  br label %for.body4.us.us.us.us

for.body4.us.us.us.us:                            ; preds = %for.body4.us.us.us.us.preheader, %for.cond.cleanup56.us.us.us.us
  %indvar362 = phi i32 [ 0, %for.body4.us.us.us.us.preheader ], [ %indvar.next363, %for.cond.cleanup56.us.us.us.us ]
  %jj.0168.us.us.us.us = phi i32 [ 0, %for.body4.us.us.us.us.preheader ], [ %add88.us.us.us.us, %for.cond.cleanup56.us.us.us.us ]
  %7 = shl i32 %indvar362, 5
  %8 = sub i32 %n, %7
  %smin384 = tail call i32 @llvm.smin.i32(i32 %8, i32 32)
  %9 = tail call i32 @llvm.umax.i32(i32 %smin384, i32 1)
  %umax385 = zext i32 %9 to i64
  %10 = shl i32 %indvar362, 5
  %11 = sub i32 %n, %10
  %smin364 = tail call i32 @llvm.smin.i32(i32 %11, i32 32)
  %12 = tail call i32 @llvm.umax.i32(i32 %smin364, i32 1)
  %umax = zext i32 %12 to i64
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %acc) #4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1024) %acc, i8 0, i64 1024, i1 false)
  %sub7.us.us.us.us = sub i32 %n, %jj.0168.us.us.us.us
  %cond13.us.us.us.us = tail call i32 @llvm.smin.i32(i32 %sub7.us.us.us.us, i32 32)
  %cmp28134.us.us.us.us = icmp sgt i32 %sub7.us.us.us.us, 0
  br i1 %cmp28134.us.us.us.us, label %for.cond18.preheader.us.us.us.us.us.us.preheader, label %for.cond.cleanup56.us.us.us.us

for.cond18.preheader.us.us.us.us.us.us.preheader: ; preds = %for.body4.us.us.us.us
  %13 = zext nneg i32 %cond13.us.us.us.us to i64
  %14 = sext i32 %jj.0168.us.us.us.us to i64
  %invariant.gep354 = getelementptr float, ptr %w, i64 %14
  %min.iters.check388 = icmp ult i32 %smin384, 32
  %n.vec391 = and i64 %umax385, 4294967264
  %cmp.n393 = icmp eq i64 %n.vec391, %umax385
  br label %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader

for.cond.cleanup56.us.us.us.us:                   ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, %for.body4.us.us.us.us, %for.cond59.preheader.lr.ph.us.us.us.us
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %acc) #4
  %add88.us.us.us.us = add i32 %jj.0168.us.us.us.us, 32
  %cmp2.us.us.us.us = icmp slt i32 %add88.us.us.us.us, %n
  %indvar.next363 = add i32 %indvar362, 1
  br i1 %cmp2.us.us.us.us, label %for.body4.us.us.us.us, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, !llvm.loop !5

for.cond22.preheader.us.us.us.us.us.us.us.us.preheader: ; preds = %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us, %for.cond18.preheader.us.us.us.us.us.us.preheader
  %indvars.iv321 = phi i64 [ 0, %for.cond18.preheader.us.us.us.us.us.us.preheader ], [ %indvars.iv.next322, %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us ]
  %indvars.iv.next322 = add i64 %indvars.iv321, 32
  %invariant.umin = tail call i64 @llvm.umin.i64(i64 %2, i64 %indvars.iv.next322)
  br label %for.cond22.preheader.us.us.us.us.us.us.us.us

for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us: ; preds = %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
  %cmp15.us.us.us.us.us.us = icmp ult i64 %indvars.iv.next322, %2
  br i1 %cmp15.us.us.us.us.us.us, label %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader, label %for.cond59.preheader.lr.ph.us.us.us.us, !llvm.loop !7

for.cond22.preheader.us.us.us.us.us.us.us.us:     ; preds = %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader, %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
  %indvars.iv329 = phi i64 [ 0, %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader ], [ %indvars.iv.next330, %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us ]
  %15 = add nuw nsw i64 %indvars.iv329, %indvars.iv345
  %16 = mul nsw i64 %15, %2
  %invariant.gep352 = getelementptr float, ptr %x, i64 %16
  br label %for.cond27.preheader.us.us.us.us.us.us.us.us.us

for.cond27.preheader.us.us.us.us.us.us.us.us.us:  ; preds = %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, %for.cond22.preheader.us.us.us.us.us.us.us.us
  %indvars.iv323 = phi i64 [ %indvars.iv.next324, %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us ], [ %indvars.iv321, %for.cond22.preheader.us.us.us.us.us.us.us.us ]
  %gep353 = getelementptr float, ptr %invariant.gep352, i64 %indvars.iv323
  %17 = load float, ptr %gep353, align 4, !tbaa !8
  %18 = mul nsw i64 %indvars.iv323, %0
  %gep355 = getelementptr float, ptr %invariant.gep354, i64 %18
  br i1 %min.iters.check388, label %for.body30.us.us.us.us.us.us.us.us.us.preheader, label %vector.ph389

vector.ph389:                                     ; preds = %for.cond27.preheader.us.us.us.us.us.us.us.us.us
  %broadcast.splatinsert = insertelement <8 x float> poison, float %17, i64 0
  %broadcast.splat = shufflevector <8 x float> %broadcast.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  br label %vector.body394

vector.body394:                                   ; preds = %vector.body394, %vector.ph389
  %index395 = phi i64 [ 0, %vector.ph389 ], [ %index.next404, %vector.body394 ]
  %19 = getelementptr float, ptr %gep355, i64 %index395
  %20 = getelementptr float, ptr %19, i64 8
  %21 = getelementptr float, ptr %19, i64 16
  %22 = getelementptr float, ptr %19, i64 24
  %wide.load396 = load <8 x float>, ptr %19, align 4, !tbaa !8
  %wide.load397 = load <8 x float>, ptr %20, align 4, !tbaa !8
  %wide.load398 = load <8 x float>, ptr %21, align 4, !tbaa !8
  %wide.load399 = load <8 x float>, ptr %22, align 4, !tbaa !8
  %23 = fmul <8 x float> %broadcast.splat, %wide.load396
  %24 = fmul <8 x float> %broadcast.splat, %wide.load397
  %25 = fmul <8 x float> %broadcast.splat, %wide.load398
  %26 = fmul <8 x float> %broadcast.splat, %wide.load399
  %27 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv329, i64 %index395
  %28 = getelementptr inbounds float, ptr %27, i64 8
  %29 = getelementptr inbounds float, ptr %27, i64 16
  %30 = getelementptr inbounds float, ptr %27, i64 24
  %wide.load400 = load <8 x float>, ptr %27, align 16, !tbaa !8
  %wide.load401 = load <8 x float>, ptr %28, align 16, !tbaa !8
  %wide.load402 = load <8 x float>, ptr %29, align 16, !tbaa !8
  %wide.load403 = load <8 x float>, ptr %30, align 16, !tbaa !8
  %31 = fadd <8 x float> %wide.load400, %23
  %32 = fadd <8 x float> %wide.load401, %24
  %33 = fadd <8 x float> %wide.load402, %25
  %34 = fadd <8 x float> %wide.load403, %26
  store <8 x float> %31, ptr %27, align 16, !tbaa !8
  store <8 x float> %32, ptr %28, align 16, !tbaa !8
  store <8 x float> %33, ptr %29, align 16, !tbaa !8
  store <8 x float> %34, ptr %30, align 16, !tbaa !8
  %index.next404 = add nuw i64 %index395, 32
  %35 = icmp eq i64 %index.next404, %n.vec391
  br i1 %35, label %middle.block386, label %vector.body394, !llvm.loop !12

middle.block386:                                  ; preds = %vector.body394
  br i1 %cmp.n393, label %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, label %for.body30.us.us.us.us.us.us.us.us.us.preheader

for.body30.us.us.us.us.us.us.us.us.us.preheader:  ; preds = %for.cond27.preheader.us.us.us.us.us.us.us.us.us, %middle.block386
  %indvars.iv317.ph = phi i64 [ 0, %for.cond27.preheader.us.us.us.us.us.us.us.us.us ], [ %n.vec391, %middle.block386 ]
  br label %for.body30.us.us.us.us.us.us.us.us.us

for.body30.us.us.us.us.us.us.us.us.us:            ; preds = %for.body30.us.us.us.us.us.us.us.us.us.preheader, %for.body30.us.us.us.us.us.us.us.us.us
  %indvars.iv317 = phi i64 [ %indvars.iv.next318, %for.body30.us.us.us.us.us.us.us.us.us ], [ %indvars.iv317.ph, %for.body30.us.us.us.us.us.us.us.us.us.preheader ]
  %arrayidx37.us.us.us.us.us.us.us.us.us = getelementptr float, ptr %gep355, i64 %indvars.iv317
  %36 = load float, ptr %arrayidx37.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %mul38.us.us.us.us.us.us.us.us.us = fmul float %17, %36
  %arrayidx42.us.us.us.us.us.us.us.us.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv329, i64 %indvars.iv317
  %37 = load float, ptr %arrayidx42.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %add43.us.us.us.us.us.us.us.us.us = fadd float %37, %mul38.us.us.us.us.us.us.us.us.us
  store float %add43.us.us.us.us.us.us.us.us.us, ptr %arrayidx42.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %indvars.iv.next318 = add nuw nsw i64 %indvars.iv317, 1
  %cmp28.us.us.us.us.us.us.us.us.us = icmp ult i64 %indvars.iv.next318, %13
  br i1 %cmp28.us.us.us.us.us.us.us.us.us, label %for.body30.us.us.us.us.us.us.us.us.us, label %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, !llvm.loop !15

for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us: ; preds = %for.body30.us.us.us.us.us.us.us.us.us, %middle.block386
  %indvars.iv.next324 = add nuw nsw i64 %indvars.iv323, 1
  %38 = icmp ult i64 %indvars.iv.next324, %invariant.umin
  br i1 %38, label %for.cond27.preheader.us.us.us.us.us.us.us.us.us, label %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us, !llvm.loop !16

for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us: ; preds = %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us
  %indvars.iv.next330 = add nuw nsw i64 %indvars.iv329, 1
  %cmp19.us.us.us.us.us.us.us.us = icmp slt i64 %indvars.iv.next330, %6
  br i1 %cmp19.us.us.us.us.us.us.us.us, label %for.cond22.preheader.us.us.us.us.us.us.us.us, label %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us, !llvm.loop !17

for.cond59.preheader.lr.ph.us.us.us.us:           ; preds = %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us
  br i1 %cmp28134.us.us.us.us, label %for.cond59.preheader.us.us.us.us.us.preheader, label %for.cond.cleanup56.us.us.us.us

for.cond59.preheader.us.us.us.us.us.preheader:    ; preds = %for.cond59.preheader.lr.ph.us.us.us.us
  %39 = sext i32 %jj.0168.us.us.us.us to i64
  %40 = zext nneg i32 %cond13.us.us.us.us to i64
  %min.iters.check367 = icmp ult i32 %smin364, 32
  %n.vec370 = and i64 %umax, 4294967264
  %cmp.n372 = icmp eq i64 %n.vec370, %umax
  br label %for.cond59.preheader.us.us.us.us.us

for.cond59.preheader.us.us.us.us.us:              ; preds = %for.cond59.preheader.us.us.us.us.us.preheader, %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us
  %indvars.iv340 = phi i64 [ 0, %for.cond59.preheader.us.us.us.us.us.preheader ], [ %indvars.iv.next341, %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us ]
  %41 = add nuw nsw i64 %indvars.iv340, %indvars.iv345
  %42 = mul nsw i64 %41, %0
  %invariant.gep356 = getelementptr float, ptr %y, i64 %42
  br i1 %min.iters.check367, label %for.body62.us.us.us.us.us.preheader, label %vector.body373

vector.body373:                                   ; preds = %for.cond59.preheader.us.us.us.us.us, %vector.body373
  %index374 = phi i64 [ %index.next383, %vector.body373 ], [ 0, %for.cond59.preheader.us.us.us.us.us ]
  %43 = add nuw nsw i64 %index374, %39
  %44 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv340, i64 %index374
  %45 = getelementptr inbounds float, ptr %44, i64 8
  %46 = getelementptr inbounds float, ptr %44, i64 16
  %47 = getelementptr inbounds float, ptr %44, i64 24
  %wide.load375 = load <8 x float>, ptr %44, align 16, !tbaa !8
  %wide.load376 = load <8 x float>, ptr %45, align 16, !tbaa !8
  %wide.load377 = load <8 x float>, ptr %46, align 16, !tbaa !8
  %wide.load378 = load <8 x float>, ptr %47, align 16, !tbaa !8
  %48 = getelementptr inbounds float, ptr %b, i64 %43
  %49 = getelementptr inbounds float, ptr %48, i64 8
  %50 = getelementptr inbounds float, ptr %48, i64 16
  %51 = getelementptr inbounds float, ptr %48, i64 24
  %wide.load379 = load <8 x float>, ptr %48, align 4, !tbaa !8
  %wide.load380 = load <8 x float>, ptr %49, align 4, !tbaa !8
  %wide.load381 = load <8 x float>, ptr %50, align 4, !tbaa !8
  %wide.load382 = load <8 x float>, ptr %51, align 4, !tbaa !8
  %52 = fadd <8 x float> %wide.load375, %wide.load379
  %53 = fadd <8 x float> %wide.load376, %wide.load380
  %54 = fadd <8 x float> %wide.load377, %wide.load381
  %55 = fadd <8 x float> %wide.load378, %wide.load382
  %56 = fcmp ogt <8 x float> %52, zeroinitializer
  %57 = fcmp ogt <8 x float> %53, zeroinitializer
  %58 = fcmp ogt <8 x float> %54, zeroinitializer
  %59 = fcmp ogt <8 x float> %55, zeroinitializer
  %60 = select <8 x i1> %56, <8 x float> %52, <8 x float> zeroinitializer
  %61 = select <8 x i1> %57, <8 x float> %53, <8 x float> zeroinitializer
  %62 = select <8 x i1> %58, <8 x float> %54, <8 x float> zeroinitializer
  %63 = select <8 x i1> %59, <8 x float> %55, <8 x float> zeroinitializer
  %64 = getelementptr float, ptr %invariant.gep356, i64 %43
  %65 = getelementptr float, ptr %64, i64 8
  %66 = getelementptr float, ptr %64, i64 16
  %67 = getelementptr float, ptr %64, i64 24
  store <8 x float> %60, ptr %64, align 4, !tbaa !8
  store <8 x float> %61, ptr %65, align 4, !tbaa !8
  store <8 x float> %62, ptr %66, align 4, !tbaa !8
  store <8 x float> %63, ptr %67, align 4, !tbaa !8
  %index.next383 = add nuw i64 %index374, 32
  %68 = icmp eq i64 %index.next383, %n.vec370
  br i1 %68, label %middle.block365, label %vector.body373, !llvm.loop !18

middle.block365:                                  ; preds = %vector.body373
  br i1 %cmp.n372, label %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, label %for.body62.us.us.us.us.us.preheader

for.body62.us.us.us.us.us.preheader:              ; preds = %for.cond59.preheader.us.us.us.us.us, %middle.block365
  %indvars.iv335.ph = phi i64 [ 0, %for.cond59.preheader.us.us.us.us.us ], [ %n.vec370, %middle.block365 ]
  br label %for.body62.us.us.us.us.us

for.body62.us.us.us.us.us:                        ; preds = %for.body62.us.us.us.us.us.preheader, %for.body62.us.us.us.us.us
  %indvars.iv335 = phi i64 [ %indvars.iv.next336, %for.body62.us.us.us.us.us ], [ %indvars.iv335.ph, %for.body62.us.us.us.us.us.preheader ]
  %69 = add nuw nsw i64 %indvars.iv335, %39
  %arrayidx70.us.us.us.us.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv340, i64 %indvars.iv335
  %70 = load float, ptr %arrayidx70.us.us.us.us.us, align 4, !tbaa !8
  %arrayidx72.us.us.us.us.us = getelementptr inbounds float, ptr %b, i64 %69
  %71 = load float, ptr %arrayidx72.us.us.us.us.us, align 4, !tbaa !8
  %add73.us.us.us.us.us = fadd float %70, %71
  %cmp74.us.us.us.us.us = fcmp ogt float %add73.us.us.us.us.us, 0.000000e+00
  %cond78.us.us.us.us.us = select i1 %cmp74.us.us.us.us.us, float %add73.us.us.us.us.us, float 0.000000e+00
  %gep357 = getelementptr float, ptr %invariant.gep356, i64 %69
  store float %cond78.us.us.us.us.us, ptr %gep357, align 4, !tbaa !8
  %indvars.iv.next336 = add nuw nsw i64 %indvars.iv335, 1
  %cmp60.us.us.us.us.us = icmp ult i64 %indvars.iv.next336, %40
  br i1 %cmp60.us.us.us.us.us, label %for.body62.us.us.us.us.us, label %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, !llvm.loop !19

for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us: ; preds = %for.body62.us.us.us.us.us, %middle.block365
  %indvars.iv.next341 = add nuw nsw i64 %indvars.iv340, 1
  %cmp55.us.us.us.us.us = icmp slt i64 %indvars.iv.next341, %6
  br i1 %cmp55.us.us.us.us.us, label %for.cond59.preheader.us.us.us.us.us, label %for.cond.cleanup56.us.us.us.us, !llvm.loop !20

for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us: ; preds = %for.cond.cleanup56.us.us.us.us, %for.cond1.preheader.us.us
  %indvars.iv.next346 = add nuw nsw i64 %indvars.iv345, 8
  %cmp.us.us = icmp ult i64 %indvars.iv.next346, %3
  br i1 %cmp.us.us, label %for.cond1.preheader.us.us, label %for.cond.cleanup, !llvm.loop !21

for.cond1.preheader.us:                           ; preds = %for.cond1.preheader.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us250
  %indvars.iv313 = phi i64 [ 0, %for.cond1.preheader.us.preheader ], [ %indvars.iv.next314, %for.cond1.for.cond.cleanup3_crit_edge.split.us250 ]
  %72 = sub nsw i64 %1, %indvars.iv313
  %cmp55165.us = icmp sgt i64 %72, 0
  br i1 %cmp55165.us, label %for.body4.us198.us.preheader, label %for.cond1.for.cond.cleanup3_crit_edge.split.us250

for.body4.us198.us.preheader:                     ; preds = %for.cond1.preheader.us
  %73 = trunc i64 %72 to i32
  %74 = trunc i64 %indvars.iv313 to i32
  %75 = mul i32 %74, %n
  %76 = zext i32 %75 to i64
  %invariant.gep = getelementptr float, ptr %y, i64 %76
  %cmp55.us.us237.us = icmp sgt i32 %73, 1
  %77 = trunc i64 %indvars.iv313 to i32
  %78 = or disjoint i32 %77, 1
  %79 = mul i32 %78, %n
  %80 = zext i32 %79 to i64
  %invariant.gep.1 = getelementptr float, ptr %y, i64 %80
  %cmp55.us.us237.us.1.not = icmp eq i32 %73, 2
  %81 = trunc i64 %indvars.iv313 to i32
  %82 = or disjoint i32 %81, 2
  %83 = mul i32 %82, %n
  %84 = zext i32 %83 to i64
  %invariant.gep.2 = getelementptr float, ptr %y, i64 %84
  %cmp55.us.us237.us.2 = icmp sgt i32 %73, 3
  %85 = trunc i64 %indvars.iv313 to i32
  %86 = or disjoint i32 %85, 3
  %87 = mul i32 %86, %n
  %88 = zext i32 %87 to i64
  %invariant.gep.3 = getelementptr float, ptr %y, i64 %88
  %cmp55.us.us237.us.3.not = icmp eq i32 %73, 4
  %89 = trunc i64 %indvars.iv313 to i32
  %90 = or disjoint i32 %89, 4
  %91 = mul i32 %90, %n
  %92 = zext i32 %91 to i64
  %invariant.gep.4 = getelementptr float, ptr %y, i64 %92
  %cmp55.us.us237.us.4 = icmp sgt i32 %73, 5
  %93 = trunc i64 %indvars.iv313 to i32
  %94 = or disjoint i32 %93, 5
  %95 = mul i32 %94, %n
  %96 = zext i32 %95 to i64
  %invariant.gep.5 = getelementptr float, ptr %y, i64 %96
  %cmp55.us.us237.us.5.not = icmp eq i32 %73, 6
  %97 = trunc i64 %indvars.iv313 to i32
  %98 = or disjoint i32 %97, 6
  %99 = mul i32 %98, %n
  %100 = zext i32 %99 to i64
  %invariant.gep.6 = getelementptr float, ptr %y, i64 %100
  %cmp55.us.us237.us.6 = icmp sgt i32 %73, 7
  %101 = trunc i64 %indvars.iv313 to i32
  %102 = or disjoint i32 %101, 7
  %103 = mul i32 %102, %n
  %104 = zext i32 %103 to i64
  %invariant.gep.7 = getelementptr float, ptr %y, i64 %104
  br label %for.body4.us198.us

for.cond1.for.cond.cleanup3_crit_edge.split.us250: ; preds = %for.cond54.for.cond.cleanup56_crit_edge.us213.us, %for.cond1.preheader.us
  %indvars.iv.next314 = add nuw nsw i64 %indvars.iv313, 8
  %cmp.us = icmp ult i64 %indvars.iv.next314, %1
  br i1 %cmp.us, label %for.cond1.preheader.us, label %for.cond.cleanup, !llvm.loop !21

for.body4.us198.us:                               ; preds = %for.body4.us198.us.preheader, %for.cond54.for.cond.cleanup56_crit_edge.us213.us
  %indvar = phi i32 [ 0, %for.body4.us198.us.preheader ], [ %indvar.next, %for.cond54.for.cond.cleanup56_crit_edge.us213.us ]
  %indvars.iv309 = phi i64 [ 0, %for.body4.us198.us.preheader ], [ %indvars.iv.next310, %for.cond54.for.cond.cleanup56_crit_edge.us213.us ]
  %105 = shl i32 %indvar, 5
  %106 = sub i32 %n, %105
  %107 = tail call i32 @llvm.smin.i32(i32 %106, i32 32)
  %108 = tail call i32 @llvm.smax.i32(i32 %107, i32 1)
  %smax = zext nneg i32 %108 to i64
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %acc) #4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1024) %acc, i8 0, i64 1024, i1 false)
  %109 = sub nsw i64 %0, %indvars.iv309
  %cmp60163.us210.us = icmp sgt i64 %109, 0
  br i1 %cmp60163.us210.us, label %for.cond59.preheader.us.us215.us.preheader, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us

for.cond59.preheader.us.us215.us.preheader:       ; preds = %for.body4.us198.us
  %110 = trunc i64 %109 to i32
  %cond13.us201.us = tail call i32 @llvm.smin.i32(i32 %110, i32 32)
  %111 = sext i32 %cond13.us201.us to i64
  %min.iters.check = icmp slt i32 %106, 8
  br i1 %min.iters.check, label %for.body62.us.us220.us.preheader, label %vector.ph

for.cond54.for.cond.cleanup56_crit_edge.us213.us: ; preds = %middle.block.7, %for.body62.us.us220.us.7, %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us, %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.1, %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.2, %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.3, %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.4, %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.5, %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.6, %for.body4.us198.us
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %acc) #4
  %indvars.iv.next310 = add nuw nsw i64 %indvars.iv309, 32
  %cmp2.us204.us = icmp ult i64 %indvars.iv.next310, %0
  %indvar.next = add i32 %indvar, 1
  br i1 %cmp2.us204.us, label %for.body4.us198.us, label %for.cond1.for.cond.cleanup3_crit_edge.split.us250, !llvm.loop !5

vector.ph:                                        ; preds = %for.cond59.preheader.us.us215.us.preheader
  %n.vec = and i64 %smax, 56
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %112 = add nuw nsw i64 %index, %indvars.iv309
  %113 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 0, i64 %index
  %wide.load = load <8 x float>, ptr %113, align 16, !tbaa !8
  %114 = getelementptr inbounds float, ptr %b, i64 %112
  %wide.load361 = load <8 x float>, ptr %114, align 4, !tbaa !8
  %115 = fadd <8 x float> %wide.load, %wide.load361
  %116 = fcmp ogt <8 x float> %115, zeroinitializer
  %117 = select <8 x i1> %116, <8 x float> %115, <8 x float> zeroinitializer
  %118 = getelementptr float, ptr %invariant.gep, i64 %112
  store <8 x float> %117, ptr %118, align 4, !tbaa !8
  %index.next = add nuw i64 %index, 8
  %119 = icmp eq i64 %index.next, %n.vec
  br i1 %119, label %middle.block, label %vector.body, !llvm.loop !22

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %n.vec, %smax
  br i1 %cmp.n, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us, label %for.body62.us.us220.us.preheader

for.body62.us.us220.us.preheader:                 ; preds = %for.cond59.preheader.us.us215.us.preheader, %middle.block
  %indvars.iv.ph = phi i64 [ 0, %for.cond59.preheader.us.us215.us.preheader ], [ %n.vec, %middle.block ]
  br label %for.body62.us.us220.us

for.body62.us.us220.us:                           ; preds = %for.body62.us.us220.us.preheader, %for.body62.us.us220.us
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body62.us.us220.us ], [ %indvars.iv.ph, %for.body62.us.us220.us.preheader ]
  %120 = add nuw nsw i64 %indvars.iv, %indvars.iv309
  %arrayidx70.us.us225.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 0, i64 %indvars.iv
  %121 = load float, ptr %arrayidx70.us.us225.us, align 4, !tbaa !8
  %arrayidx72.us.us227.us = getelementptr inbounds float, ptr %b, i64 %120
  %122 = load float, ptr %arrayidx72.us.us227.us, align 4, !tbaa !8
  %add73.us.us228.us = fadd float %121, %122
  %cmp74.us.us229.us = fcmp ogt float %add73.us.us228.us, 0.000000e+00
  %cond78.us.us230.us = select i1 %cmp74.us.us229.us, float %add73.us.us228.us, float 0.000000e+00
  %gep = getelementptr float, ptr %invariant.gep, i64 %120
  store float %cond78.us.us230.us, ptr %gep, align 4, !tbaa !8
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %cmp60.us.us234.us = icmp slt i64 %indvars.iv.next, %111
  br i1 %cmp60.us.us234.us, label %for.body62.us.us220.us, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us235.us: ; preds = %for.body62.us.us220.us, %middle.block
  br i1 %cmp55.us.us237.us, label %for.cond59.preheader.us.us215.us.1, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, !llvm.loop !20

for.cond59.preheader.us.us215.us.1:               ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us
  %min.iters.check.1 = icmp slt i32 %106, 8
  br i1 %min.iters.check.1, label %for.body62.us.us220.us.preheader.1, label %vector.ph.1

vector.ph.1:                                      ; preds = %for.cond59.preheader.us.us215.us.1
  %n.vec.1 = and i64 %smax, 56
  br label %vector.body.1

vector.body.1:                                    ; preds = %vector.body.1, %vector.ph.1
  %index.1 = phi i64 [ 0, %vector.ph.1 ], [ %index.next.1, %vector.body.1 ]
  %123 = add nuw nsw i64 %index.1, %indvars.iv309
  %124 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 1, i64 %index.1
  %wide.load.1 = load <8 x float>, ptr %124, align 16, !tbaa !8
  %125 = getelementptr inbounds float, ptr %b, i64 %123
  %wide.load361.1 = load <8 x float>, ptr %125, align 4, !tbaa !8
  %126 = fadd <8 x float> %wide.load.1, %wide.load361.1
  %127 = fcmp ogt <8 x float> %126, zeroinitializer
  %128 = select <8 x i1> %127, <8 x float> %126, <8 x float> zeroinitializer
  %129 = getelementptr float, ptr %invariant.gep.1, i64 %123
  store <8 x float> %128, ptr %129, align 4, !tbaa !8
  %index.next.1 = add nuw i64 %index.1, 8
  %130 = icmp eq i64 %index.next.1, %n.vec.1
  br i1 %130, label %middle.block.1, label %vector.body.1, !llvm.loop !22

middle.block.1:                                   ; preds = %vector.body.1
  %cmp.n.1 = icmp eq i64 %n.vec.1, %smax
  br i1 %cmp.n.1, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.1, label %for.body62.us.us220.us.preheader.1

for.body62.us.us220.us.preheader.1:               ; preds = %middle.block.1, %for.cond59.preheader.us.us215.us.1
  %indvars.iv.ph.1 = phi i64 [ 0, %for.cond59.preheader.us.us215.us.1 ], [ %n.vec.1, %middle.block.1 ]
  br label %for.body62.us.us220.us.1

for.body62.us.us220.us.1:                         ; preds = %for.body62.us.us220.us.1, %for.body62.us.us220.us.preheader.1
  %indvars.iv.1 = phi i64 [ %indvars.iv.next.1, %for.body62.us.us220.us.1 ], [ %indvars.iv.ph.1, %for.body62.us.us220.us.preheader.1 ]
  %131 = add nuw nsw i64 %indvars.iv.1, %indvars.iv309
  %arrayidx70.us.us225.us.1 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 1, i64 %indvars.iv.1
  %132 = load float, ptr %arrayidx70.us.us225.us.1, align 4, !tbaa !8
  %arrayidx72.us.us227.us.1 = getelementptr inbounds float, ptr %b, i64 %131
  %133 = load float, ptr %arrayidx72.us.us227.us.1, align 4, !tbaa !8
  %add73.us.us228.us.1 = fadd float %132, %133
  %cmp74.us.us229.us.1 = fcmp ogt float %add73.us.us228.us.1, 0.000000e+00
  %cond78.us.us230.us.1 = select i1 %cmp74.us.us229.us.1, float %add73.us.us228.us.1, float 0.000000e+00
  %gep.1 = getelementptr float, ptr %invariant.gep.1, i64 %131
  store float %cond78.us.us230.us.1, ptr %gep.1, align 4, !tbaa !8
  %indvars.iv.next.1 = add nuw nsw i64 %indvars.iv.1, 1
  %cmp60.us.us234.us.1 = icmp slt i64 %indvars.iv.next.1, %111
  br i1 %cmp60.us.us234.us.1, label %for.body62.us.us220.us.1, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.1, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.1: ; preds = %for.body62.us.us220.us.1, %middle.block.1
  br i1 %cmp55.us.us237.us.1.not, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, label %for.cond59.preheader.us.us215.us.2, !llvm.loop !20

for.cond59.preheader.us.us215.us.2:               ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.1
  %min.iters.check.2 = icmp slt i32 %106, 8
  br i1 %min.iters.check.2, label %for.body62.us.us220.us.preheader.2, label %vector.ph.2

vector.ph.2:                                      ; preds = %for.cond59.preheader.us.us215.us.2
  %n.vec.2 = and i64 %smax, 56
  br label %vector.body.2

vector.body.2:                                    ; preds = %vector.body.2, %vector.ph.2
  %index.2 = phi i64 [ 0, %vector.ph.2 ], [ %index.next.2, %vector.body.2 ]
  %134 = add nuw nsw i64 %index.2, %indvars.iv309
  %135 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 2, i64 %index.2
  %wide.load.2 = load <8 x float>, ptr %135, align 16, !tbaa !8
  %136 = getelementptr inbounds float, ptr %b, i64 %134
  %wide.load361.2 = load <8 x float>, ptr %136, align 4, !tbaa !8
  %137 = fadd <8 x float> %wide.load.2, %wide.load361.2
  %138 = fcmp ogt <8 x float> %137, zeroinitializer
  %139 = select <8 x i1> %138, <8 x float> %137, <8 x float> zeroinitializer
  %140 = getelementptr float, ptr %invariant.gep.2, i64 %134
  store <8 x float> %139, ptr %140, align 4, !tbaa !8
  %index.next.2 = add nuw i64 %index.2, 8
  %141 = icmp eq i64 %index.next.2, %n.vec.2
  br i1 %141, label %middle.block.2, label %vector.body.2, !llvm.loop !22

middle.block.2:                                   ; preds = %vector.body.2
  %cmp.n.2 = icmp eq i64 %n.vec.2, %smax
  br i1 %cmp.n.2, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.2, label %for.body62.us.us220.us.preheader.2

for.body62.us.us220.us.preheader.2:               ; preds = %middle.block.2, %for.cond59.preheader.us.us215.us.2
  %indvars.iv.ph.2 = phi i64 [ 0, %for.cond59.preheader.us.us215.us.2 ], [ %n.vec.2, %middle.block.2 ]
  br label %for.body62.us.us220.us.2

for.body62.us.us220.us.2:                         ; preds = %for.body62.us.us220.us.2, %for.body62.us.us220.us.preheader.2
  %indvars.iv.2 = phi i64 [ %indvars.iv.next.2, %for.body62.us.us220.us.2 ], [ %indvars.iv.ph.2, %for.body62.us.us220.us.preheader.2 ]
  %142 = add nuw nsw i64 %indvars.iv.2, %indvars.iv309
  %arrayidx70.us.us225.us.2 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 2, i64 %indvars.iv.2
  %143 = load float, ptr %arrayidx70.us.us225.us.2, align 4, !tbaa !8
  %arrayidx72.us.us227.us.2 = getelementptr inbounds float, ptr %b, i64 %142
  %144 = load float, ptr %arrayidx72.us.us227.us.2, align 4, !tbaa !8
  %add73.us.us228.us.2 = fadd float %143, %144
  %cmp74.us.us229.us.2 = fcmp ogt float %add73.us.us228.us.2, 0.000000e+00
  %cond78.us.us230.us.2 = select i1 %cmp74.us.us229.us.2, float %add73.us.us228.us.2, float 0.000000e+00
  %gep.2 = getelementptr float, ptr %invariant.gep.2, i64 %142
  store float %cond78.us.us230.us.2, ptr %gep.2, align 4, !tbaa !8
  %indvars.iv.next.2 = add nuw nsw i64 %indvars.iv.2, 1
  %cmp60.us.us234.us.2 = icmp slt i64 %indvars.iv.next.2, %111
  br i1 %cmp60.us.us234.us.2, label %for.body62.us.us220.us.2, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.2, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.2: ; preds = %for.body62.us.us220.us.2, %middle.block.2
  br i1 %cmp55.us.us237.us.2, label %for.cond59.preheader.us.us215.us.3, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, !llvm.loop !20

for.cond59.preheader.us.us215.us.3:               ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.2
  %min.iters.check.3 = icmp slt i32 %106, 8
  br i1 %min.iters.check.3, label %for.body62.us.us220.us.preheader.3, label %vector.ph.3

vector.ph.3:                                      ; preds = %for.cond59.preheader.us.us215.us.3
  %n.vec.3 = and i64 %smax, 56
  br label %vector.body.3

vector.body.3:                                    ; preds = %vector.body.3, %vector.ph.3
  %index.3 = phi i64 [ 0, %vector.ph.3 ], [ %index.next.3, %vector.body.3 ]
  %145 = add nuw nsw i64 %index.3, %indvars.iv309
  %146 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 3, i64 %index.3
  %wide.load.3 = load <8 x float>, ptr %146, align 16, !tbaa !8
  %147 = getelementptr inbounds float, ptr %b, i64 %145
  %wide.load361.3 = load <8 x float>, ptr %147, align 4, !tbaa !8
  %148 = fadd <8 x float> %wide.load.3, %wide.load361.3
  %149 = fcmp ogt <8 x float> %148, zeroinitializer
  %150 = select <8 x i1> %149, <8 x float> %148, <8 x float> zeroinitializer
  %151 = getelementptr float, ptr %invariant.gep.3, i64 %145
  store <8 x float> %150, ptr %151, align 4, !tbaa !8
  %index.next.3 = add nuw i64 %index.3, 8
  %152 = icmp eq i64 %index.next.3, %n.vec.3
  br i1 %152, label %middle.block.3, label %vector.body.3, !llvm.loop !22

middle.block.3:                                   ; preds = %vector.body.3
  %cmp.n.3 = icmp eq i64 %n.vec.3, %smax
  br i1 %cmp.n.3, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.3, label %for.body62.us.us220.us.preheader.3

for.body62.us.us220.us.preheader.3:               ; preds = %middle.block.3, %for.cond59.preheader.us.us215.us.3
  %indvars.iv.ph.3 = phi i64 [ 0, %for.cond59.preheader.us.us215.us.3 ], [ %n.vec.3, %middle.block.3 ]
  br label %for.body62.us.us220.us.3

for.body62.us.us220.us.3:                         ; preds = %for.body62.us.us220.us.3, %for.body62.us.us220.us.preheader.3
  %indvars.iv.3 = phi i64 [ %indvars.iv.next.3, %for.body62.us.us220.us.3 ], [ %indvars.iv.ph.3, %for.body62.us.us220.us.preheader.3 ]
  %153 = add nuw nsw i64 %indvars.iv.3, %indvars.iv309
  %arrayidx70.us.us225.us.3 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 3, i64 %indvars.iv.3
  %154 = load float, ptr %arrayidx70.us.us225.us.3, align 4, !tbaa !8
  %arrayidx72.us.us227.us.3 = getelementptr inbounds float, ptr %b, i64 %153
  %155 = load float, ptr %arrayidx72.us.us227.us.3, align 4, !tbaa !8
  %add73.us.us228.us.3 = fadd float %154, %155
  %cmp74.us.us229.us.3 = fcmp ogt float %add73.us.us228.us.3, 0.000000e+00
  %cond78.us.us230.us.3 = select i1 %cmp74.us.us229.us.3, float %add73.us.us228.us.3, float 0.000000e+00
  %gep.3 = getelementptr float, ptr %invariant.gep.3, i64 %153
  store float %cond78.us.us230.us.3, ptr %gep.3, align 4, !tbaa !8
  %indvars.iv.next.3 = add nuw nsw i64 %indvars.iv.3, 1
  %cmp60.us.us234.us.3 = icmp slt i64 %indvars.iv.next.3, %111
  br i1 %cmp60.us.us234.us.3, label %for.body62.us.us220.us.3, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.3, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.3: ; preds = %for.body62.us.us220.us.3, %middle.block.3
  br i1 %cmp55.us.us237.us.3.not, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, label %for.cond59.preheader.us.us215.us.4, !llvm.loop !20

for.cond59.preheader.us.us215.us.4:               ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.3
  %min.iters.check.4 = icmp slt i32 %106, 8
  br i1 %min.iters.check.4, label %for.body62.us.us220.us.preheader.4, label %vector.ph.4

vector.ph.4:                                      ; preds = %for.cond59.preheader.us.us215.us.4
  %n.vec.4 = and i64 %smax, 56
  br label %vector.body.4

vector.body.4:                                    ; preds = %vector.body.4, %vector.ph.4
  %index.4 = phi i64 [ 0, %vector.ph.4 ], [ %index.next.4, %vector.body.4 ]
  %156 = add nuw nsw i64 %index.4, %indvars.iv309
  %157 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 4, i64 %index.4
  %wide.load.4 = load <8 x float>, ptr %157, align 16, !tbaa !8
  %158 = getelementptr inbounds float, ptr %b, i64 %156
  %wide.load361.4 = load <8 x float>, ptr %158, align 4, !tbaa !8
  %159 = fadd <8 x float> %wide.load.4, %wide.load361.4
  %160 = fcmp ogt <8 x float> %159, zeroinitializer
  %161 = select <8 x i1> %160, <8 x float> %159, <8 x float> zeroinitializer
  %162 = getelementptr float, ptr %invariant.gep.4, i64 %156
  store <8 x float> %161, ptr %162, align 4, !tbaa !8
  %index.next.4 = add nuw i64 %index.4, 8
  %163 = icmp eq i64 %index.next.4, %n.vec.4
  br i1 %163, label %middle.block.4, label %vector.body.4, !llvm.loop !22

middle.block.4:                                   ; preds = %vector.body.4
  %cmp.n.4 = icmp eq i64 %n.vec.4, %smax
  br i1 %cmp.n.4, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.4, label %for.body62.us.us220.us.preheader.4

for.body62.us.us220.us.preheader.4:               ; preds = %middle.block.4, %for.cond59.preheader.us.us215.us.4
  %indvars.iv.ph.4 = phi i64 [ 0, %for.cond59.preheader.us.us215.us.4 ], [ %n.vec.4, %middle.block.4 ]
  br label %for.body62.us.us220.us.4

for.body62.us.us220.us.4:                         ; preds = %for.body62.us.us220.us.4, %for.body62.us.us220.us.preheader.4
  %indvars.iv.4 = phi i64 [ %indvars.iv.next.4, %for.body62.us.us220.us.4 ], [ %indvars.iv.ph.4, %for.body62.us.us220.us.preheader.4 ]
  %164 = add nuw nsw i64 %indvars.iv.4, %indvars.iv309
  %arrayidx70.us.us225.us.4 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 4, i64 %indvars.iv.4
  %165 = load float, ptr %arrayidx70.us.us225.us.4, align 4, !tbaa !8
  %arrayidx72.us.us227.us.4 = getelementptr inbounds float, ptr %b, i64 %164
  %166 = load float, ptr %arrayidx72.us.us227.us.4, align 4, !tbaa !8
  %add73.us.us228.us.4 = fadd float %165, %166
  %cmp74.us.us229.us.4 = fcmp ogt float %add73.us.us228.us.4, 0.000000e+00
  %cond78.us.us230.us.4 = select i1 %cmp74.us.us229.us.4, float %add73.us.us228.us.4, float 0.000000e+00
  %gep.4 = getelementptr float, ptr %invariant.gep.4, i64 %164
  store float %cond78.us.us230.us.4, ptr %gep.4, align 4, !tbaa !8
  %indvars.iv.next.4 = add nuw nsw i64 %indvars.iv.4, 1
  %cmp60.us.us234.us.4 = icmp slt i64 %indvars.iv.next.4, %111
  br i1 %cmp60.us.us234.us.4, label %for.body62.us.us220.us.4, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.4, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.4: ; preds = %for.body62.us.us220.us.4, %middle.block.4
  br i1 %cmp55.us.us237.us.4, label %for.cond59.preheader.us.us215.us.5, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, !llvm.loop !20

for.cond59.preheader.us.us215.us.5:               ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.4
  %min.iters.check.5 = icmp slt i32 %106, 8
  br i1 %min.iters.check.5, label %for.body62.us.us220.us.preheader.5, label %vector.ph.5

vector.ph.5:                                      ; preds = %for.cond59.preheader.us.us215.us.5
  %n.vec.5 = and i64 %smax, 56
  br label %vector.body.5

vector.body.5:                                    ; preds = %vector.body.5, %vector.ph.5
  %index.5 = phi i64 [ 0, %vector.ph.5 ], [ %index.next.5, %vector.body.5 ]
  %167 = add nuw nsw i64 %index.5, %indvars.iv309
  %168 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 5, i64 %index.5
  %wide.load.5 = load <8 x float>, ptr %168, align 16, !tbaa !8
  %169 = getelementptr inbounds float, ptr %b, i64 %167
  %wide.load361.5 = load <8 x float>, ptr %169, align 4, !tbaa !8
  %170 = fadd <8 x float> %wide.load.5, %wide.load361.5
  %171 = fcmp ogt <8 x float> %170, zeroinitializer
  %172 = select <8 x i1> %171, <8 x float> %170, <8 x float> zeroinitializer
  %173 = getelementptr float, ptr %invariant.gep.5, i64 %167
  store <8 x float> %172, ptr %173, align 4, !tbaa !8
  %index.next.5 = add nuw i64 %index.5, 8
  %174 = icmp eq i64 %index.next.5, %n.vec.5
  br i1 %174, label %middle.block.5, label %vector.body.5, !llvm.loop !22

middle.block.5:                                   ; preds = %vector.body.5
  %cmp.n.5 = icmp eq i64 %n.vec.5, %smax
  br i1 %cmp.n.5, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.5, label %for.body62.us.us220.us.preheader.5

for.body62.us.us220.us.preheader.5:               ; preds = %middle.block.5, %for.cond59.preheader.us.us215.us.5
  %indvars.iv.ph.5 = phi i64 [ 0, %for.cond59.preheader.us.us215.us.5 ], [ %n.vec.5, %middle.block.5 ]
  br label %for.body62.us.us220.us.5

for.body62.us.us220.us.5:                         ; preds = %for.body62.us.us220.us.5, %for.body62.us.us220.us.preheader.5
  %indvars.iv.5 = phi i64 [ %indvars.iv.next.5, %for.body62.us.us220.us.5 ], [ %indvars.iv.ph.5, %for.body62.us.us220.us.preheader.5 ]
  %175 = add nuw nsw i64 %indvars.iv.5, %indvars.iv309
  %arrayidx70.us.us225.us.5 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 5, i64 %indvars.iv.5
  %176 = load float, ptr %arrayidx70.us.us225.us.5, align 4, !tbaa !8
  %arrayidx72.us.us227.us.5 = getelementptr inbounds float, ptr %b, i64 %175
  %177 = load float, ptr %arrayidx72.us.us227.us.5, align 4, !tbaa !8
  %add73.us.us228.us.5 = fadd float %176, %177
  %cmp74.us.us229.us.5 = fcmp ogt float %add73.us.us228.us.5, 0.000000e+00
  %cond78.us.us230.us.5 = select i1 %cmp74.us.us229.us.5, float %add73.us.us228.us.5, float 0.000000e+00
  %gep.5 = getelementptr float, ptr %invariant.gep.5, i64 %175
  store float %cond78.us.us230.us.5, ptr %gep.5, align 4, !tbaa !8
  %indvars.iv.next.5 = add nuw nsw i64 %indvars.iv.5, 1
  %cmp60.us.us234.us.5 = icmp slt i64 %indvars.iv.next.5, %111
  br i1 %cmp60.us.us234.us.5, label %for.body62.us.us220.us.5, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.5, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.5: ; preds = %for.body62.us.us220.us.5, %middle.block.5
  br i1 %cmp55.us.us237.us.5.not, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, label %for.cond59.preheader.us.us215.us.6, !llvm.loop !20

for.cond59.preheader.us.us215.us.6:               ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.5
  %min.iters.check.6 = icmp slt i32 %106, 8
  br i1 %min.iters.check.6, label %for.body62.us.us220.us.preheader.6, label %vector.ph.6

vector.ph.6:                                      ; preds = %for.cond59.preheader.us.us215.us.6
  %n.vec.6 = and i64 %smax, 56
  br label %vector.body.6

vector.body.6:                                    ; preds = %vector.body.6, %vector.ph.6
  %index.6 = phi i64 [ 0, %vector.ph.6 ], [ %index.next.6, %vector.body.6 ]
  %178 = add nuw nsw i64 %index.6, %indvars.iv309
  %179 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 6, i64 %index.6
  %wide.load.6 = load <8 x float>, ptr %179, align 16, !tbaa !8
  %180 = getelementptr inbounds float, ptr %b, i64 %178
  %wide.load361.6 = load <8 x float>, ptr %180, align 4, !tbaa !8
  %181 = fadd <8 x float> %wide.load.6, %wide.load361.6
  %182 = fcmp ogt <8 x float> %181, zeroinitializer
  %183 = select <8 x i1> %182, <8 x float> %181, <8 x float> zeroinitializer
  %184 = getelementptr float, ptr %invariant.gep.6, i64 %178
  store <8 x float> %183, ptr %184, align 4, !tbaa !8
  %index.next.6 = add nuw i64 %index.6, 8
  %185 = icmp eq i64 %index.next.6, %n.vec.6
  br i1 %185, label %middle.block.6, label %vector.body.6, !llvm.loop !22

middle.block.6:                                   ; preds = %vector.body.6
  %cmp.n.6 = icmp eq i64 %n.vec.6, %smax
  br i1 %cmp.n.6, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.6, label %for.body62.us.us220.us.preheader.6

for.body62.us.us220.us.preheader.6:               ; preds = %middle.block.6, %for.cond59.preheader.us.us215.us.6
  %indvars.iv.ph.6 = phi i64 [ 0, %for.cond59.preheader.us.us215.us.6 ], [ %n.vec.6, %middle.block.6 ]
  br label %for.body62.us.us220.us.6

for.body62.us.us220.us.6:                         ; preds = %for.body62.us.us220.us.6, %for.body62.us.us220.us.preheader.6
  %indvars.iv.6 = phi i64 [ %indvars.iv.next.6, %for.body62.us.us220.us.6 ], [ %indvars.iv.ph.6, %for.body62.us.us220.us.preheader.6 ]
  %186 = add nuw nsw i64 %indvars.iv.6, %indvars.iv309
  %arrayidx70.us.us225.us.6 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 6, i64 %indvars.iv.6
  %187 = load float, ptr %arrayidx70.us.us225.us.6, align 4, !tbaa !8
  %arrayidx72.us.us227.us.6 = getelementptr inbounds float, ptr %b, i64 %186
  %188 = load float, ptr %arrayidx72.us.us227.us.6, align 4, !tbaa !8
  %add73.us.us228.us.6 = fadd float %187, %188
  %cmp74.us.us229.us.6 = fcmp ogt float %add73.us.us228.us.6, 0.000000e+00
  %cond78.us.us230.us.6 = select i1 %cmp74.us.us229.us.6, float %add73.us.us228.us.6, float 0.000000e+00
  %gep.6 = getelementptr float, ptr %invariant.gep.6, i64 %186
  store float %cond78.us.us230.us.6, ptr %gep.6, align 4, !tbaa !8
  %indvars.iv.next.6 = add nuw nsw i64 %indvars.iv.6, 1
  %cmp60.us.us234.us.6 = icmp slt i64 %indvars.iv.next.6, %111
  br i1 %cmp60.us.us234.us.6, label %for.body62.us.us220.us.6, label %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.6, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.6: ; preds = %for.body62.us.us220.us.6, %middle.block.6
  br i1 %cmp55.us.us237.us.6, label %for.cond59.preheader.us.us215.us.7, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, !llvm.loop !20

for.cond59.preheader.us.us215.us.7:               ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us235.us.6
  %min.iters.check.7 = icmp slt i32 %106, 8
  br i1 %min.iters.check.7, label %for.body62.us.us220.us.preheader.7, label %vector.ph.7

vector.ph.7:                                      ; preds = %for.cond59.preheader.us.us215.us.7
  %n.vec.7 = and i64 %smax, 56
  br label %vector.body.7

vector.body.7:                                    ; preds = %vector.body.7, %vector.ph.7
  %index.7 = phi i64 [ 0, %vector.ph.7 ], [ %index.next.7, %vector.body.7 ]
  %189 = add nuw nsw i64 %index.7, %indvars.iv309
  %190 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 7, i64 %index.7
  %wide.load.7 = load <8 x float>, ptr %190, align 16, !tbaa !8
  %191 = getelementptr inbounds float, ptr %b, i64 %189
  %wide.load361.7 = load <8 x float>, ptr %191, align 4, !tbaa !8
  %192 = fadd <8 x float> %wide.load.7, %wide.load361.7
  %193 = fcmp ogt <8 x float> %192, zeroinitializer
  %194 = select <8 x i1> %193, <8 x float> %192, <8 x float> zeroinitializer
  %195 = getelementptr float, ptr %invariant.gep.7, i64 %189
  store <8 x float> %194, ptr %195, align 4, !tbaa !8
  %index.next.7 = add nuw i64 %index.7, 8
  %196 = icmp eq i64 %index.next.7, %n.vec.7
  br i1 %196, label %middle.block.7, label %vector.body.7, !llvm.loop !22

middle.block.7:                                   ; preds = %vector.body.7
  %cmp.n.7 = icmp eq i64 %n.vec.7, %smax
  br i1 %cmp.n.7, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, label %for.body62.us.us220.us.preheader.7

for.body62.us.us220.us.preheader.7:               ; preds = %middle.block.7, %for.cond59.preheader.us.us215.us.7
  %indvars.iv.ph.7 = phi i64 [ 0, %for.cond59.preheader.us.us215.us.7 ], [ %n.vec.7, %middle.block.7 ]
  br label %for.body62.us.us220.us.7

for.body62.us.us220.us.7:                         ; preds = %for.body62.us.us220.us.7, %for.body62.us.us220.us.preheader.7
  %indvars.iv.7 = phi i64 [ %indvars.iv.next.7, %for.body62.us.us220.us.7 ], [ %indvars.iv.ph.7, %for.body62.us.us220.us.preheader.7 ]
  %197 = add nuw nsw i64 %indvars.iv.7, %indvars.iv309
  %arrayidx70.us.us225.us.7 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 7, i64 %indvars.iv.7
  %198 = load float, ptr %arrayidx70.us.us225.us.7, align 4, !tbaa !8
  %arrayidx72.us.us227.us.7 = getelementptr inbounds float, ptr %b, i64 %197
  %199 = load float, ptr %arrayidx72.us.us227.us.7, align 4, !tbaa !8
  %add73.us.us228.us.7 = fadd float %198, %199
  %cmp74.us.us229.us.7 = fcmp ogt float %add73.us.us228.us.7, 0.000000e+00
  %cond78.us.us230.us.7 = select i1 %cmp74.us.us229.us.7, float %add73.us.us228.us.7, float 0.000000e+00
  %gep.7 = getelementptr float, ptr %invariant.gep.7, i64 %197
  store float %cond78.us.us230.us.7, ptr %gep.7, align 4, !tbaa !8
  %indvars.iv.next.7 = add nuw nsw i64 %indvars.iv.7, 1
  %cmp60.us.us234.us.7 = icmp slt i64 %indvars.iv.next.7, %111
  br i1 %cmp60.us.us234.us.7, label %for.body62.us.us220.us.7, label %for.cond54.for.cond.cleanup56_crit_edge.us213.us, !llvm.loop !23

for.cond.cleanup:                                 ; preds = %for.cond1.for.cond.cleanup3_crit_edge.split.us250, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #3

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="alderlake" "target-features"="+64bit,+adx,+aes,+avx,+avx2,+avxvnni,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+f16c,+fma,+fsgsbase,+fxsr,+gfni,+invpcid,+lzcnt,+mmx,+movbe,+movdir64b,+movdiri,+pclmul,+popcnt,+prfchw,+rdpid,+rdrnd,+rdseed,+sahf,+serialize,+sha,+shstk,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+vaes,+vpclmulqdq,+waitpkg,+x87,+xsave,+xsavec,+xsaveopt,+xsaves,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx10.1-256,-avx10.1-512,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512er,-avx512f,-avx512fp16,-avx512ifma,-avx512pf,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnniint16,-avxvnniint8,-cldemote,-clzero,-cmpccxadd,-enqcmd,-fma4,-hreset,-kl,-lwp,-mwaitx,-pconfig,-pku,-prefetchi,-prefetchwt1,-ptwrite,-raoint,-rdpru,-rtm,-sgx,-sha512,-sm3,-sm4,-sse4a,-tbm,-tsxldtrk,-uintr,-usermsr,-wbnoinvd,-widekl,-xop" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = distinct !{!7, !6}
!8 = !{!9, !9, i64 0}
!9 = !{!"float", !10, i64 0}
!10 = !{!"omnipotent char", !11, i64 0}
!11 = !{!"Simple C/C++ TBAA"}
!12 = distinct !{!12, !6, !13, !14}
!13 = !{!"llvm.loop.isvectorized", i32 1}
!14 = !{!"llvm.loop.unroll.runtime.disable"}
!15 = distinct !{!15, !6, !14, !13}
!16 = distinct !{!16, !6}
!17 = distinct !{!17, !6}
!18 = distinct !{!18, !6, !13, !14}
!19 = distinct !{!19, !6, !14, !13}
!20 = distinct !{!20, !6}
!21 = distinct !{!21, !6}
!22 = distinct !{!22, !6, !13, !14}
!23 = distinct !{!23, !6, !14, !13}
