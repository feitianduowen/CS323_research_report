; ModuleID = 'D2.c'
source_filename = "D2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @D2(i32 noundef %m, i32 noundef %k, i32 noundef %n, ptr noalias nocapture noundef readonly %x, ptr noalias nocapture noundef readonly %w, ptr noalias nocapture noundef readonly %b, ptr noalias nocapture noundef writeonly %t, ptr noalias nocapture noundef readnone %u, ptr noalias nocapture noundef writeonly %y) local_unnamed_addr #0 {
entry:
  %acc = alloca [8 x [32 x float]], align 16
  %cmp244 = icmp sgt i32 %m, 0
  %cmp2171 = icmp sgt i32 %n, 0
  %or.cond = and i1 %cmp244, %cmp2171
  br i1 %or.cond, label %for.cond1.preheader.lr.ph.split.us, label %for.cond.cleanup

for.cond1.preheader.lr.ph.split.us:               ; preds = %entry
  %cmp15151 = icmp sgt i32 %k, 0
  br i1 %cmp15151, label %for.cond1.preheader.us.us.preheader, label %for.cond1.preheader.us.preheader

for.cond1.preheader.us.preheader:                 ; preds = %for.cond1.preheader.lr.ph.split.us
  %0 = shl i32 %n, 3
  %1 = zext nneg i32 %n to i64
  %2 = add nsw i32 %n, -1
  %3 = lshr i32 %2, 5
  %4 = zext nneg i32 %m to i64
  %5 = add nsw i32 %m, -1
  %6 = lshr i32 %5, 3
  br label %for.cond1.preheader.us

for.cond1.preheader.us.us.preheader:              ; preds = %for.cond1.preheader.lr.ph.split.us
  %7 = zext nneg i32 %n to i64
  %8 = zext nneg i32 %k to i64
  %9 = shl i32 %n, 3
  %10 = zext nneg i32 %m to i64
  %11 = add nsw i32 %m, -1
  %12 = lshr i32 %11, 3
  br label %for.cond1.preheader.us.us

for.cond1.preheader.us.us:                        ; preds = %for.cond1.preheader.us.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
  %indvars.iv363 = phi i64 [ 0, %for.cond1.preheader.us.us.preheader ], [ %indvars.iv.next364, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us ]
  %indvar345 = phi i32 [ 0, %for.cond1.preheader.us.us.preheader ], [ %indvar.next346, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us ]
  %13 = mul i32 %9, %indvar345
  %14 = sub nsw i64 %10, %indvars.iv363
  %cmp19142.us.us = icmp sgt i64 %14, 0
  br i1 %cmp19142.us.us, label %for.body4.us.us.us.us.preheader, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us

for.body4.us.us.us.us.preheader:                  ; preds = %for.cond1.preheader.us.us
  %15 = trunc i64 %14 to i32
  %cond.us.us = tail call i32 @llvm.smin.i32(i32 %15, i32 8)
  %16 = sext i32 %cond.us.us to i64
  br label %for.body4.us.us.us.us

for.body4.us.us.us.us:                            ; preds = %for.body4.us.us.us.us.preheader, %for.cond.cleanup56.us.us.us.us
  %indvar351 = phi i32 [ 0, %for.body4.us.us.us.us.preheader ], [ %indvar.next352, %for.cond.cleanup56.us.us.us.us ]
  %jj.0172.us.us.us.us = phi i32 [ 0, %for.body4.us.us.us.us.preheader ], [ %add90.us.us.us.us, %for.cond.cleanup56.us.us.us.us ]
  %17 = shl i32 %indvar351, 5
  %18 = sub i32 %n, %17
  %smin403 = tail call i32 @llvm.smin.i32(i32 %18, i32 32)
  %19 = tail call i32 @llvm.umax.i32(i32 %smin403, i32 1)
  %umax404 = zext i32 %19 to i64
  %20 = shl i32 %indvar351, 5
  %21 = sub i32 %n, %20
  %smin383 = tail call i32 @llvm.smin.i32(i32 %21, i32 32)
  %22 = tail call i32 @llvm.umax.i32(i32 %smin383, i32 1)
  %umax = zext i32 %22 to i64
  %23 = add i32 %13, %jj.0172.us.us.us.us
  %24 = shl i32 %indvar351, 5
  %25 = sub i32 %n, %24
  %smin353 = tail call i32 @llvm.smin.i32(i32 %25, i32 32)
  %smax354 = tail call i32 @llvm.smax.i32(i32 %smin353, i32 1)
  %26 = zext nneg i32 %smax354 to i64
  %27 = shl nuw nsw i64 %26, 2
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %acc) #5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1024) %acc, i8 0, i64 1024, i1 false)
  %sub7.us.us.us.us = sub i32 %n, %jj.0172.us.us.us.us
  %cond13.us.us.us.us = tail call i32 @llvm.smin.i32(i32 %sub7.us.us.us.us, i32 32)
  %cmp28138.us.us.us.us = icmp sgt i32 %sub7.us.us.us.us, 0
  br i1 %cmp28138.us.us.us.us, label %for.cond18.preheader.us.us.us.us.us.us.preheader, label %for.cond.cleanup56.us.us.us.us

for.cond18.preheader.us.us.us.us.us.us.preheader: ; preds = %for.body4.us.us.us.us
  %28 = zext nneg i32 %cond13.us.us.us.us to i64
  %29 = sext i32 %jj.0172.us.us.us.us to i64
  %invariant.gep373 = getelementptr float, ptr %w, i64 %29
  %min.iters.check407 = icmp ult i32 %smin403, 32
  %n.vec410 = and i64 %umax404, 4294967264
  %cmp.n412 = icmp eq i64 %n.vec410, %umax404
  br label %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader

for.cond.cleanup56.us.us.us.us:                   ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, %for.body4.us.us.us.us, %for.cond59.preheader.lr.ph.us.us.us.us
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %acc) #5
  %add90.us.us.us.us = add i32 %jj.0172.us.us.us.us, 32
  %cmp2.us.us.us.us = icmp slt i32 %add90.us.us.us.us, %n
  %indvar.next352 = add i32 %indvar351, 1
  br i1 %cmp2.us.us.us.us, label %for.body4.us.us.us.us, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, !llvm.loop !5

for.cond22.preheader.us.us.us.us.us.us.us.us.preheader: ; preds = %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us, %for.cond18.preheader.us.us.us.us.us.us.preheader
  %indvars.iv331 = phi i64 [ 0, %for.cond18.preheader.us.us.us.us.us.us.preheader ], [ %indvars.iv.next332, %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us ]
  %indvars.iv.next332 = add i64 %indvars.iv331, 32
  %invariant.umin = tail call i64 @llvm.umin.i64(i64 %8, i64 %indvars.iv.next332)
  br label %for.cond22.preheader.us.us.us.us.us.us.us.us

for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us: ; preds = %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
  %cmp15.us.us.us.us.us.us = icmp ult i64 %indvars.iv.next332, %8
  br i1 %cmp15.us.us.us.us.us.us, label %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader, label %for.cond59.preheader.lr.ph.us.us.us.us, !llvm.loop !7

for.cond22.preheader.us.us.us.us.us.us.us.us:     ; preds = %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader, %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
  %indvars.iv339 = phi i64 [ 0, %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader ], [ %indvars.iv.next340, %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us ]
  %30 = add nuw nsw i64 %indvars.iv339, %indvars.iv363
  %31 = mul nsw i64 %30, %8
  %invariant.gep371 = getelementptr float, ptr %x, i64 %31
  br label %for.cond27.preheader.us.us.us.us.us.us.us.us.us

for.cond27.preheader.us.us.us.us.us.us.us.us.us:  ; preds = %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, %for.cond22.preheader.us.us.us.us.us.us.us.us
  %indvars.iv333 = phi i64 [ %indvars.iv.next334, %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us ], [ %indvars.iv331, %for.cond22.preheader.us.us.us.us.us.us.us.us ]
  %gep372 = getelementptr float, ptr %invariant.gep371, i64 %indvars.iv333
  %32 = load float, ptr %gep372, align 4, !tbaa !8
  %33 = mul nsw i64 %indvars.iv333, %7
  %gep374 = getelementptr float, ptr %invariant.gep373, i64 %33
  br i1 %min.iters.check407, label %for.body30.us.us.us.us.us.us.us.us.us.preheader, label %vector.ph408

vector.ph408:                                     ; preds = %for.cond27.preheader.us.us.us.us.us.us.us.us.us
  %broadcast.splatinsert = insertelement <8 x float> poison, float %32, i64 0
  %broadcast.splat = shufflevector <8 x float> %broadcast.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  br label %vector.body413

vector.body413:                                   ; preds = %vector.body413, %vector.ph408
  %index414 = phi i64 [ 0, %vector.ph408 ], [ %index.next423, %vector.body413 ]
  %34 = getelementptr float, ptr %gep374, i64 %index414
  %35 = getelementptr float, ptr %34, i64 8
  %36 = getelementptr float, ptr %34, i64 16
  %37 = getelementptr float, ptr %34, i64 24
  %wide.load415 = load <8 x float>, ptr %34, align 4, !tbaa !8
  %wide.load416 = load <8 x float>, ptr %35, align 4, !tbaa !8
  %wide.load417 = load <8 x float>, ptr %36, align 4, !tbaa !8
  %wide.load418 = load <8 x float>, ptr %37, align 4, !tbaa !8
  %38 = fmul <8 x float> %broadcast.splat, %wide.load415
  %39 = fmul <8 x float> %broadcast.splat, %wide.load416
  %40 = fmul <8 x float> %broadcast.splat, %wide.load417
  %41 = fmul <8 x float> %broadcast.splat, %wide.load418
  %42 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv339, i64 %index414
  %43 = getelementptr inbounds float, ptr %42, i64 8
  %44 = getelementptr inbounds float, ptr %42, i64 16
  %45 = getelementptr inbounds float, ptr %42, i64 24
  %wide.load419 = load <8 x float>, ptr %42, align 16, !tbaa !8
  %wide.load420 = load <8 x float>, ptr %43, align 16, !tbaa !8
  %wide.load421 = load <8 x float>, ptr %44, align 16, !tbaa !8
  %wide.load422 = load <8 x float>, ptr %45, align 16, !tbaa !8
  %46 = fadd <8 x float> %wide.load419, %38
  %47 = fadd <8 x float> %wide.load420, %39
  %48 = fadd <8 x float> %wide.load421, %40
  %49 = fadd <8 x float> %wide.load422, %41
  store <8 x float> %46, ptr %42, align 16, !tbaa !8
  store <8 x float> %47, ptr %43, align 16, !tbaa !8
  store <8 x float> %48, ptr %44, align 16, !tbaa !8
  store <8 x float> %49, ptr %45, align 16, !tbaa !8
  %index.next423 = add nuw i64 %index414, 32
  %50 = icmp eq i64 %index.next423, %n.vec410
  br i1 %50, label %middle.block405, label %vector.body413, !llvm.loop !12

middle.block405:                                  ; preds = %vector.body413
  br i1 %cmp.n412, label %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, label %for.body30.us.us.us.us.us.us.us.us.us.preheader

for.body30.us.us.us.us.us.us.us.us.us.preheader:  ; preds = %for.cond27.preheader.us.us.us.us.us.us.us.us.us, %middle.block405
  %indvars.iv327.ph = phi i64 [ 0, %for.cond27.preheader.us.us.us.us.us.us.us.us.us ], [ %n.vec410, %middle.block405 ]
  br label %for.body30.us.us.us.us.us.us.us.us.us

for.body30.us.us.us.us.us.us.us.us.us:            ; preds = %for.body30.us.us.us.us.us.us.us.us.us.preheader, %for.body30.us.us.us.us.us.us.us.us.us
  %indvars.iv327 = phi i64 [ %indvars.iv.next328, %for.body30.us.us.us.us.us.us.us.us.us ], [ %indvars.iv327.ph, %for.body30.us.us.us.us.us.us.us.us.us.preheader ]
  %arrayidx37.us.us.us.us.us.us.us.us.us = getelementptr float, ptr %gep374, i64 %indvars.iv327
  %51 = load float, ptr %arrayidx37.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %mul38.us.us.us.us.us.us.us.us.us = fmul float %32, %51
  %arrayidx42.us.us.us.us.us.us.us.us.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv339, i64 %indvars.iv327
  %52 = load float, ptr %arrayidx42.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %add43.us.us.us.us.us.us.us.us.us = fadd float %52, %mul38.us.us.us.us.us.us.us.us.us
  store float %add43.us.us.us.us.us.us.us.us.us, ptr %arrayidx42.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %indvars.iv.next328 = add nuw nsw i64 %indvars.iv327, 1
  %cmp28.us.us.us.us.us.us.us.us.us = icmp ult i64 %indvars.iv.next328, %28
  br i1 %cmp28.us.us.us.us.us.us.us.us.us, label %for.body30.us.us.us.us.us.us.us.us.us, label %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, !llvm.loop !15

for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us: ; preds = %for.body30.us.us.us.us.us.us.us.us.us, %middle.block405
  %indvars.iv.next334 = add nuw nsw i64 %indvars.iv333, 1
  %53 = icmp ult i64 %indvars.iv.next334, %invariant.umin
  br i1 %53, label %for.cond27.preheader.us.us.us.us.us.us.us.us.us, label %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us, !llvm.loop !16

for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us: ; preds = %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us
  %indvars.iv.next340 = add nuw nsw i64 %indvars.iv339, 1
  %cmp19.us.us.us.us.us.us.us.us = icmp slt i64 %indvars.iv.next340, %16
  br i1 %cmp19.us.us.us.us.us.us.us.us, label %for.cond22.preheader.us.us.us.us.us.us.us.us, label %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us, !llvm.loop !17

for.cond59.preheader.lr.ph.us.us.us.us:           ; preds = %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us
  br i1 %cmp28138.us.us.us.us, label %for.cond59.preheader.us.us.us.us.us.preheader, label %for.cond.cleanup56.us.us.us.us

for.cond59.preheader.us.us.us.us.us.preheader:    ; preds = %for.cond59.preheader.lr.ph.us.us.us.us
  %54 = sext i32 %jj.0172.us.us.us.us to i64
  %55 = zext nneg i32 %cond13.us.us.us.us to i64
  %min.iters.check386 = icmp ult i32 %smin383, 32
  %n.vec389 = and i64 %umax, 4294967264
  %cmp.n391 = icmp eq i64 %n.vec389, %umax
  br label %for.cond59.preheader.us.us.us.us.us

for.cond59.preheader.us.us.us.us.us:              ; preds = %for.cond59.preheader.us.us.us.us.us.preheader, %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us
  %indvar348 = phi i64 [ 0, %for.cond59.preheader.us.us.us.us.us.preheader ], [ %indvar.next349, %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us ]
  %56 = trunc i64 %indvar348 to i32
  %57 = mul i32 %56, %n
  %58 = add i32 %23, %57
  %59 = sext i32 %58 to i64
  %60 = shl nsw i64 %59, 2
  %scevgep347 = getelementptr i8, ptr %t, i64 %60
  %61 = shl nuw nsw i64 %indvar348, 7
  %scevgep350 = getelementptr i8, ptr %acc, i64 %61
  %62 = add nuw nsw i64 %indvar348, %indvars.iv363
  %63 = mul nsw i64 %62, %7
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %scevgep347, ptr noundef nonnull align 16 dereferenceable(1) %scevgep350, i64 %27, i1 false), !tbaa !8
  %invariant.gep375 = getelementptr float, ptr %y, i64 %63
  br i1 %min.iters.check386, label %for.body62.us.us.us.us.us.preheader, label %vector.body392

vector.body392:                                   ; preds = %for.cond59.preheader.us.us.us.us.us, %vector.body392
  %index393 = phi i64 [ %index.next402, %vector.body392 ], [ 0, %for.cond59.preheader.us.us.us.us.us ]
  %64 = add nuw nsw i64 %index393, %54
  %65 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvar348, i64 %index393
  %66 = getelementptr inbounds float, ptr %65, i64 8
  %67 = getelementptr inbounds float, ptr %65, i64 16
  %68 = getelementptr inbounds float, ptr %65, i64 24
  %wide.load394 = load <8 x float>, ptr %65, align 16, !tbaa !8
  %wide.load395 = load <8 x float>, ptr %66, align 16, !tbaa !8
  %wide.load396 = load <8 x float>, ptr %67, align 16, !tbaa !8
  %wide.load397 = load <8 x float>, ptr %68, align 16, !tbaa !8
  %69 = getelementptr inbounds float, ptr %b, i64 %64
  %70 = getelementptr inbounds float, ptr %69, i64 8
  %71 = getelementptr inbounds float, ptr %69, i64 16
  %72 = getelementptr inbounds float, ptr %69, i64 24
  %wide.load398 = load <8 x float>, ptr %69, align 4, !tbaa !8
  %wide.load399 = load <8 x float>, ptr %70, align 4, !tbaa !8
  %wide.load400 = load <8 x float>, ptr %71, align 4, !tbaa !8
  %wide.load401 = load <8 x float>, ptr %72, align 4, !tbaa !8
  %73 = fadd <8 x float> %wide.load394, %wide.load398
  %74 = fadd <8 x float> %wide.load395, %wide.load399
  %75 = fadd <8 x float> %wide.load396, %wide.load400
  %76 = fadd <8 x float> %wide.load397, %wide.load401
  %77 = fcmp ogt <8 x float> %73, zeroinitializer
  %78 = fcmp ogt <8 x float> %74, zeroinitializer
  %79 = fcmp ogt <8 x float> %75, zeroinitializer
  %80 = fcmp ogt <8 x float> %76, zeroinitializer
  %81 = select <8 x i1> %77, <8 x float> %73, <8 x float> zeroinitializer
  %82 = select <8 x i1> %78, <8 x float> %74, <8 x float> zeroinitializer
  %83 = select <8 x i1> %79, <8 x float> %75, <8 x float> zeroinitializer
  %84 = select <8 x i1> %80, <8 x float> %76, <8 x float> zeroinitializer
  %85 = getelementptr float, ptr %invariant.gep375, i64 %64
  %86 = getelementptr float, ptr %85, i64 8
  %87 = getelementptr float, ptr %85, i64 16
  %88 = getelementptr float, ptr %85, i64 24
  store <8 x float> %81, ptr %85, align 4, !tbaa !8
  store <8 x float> %82, ptr %86, align 4, !tbaa !8
  store <8 x float> %83, ptr %87, align 4, !tbaa !8
  store <8 x float> %84, ptr %88, align 4, !tbaa !8
  %index.next402 = add nuw i64 %index393, 32
  %89 = icmp eq i64 %index.next402, %n.vec389
  br i1 %89, label %middle.block384, label %vector.body392, !llvm.loop !18

middle.block384:                                  ; preds = %vector.body392
  br i1 %cmp.n391, label %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, label %for.body62.us.us.us.us.us.preheader

for.body62.us.us.us.us.us.preheader:              ; preds = %for.cond59.preheader.us.us.us.us.us, %middle.block384
  %indvars.iv355.ph = phi i64 [ 0, %for.cond59.preheader.us.us.us.us.us ], [ %n.vec389, %middle.block384 ]
  br label %for.body62.us.us.us.us.us

for.body62.us.us.us.us.us:                        ; preds = %for.body62.us.us.us.us.us.preheader, %for.body62.us.us.us.us.us
  %indvars.iv355 = phi i64 [ %indvars.iv.next356, %for.body62.us.us.us.us.us ], [ %indvars.iv355.ph, %for.body62.us.us.us.us.us.preheader ]
  %90 = add nuw nsw i64 %indvars.iv355, %54
  %arrayidx70.us.us.us.us.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvar348, i64 %indvars.iv355
  %91 = load float, ptr %arrayidx70.us.us.us.us.us, align 4, !tbaa !8
  %arrayidx74.us.us.us.us.us = getelementptr inbounds float, ptr %b, i64 %90
  %92 = load float, ptr %arrayidx74.us.us.us.us.us, align 4, !tbaa !8
  %add75.us.us.us.us.us = fadd float %91, %92
  %cmp76.us.us.us.us.us = fcmp ogt float %add75.us.us.us.us.us, 0.000000e+00
  %cond80.us.us.us.us.us = select i1 %cmp76.us.us.us.us.us, float %add75.us.us.us.us.us, float 0.000000e+00
  %gep376 = getelementptr float, ptr %invariant.gep375, i64 %90
  store float %cond80.us.us.us.us.us, ptr %gep376, align 4, !tbaa !8
  %indvars.iv.next356 = add nuw nsw i64 %indvars.iv355, 1
  %cmp60.us.us.us.us.us = icmp ult i64 %indvars.iv.next356, %55
  br i1 %cmp60.us.us.us.us.us, label %for.body62.us.us.us.us.us, label %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, !llvm.loop !19

for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us: ; preds = %for.body62.us.us.us.us.us, %middle.block384
  %indvar.next349 = add nuw nsw i64 %indvar348, 1
  %cmp55.us.us.us.us.us = icmp slt i64 %indvar.next349, %16
  br i1 %cmp55.us.us.us.us.us, label %for.cond59.preheader.us.us.us.us.us, label %for.cond.cleanup56.us.us.us.us, !llvm.loop !20

for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us: ; preds = %for.cond.cleanup56.us.us.us.us, %for.cond1.preheader.us.us
  %indvars.iv.next364 = add nuw nsw i64 %indvars.iv363, 8
  %indvar.next346 = add nuw nsw i32 %indvar345, 1
  %exitcond367.not = icmp eq i32 %indvar345, %12
  br i1 %exitcond367.not, label %for.cond.cleanup, label %for.cond1.preheader.us.us, !llvm.loop !21

for.cond1.preheader.us:                           ; preds = %for.cond1.preheader.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us255
  %indvars.iv322 = phi i64 [ 0, %for.cond1.preheader.us.preheader ], [ %indvars.iv.next323, %for.cond1.for.cond.cleanup3_crit_edge.split.us255 ]
  %indvar = phi i32 [ 0, %for.cond1.preheader.us.preheader ], [ %indvar.next, %for.cond1.for.cond.cleanup3_crit_edge.split.us255 ]
  %93 = mul i32 %0, %indvar
  %94 = sub nsw i64 %4, %indvars.iv322
  %cmp55169.us = icmp sgt i64 %94, 0
  br i1 %cmp55169.us, label %for.body4.us202.us.preheader, label %for.cond1.for.cond.cleanup3_crit_edge.split.us255

for.body4.us202.us.preheader:                     ; preds = %for.cond1.preheader.us
  %95 = trunc i64 %94 to i32
  %cond.us = tail call i32 @llvm.smin.i32(i32 %95, i32 8)
  %96 = sext i32 %cond.us to i64
  br label %for.body4.us202.us

for.cond1.for.cond.cleanup3_crit_edge.split.us255: ; preds = %for.cond54.for.cond.cleanup56_crit_edge.us217.us, %for.cond1.preheader.us
  %indvars.iv.next323 = add nuw nsw i64 %indvars.iv322, 8
  %indvar.next = add nuw nsw i32 %indvar, 1
  %exitcond326.not = icmp eq i32 %indvar, %6
  br i1 %exitcond326.not, label %for.cond.cleanup, label %for.cond1.preheader.us, !llvm.loop !21

for.body4.us202.us:                               ; preds = %for.body4.us202.us.preheader, %for.cond54.for.cond.cleanup56_crit_edge.us217.us
  %indvars.iv318 = phi i64 [ 0, %for.body4.us202.us.preheader ], [ %indvars.iv.next319, %for.cond54.for.cond.cleanup56_crit_edge.us217.us ]
  %indvar310 = phi i32 [ 0, %for.body4.us202.us.preheader ], [ %indvar.next311, %for.cond54.for.cond.cleanup56_crit_edge.us217.us ]
  %97 = shl i32 %indvar310, 5
  %98 = sub i32 %n, %97
  %99 = tail call i32 @llvm.smin.i32(i32 %98, i32 32)
  %100 = tail call i32 @llvm.smax.i32(i32 %99, i32 1)
  %smax381 = zext nneg i32 %100 to i64
  %101 = trunc i64 %indvars.iv318 to i32
  %102 = add i32 %93, %101
  %103 = shl i32 %indvar310, 5
  %104 = sub i32 %n, %103
  %smin = tail call i32 @llvm.smin.i32(i32 %104, i32 32)
  %smax = tail call i32 @llvm.smax.i32(i32 %smin, i32 1)
  %105 = zext nneg i32 %smax to i64
  %106 = shl nuw nsw i64 %105, 2
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %acc) #5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1024) %acc, i8 0, i64 1024, i1 false)
  %107 = sub nsw i64 %1, %indvars.iv318
  %cmp60167.us214.us = icmp sgt i64 %107, 0
  br i1 %cmp60167.us214.us, label %for.cond59.preheader.us.us219.us.preheader, label %for.cond54.for.cond.cleanup56_crit_edge.us217.us

for.cond59.preheader.us.us219.us.preheader:       ; preds = %for.body4.us202.us
  %108 = trunc i64 %107 to i32
  %cond13.us205.us = tail call i32 @llvm.smin.i32(i32 %108, i32 32)
  %109 = sext i32 %cond13.us205.us to i64
  %min.iters.check = icmp slt i32 %98, 8
  %n.vec = and i64 %smax381, 56
  %cmp.n = icmp eq i64 %n.vec, %smax381
  br label %for.cond59.preheader.us.us219.us

for.cond54.for.cond.cleanup56_crit_edge.us217.us: ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us240.us, %for.body4.us202.us
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %acc) #5
  %indvars.iv.next319 = add nuw nsw i64 %indvars.iv318, 32
  %indvar.next311 = add nuw nsw i32 %indvar310, 1
  %exitcond.not = icmp eq i32 %indvar310, %3
  br i1 %exitcond.not, label %for.cond1.for.cond.cleanup3_crit_edge.split.us255, label %for.body4.us202.us, !llvm.loop !5

for.cond59.preheader.us.us219.us:                 ; preds = %for.cond59.preheader.us.us219.us.preheader, %for.cond59.for.cond.cleanup61_crit_edge.us.us240.us
  %indvar307 = phi i64 [ 0, %for.cond59.preheader.us.us219.us.preheader ], [ %indvar.next308, %for.cond59.for.cond.cleanup61_crit_edge.us.us240.us ]
  %110 = trunc i64 %indvar307 to i32
  %111 = mul i32 %110, %n
  %112 = add i32 %102, %111
  %113 = zext i32 %112 to i64
  %114 = shl nuw nsw i64 %113, 2
  %scevgep = getelementptr i8, ptr %t, i64 %114
  %115 = shl nuw nsw i64 %indvar307, 7
  %scevgep309 = getelementptr i8, ptr %acc, i64 %115
  %116 = add nuw nsw i64 %indvar307, %indvars.iv322
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %scevgep, ptr noundef nonnull align 16 dereferenceable(1) %scevgep309, i64 %106, i1 false), !tbaa !8
  %117 = trunc i64 %116 to i32
  %118 = mul i32 %117, %n
  %119 = zext i32 %118 to i64
  %invariant.gep = getelementptr float, ptr %y, i64 %119
  br i1 %min.iters.check, label %for.body62.us.us224.us.preheader, label %vector.body

vector.body:                                      ; preds = %for.cond59.preheader.us.us219.us, %vector.body
  %index = phi i64 [ %index.next, %vector.body ], [ 0, %for.cond59.preheader.us.us219.us ]
  %120 = add nuw nsw i64 %index, %indvars.iv318
  %121 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvar307, i64 %index
  %wide.load = load <8 x float>, ptr %121, align 16, !tbaa !8
  %122 = getelementptr inbounds float, ptr %b, i64 %120
  %wide.load382 = load <8 x float>, ptr %122, align 4, !tbaa !8
  %123 = fadd <8 x float> %wide.load, %wide.load382
  %124 = fcmp ogt <8 x float> %123, zeroinitializer
  %125 = select <8 x i1> %124, <8 x float> %123, <8 x float> zeroinitializer
  %126 = getelementptr float, ptr %invariant.gep, i64 %120
  store <8 x float> %125, ptr %126, align 4, !tbaa !8
  %index.next = add nuw i64 %index, 8
  %127 = icmp eq i64 %index.next, %n.vec
  br i1 %127, label %middle.block, label %vector.body, !llvm.loop !22

middle.block:                                     ; preds = %vector.body
  br i1 %cmp.n, label %for.cond59.for.cond.cleanup61_crit_edge.us.us240.us, label %for.body62.us.us224.us.preheader

for.body62.us.us224.us.preheader:                 ; preds = %for.cond59.preheader.us.us219.us, %middle.block
  %indvars.iv.ph = phi i64 [ 0, %for.cond59.preheader.us.us219.us ], [ %n.vec, %middle.block ]
  br label %for.body62.us.us224.us

for.body62.us.us224.us:                           ; preds = %for.body62.us.us224.us.preheader, %for.body62.us.us224.us
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body62.us.us224.us ], [ %indvars.iv.ph, %for.body62.us.us224.us.preheader ]
  %128 = add nuw nsw i64 %indvars.iv, %indvars.iv318
  %arrayidx70.us.us229.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvar307, i64 %indvars.iv
  %129 = load float, ptr %arrayidx70.us.us229.us, align 4, !tbaa !8
  %arrayidx74.us.us233.us = getelementptr inbounds float, ptr %b, i64 %128
  %130 = load float, ptr %arrayidx74.us.us233.us, align 4, !tbaa !8
  %add75.us.us234.us = fadd float %129, %130
  %cmp76.us.us235.us = fcmp ogt float %add75.us.us234.us, 0.000000e+00
  %cond80.us.us236.us = select i1 %cmp76.us.us235.us, float %add75.us.us234.us, float 0.000000e+00
  %gep = getelementptr float, ptr %invariant.gep, i64 %128
  store float %cond80.us.us236.us, ptr %gep, align 4, !tbaa !8
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %cmp60.us.us239.us = icmp slt i64 %indvars.iv.next, %109
  br i1 %cmp60.us.us239.us, label %for.body62.us.us224.us, label %for.cond59.for.cond.cleanup61_crit_edge.us.us240.us, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us240.us: ; preds = %for.body62.us.us224.us, %middle.block
  %indvar.next308 = add nuw nsw i64 %indvar307, 1
  %cmp55.us.us242.us = icmp slt i64 %indvar.next308, %96
  br i1 %cmp55.us.us242.us, label %for.cond59.preheader.us.us219.us, label %for.cond54.for.cond.cleanup56_crit_edge.us217.us, !llvm.loop !20

for.cond.cleanup:                                 ; preds = %for.cond1.for.cond.cleanup3_crit_edge.split.us255, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, %entry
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
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #3

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="alderlake" "target-features"="+64bit,+adx,+aes,+avx,+avx2,+avxvnni,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+f16c,+fma,+fsgsbase,+fxsr,+gfni,+invpcid,+lzcnt,+mmx,+movbe,+movdir64b,+movdiri,+pclmul,+popcnt,+prfchw,+rdpid,+rdrnd,+rdseed,+sahf,+serialize,+sha,+shstk,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+vaes,+vpclmulqdq,+waitpkg,+x87,+xsave,+xsavec,+xsaveopt,+xsaves,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx10.1-256,-avx10.1-512,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512er,-avx512f,-avx512fp16,-avx512ifma,-avx512pf,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnniint16,-avxvnniint8,-cldemote,-clzero,-cmpccxadd,-enqcmd,-fma4,-hreset,-kl,-lwp,-mwaitx,-pconfig,-pku,-prefetchi,-prefetchwt1,-ptwrite,-raoint,-rdpru,-rtm,-sgx,-sha512,-sm3,-sm4,-sse4a,-tbm,-tsxldtrk,-uintr,-usermsr,-wbnoinvd,-widekl,-xop" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind }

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
