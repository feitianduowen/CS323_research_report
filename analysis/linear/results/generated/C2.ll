; ModuleID = 'C2.c'
source_filename = "C2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @C2(i32 noundef %m, i32 noundef %k, i32 noundef %n, ptr noalias nocapture noundef readonly %x, ptr noalias nocapture noundef readonly %w, ptr noalias nocapture noundef readonly %b, ptr noalias nocapture noundef %t, ptr noalias nocapture noundef %u, ptr noalias nocapture noundef writeonly %y) local_unnamed_addr #0 {
entry:
  %acc = alloca [8 x [32 x float]], align 16
  %cmp291 = icmp sgt i32 %m, 0
  %cmp2224 = icmp sgt i32 %n, 0
  %or.cond = and i1 %cmp291, %cmp2224
  br i1 %or.cond, label %for.cond1.preheader.lr.ph.split.us, label %for.cond113.preheader

for.cond1.preheader.lr.ph.split.us:               ; preds = %entry
  %cmp15204 = icmp sgt i32 %k, 0
  br i1 %cmp15204, label %for.cond1.preheader.us.us.preheader, label %for.cond1.preheader.us.preheader

for.cond1.preheader.us.preheader:                 ; preds = %for.cond1.preheader.lr.ph.split.us
  %0 = zext nneg i32 %m to i64
  %1 = shl i32 %n, 3
  %2 = zext i32 %1 to i64
  %3 = zext i32 %n to i64
  br label %for.cond1.preheader.us

for.cond1.preheader.us.us.preheader:              ; preds = %for.cond1.preheader.lr.ph.split.us
  %4 = zext i32 %n to i64
  %5 = zext nneg i32 %k to i64
  %6 = zext nneg i32 %m to i64
  %7 = shl i32 %n, 3
  %8 = zext i32 %7 to i64
  %9 = zext i32 %n to i64
  br label %for.cond1.preheader.us.us

for.cond1.preheader.us.us:                        ; preds = %for.cond1.preheader.us.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
  %indvar435 = phi i64 [ 0, %for.cond1.preheader.us.us.preheader ], [ %indvar.next436, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us ]
  %indvars.iv391 = phi i64 [ 0, %for.cond1.preheader.us.us.preheader ], [ %indvars.iv.next392, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us ]
  %10 = mul i64 %indvar435, %8
  %11 = sub nsw i64 %6, %indvars.iv391
  %cmp19195.us.us = icmp sgt i64 %11, 0
  br i1 %cmp19195.us.us, label %for.body4.us.us.us.us.preheader, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us

for.body4.us.us.us.us.preheader:                  ; preds = %for.cond1.preheader.us.us
  %12 = trunc i64 %11 to i32
  %cond.us.us = tail call i32 @llvm.smin.i32(i32 %12, i32 8)
  %13 = sext i32 %cond.us.us to i64
  br label %for.body4.us.us.us.us

for.body4.us.us.us.us:                            ; preds = %for.body4.us.us.us.us.preheader, %for.cond.cleanup56.us.us.us.us
  %indvar437 = phi i64 [ 0, %for.body4.us.us.us.us.preheader ], [ %indvar.next438, %for.cond.cleanup56.us.us.us.us ]
  %indvar431 = phi i32 [ 0, %for.body4.us.us.us.us.preheader ], [ %indvar.next432, %for.cond.cleanup56.us.us.us.us ]
  %jj.0225.us.us.us.us = phi i32 [ 0, %for.body4.us.us.us.us.preheader ], [ %add80.us.us.us.us, %for.cond.cleanup56.us.us.us.us ]
  %indvar437.tr = trunc i64 %indvar437 to i32
  %14 = shl i32 %indvar437.tr, 5
  %15 = sub i32 %n, %14
  %smin456 = tail call i32 @llvm.smin.i32(i32 %15, i32 32)
  %16 = tail call i32 @llvm.umax.i32(i32 %smin456, i32 1)
  %umax457 = zext i32 %16 to i64
  %indvar437.tr510 = trunc i64 %indvar437 to i32
  %17 = shl i32 %indvar437.tr510, 5
  %18 = sub i32 %n, %17
  %smin439 = tail call i32 @llvm.smin.i32(i32 %18, i32 32)
  %19 = tail call i32 @llvm.umax.i32(i32 %smin439, i32 1)
  %umax440 = zext i32 %19 to i64
  %20 = shl i32 %indvar431, 5
  %21 = sub i32 %n, %20
  %smin433 = tail call i32 @llvm.smin.i32(i32 %21, i32 32)
  %22 = tail call i32 @llvm.umax.i32(i32 %smin433, i32 1)
  %umax434 = zext i32 %22 to i64
  %23 = add nsw i64 %umax434, -1
  %24 = shl i64 %indvar437, 5
  %25 = add i64 %10, %24
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %acc) #4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1024) %acc, i8 0, i64 1024, i1 false)
  %sub7.us.us.us.us = sub i32 %n, %jj.0225.us.us.us.us
  %cond13.us.us.us.us = tail call i32 @llvm.smin.i32(i32 %sub7.us.us.us.us, i32 32)
  %cmp28191.us.us.us.us = icmp sgt i32 %sub7.us.us.us.us, 0
  br i1 %cmp28191.us.us.us.us, label %for.cond18.preheader.us.us.us.us.us.us.preheader, label %for.cond.cleanup56.us.us.us.us

for.cond18.preheader.us.us.us.us.us.us.preheader: ; preds = %for.body4.us.us.us.us
  %26 = zext nneg i32 %cond13.us.us.us.us to i64
  %27 = sext i32 %jj.0225.us.us.us.us to i64
  %invariant.gep415 = getelementptr float, ptr %w, i64 %27
  %min.iters.check460 = icmp ult i32 %smin456, 32
  %n.vec463 = and i64 %umax457, 4294967264
  %cmp.n465 = icmp eq i64 %n.vec463, %umax457
  br label %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader

for.cond.cleanup56.us.us.us.us:                   ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, %for.body4.us.us.us.us, %for.cond59.preheader.lr.ph.us.us.us.us
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %acc) #4
  %add80.us.us.us.us = add i32 %jj.0225.us.us.us.us, 32
  %cmp2.us.us.us.us = icmp slt i32 %add80.us.us.us.us, %n
  %indvar.next432 = add i32 %indvar431, 1
  %indvar.next438 = add i64 %indvar437, 1
  br i1 %cmp2.us.us.us.us, label %for.body4.us.us.us.us, label %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us, !llvm.loop !5

for.cond22.preheader.us.us.us.us.us.us.us.us.preheader: ; preds = %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us, %for.cond18.preheader.us.us.us.us.us.us.preheader
  %indvars.iv369 = phi i64 [ 0, %for.cond18.preheader.us.us.us.us.us.us.preheader ], [ %indvars.iv.next370, %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us ]
  %indvars.iv.next370 = add i64 %indvars.iv369, 32
  %invariant.umin = tail call i64 @llvm.umin.i64(i64 %5, i64 %indvars.iv.next370)
  br label %for.cond22.preheader.us.us.us.us.us.us.us.us

for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us: ; preds = %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
  %cmp15.us.us.us.us.us.us = icmp ult i64 %indvars.iv.next370, %5
  br i1 %cmp15.us.us.us.us.us.us, label %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader, label %for.cond59.preheader.lr.ph.us.us.us.us, !llvm.loop !7

for.cond22.preheader.us.us.us.us.us.us.us.us:     ; preds = %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader, %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us
  %indvars.iv377 = phi i64 [ 0, %for.cond22.preheader.us.us.us.us.us.us.us.us.preheader ], [ %indvars.iv.next378, %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us ]
  %28 = add nuw nsw i64 %indvars.iv377, %indvars.iv391
  %29 = mul nsw i64 %28, %5
  %invariant.gep = getelementptr float, ptr %x, i64 %29
  br label %for.cond27.preheader.us.us.us.us.us.us.us.us.us

for.cond27.preheader.us.us.us.us.us.us.us.us.us:  ; preds = %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, %for.cond22.preheader.us.us.us.us.us.us.us.us
  %indvars.iv371 = phi i64 [ %indvars.iv.next372, %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us ], [ %indvars.iv369, %for.cond22.preheader.us.us.us.us.us.us.us.us ]
  %gep = getelementptr float, ptr %invariant.gep, i64 %indvars.iv371
  %30 = load float, ptr %gep, align 4, !tbaa !8
  %31 = mul nsw i64 %indvars.iv371, %4
  %gep416 = getelementptr float, ptr %invariant.gep415, i64 %31
  br i1 %min.iters.check460, label %for.body30.us.us.us.us.us.us.us.us.us.preheader, label %vector.ph461

vector.ph461:                                     ; preds = %for.cond27.preheader.us.us.us.us.us.us.us.us.us
  %broadcast.splatinsert = insertelement <8 x float> poison, float %30, i64 0
  %broadcast.splat = shufflevector <8 x float> %broadcast.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  br label %vector.body466

vector.body466:                                   ; preds = %vector.body466, %vector.ph461
  %index = phi i64 [ 0, %vector.ph461 ], [ %index.next475, %vector.body466 ]
  %32 = getelementptr float, ptr %gep416, i64 %index
  %33 = getelementptr float, ptr %32, i64 8
  %34 = getelementptr float, ptr %32, i64 16
  %35 = getelementptr float, ptr %32, i64 24
  %wide.load467 = load <8 x float>, ptr %32, align 4, !tbaa !8
  %wide.load468 = load <8 x float>, ptr %33, align 4, !tbaa !8
  %wide.load469 = load <8 x float>, ptr %34, align 4, !tbaa !8
  %wide.load470 = load <8 x float>, ptr %35, align 4, !tbaa !8
  %36 = fmul <8 x float> %broadcast.splat, %wide.load467
  %37 = fmul <8 x float> %broadcast.splat, %wide.load468
  %38 = fmul <8 x float> %broadcast.splat, %wide.load469
  %39 = fmul <8 x float> %broadcast.splat, %wide.load470
  %40 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv377, i64 %index
  %41 = getelementptr inbounds float, ptr %40, i64 8
  %42 = getelementptr inbounds float, ptr %40, i64 16
  %43 = getelementptr inbounds float, ptr %40, i64 24
  %wide.load471 = load <8 x float>, ptr %40, align 16, !tbaa !8
  %wide.load472 = load <8 x float>, ptr %41, align 16, !tbaa !8
  %wide.load473 = load <8 x float>, ptr %42, align 16, !tbaa !8
  %wide.load474 = load <8 x float>, ptr %43, align 16, !tbaa !8
  %44 = fadd <8 x float> %wide.load471, %36
  %45 = fadd <8 x float> %wide.load472, %37
  %46 = fadd <8 x float> %wide.load473, %38
  %47 = fadd <8 x float> %wide.load474, %39
  store <8 x float> %44, ptr %40, align 16, !tbaa !8
  store <8 x float> %45, ptr %41, align 16, !tbaa !8
  store <8 x float> %46, ptr %42, align 16, !tbaa !8
  store <8 x float> %47, ptr %43, align 16, !tbaa !8
  %index.next475 = add nuw i64 %index, 32
  %48 = icmp eq i64 %index.next475, %n.vec463
  br i1 %48, label %middle.block458, label %vector.body466, !llvm.loop !12

middle.block458:                                  ; preds = %vector.body466
  br i1 %cmp.n465, label %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, label %for.body30.us.us.us.us.us.us.us.us.us.preheader

for.body30.us.us.us.us.us.us.us.us.us.preheader:  ; preds = %for.cond27.preheader.us.us.us.us.us.us.us.us.us, %middle.block458
  %indvars.iv365.ph = phi i64 [ 0, %for.cond27.preheader.us.us.us.us.us.us.us.us.us ], [ %n.vec463, %middle.block458 ]
  br label %for.body30.us.us.us.us.us.us.us.us.us

for.body30.us.us.us.us.us.us.us.us.us:            ; preds = %for.body30.us.us.us.us.us.us.us.us.us.preheader, %for.body30.us.us.us.us.us.us.us.us.us
  %indvars.iv365 = phi i64 [ %indvars.iv.next366, %for.body30.us.us.us.us.us.us.us.us.us ], [ %indvars.iv365.ph, %for.body30.us.us.us.us.us.us.us.us.us.preheader ]
  %arrayidx37.us.us.us.us.us.us.us.us.us = getelementptr float, ptr %gep416, i64 %indvars.iv365
  %49 = load float, ptr %arrayidx37.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %mul38.us.us.us.us.us.us.us.us.us = fmul float %30, %49
  %arrayidx42.us.us.us.us.us.us.us.us.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv377, i64 %indvars.iv365
  %50 = load float, ptr %arrayidx42.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %add43.us.us.us.us.us.us.us.us.us = fadd float %50, %mul38.us.us.us.us.us.us.us.us.us
  store float %add43.us.us.us.us.us.us.us.us.us, ptr %arrayidx42.us.us.us.us.us.us.us.us.us, align 4, !tbaa !8
  %indvars.iv.next366 = add nuw nsw i64 %indvars.iv365, 1
  %cmp28.us.us.us.us.us.us.us.us.us = icmp ult i64 %indvars.iv.next366, %26
  br i1 %cmp28.us.us.us.us.us.us.us.us.us, label %for.body30.us.us.us.us.us.us.us.us.us, label %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us, !llvm.loop !15

for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us: ; preds = %for.body30.us.us.us.us.us.us.us.us.us, %middle.block458
  %indvars.iv.next372 = add nuw nsw i64 %indvars.iv371, 1
  %51 = icmp ult i64 %indvars.iv.next372, %invariant.umin
  br i1 %51, label %for.cond27.preheader.us.us.us.us.us.us.us.us.us, label %for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us, !llvm.loop !16

for.cond22.for.cond.cleanup25_crit_edge.split.us.us.us.us.us.us.us.us.us: ; preds = %for.cond27.for.cond.cleanup29_crit_edge.us.us.us.us.us.us.us.us.us
  %indvars.iv.next378 = add nuw nsw i64 %indvars.iv377, 1
  %cmp19.us.us.us.us.us.us.us.us = icmp slt i64 %indvars.iv.next378, %13
  br i1 %cmp19.us.us.us.us.us.us.us.us, label %for.cond22.preheader.us.us.us.us.us.us.us.us, label %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us, !llvm.loop !17

for.cond59.preheader.lr.ph.us.us.us.us:           ; preds = %for.cond18.for.cond.cleanup20_crit_edge.us.us.us.us.us.us
  br i1 %cmp28191.us.us.us.us, label %for.cond59.preheader.us.us.us.us.us.preheader, label %for.cond.cleanup56.us.us.us.us

for.cond59.preheader.us.us.us.us.us.preheader:    ; preds = %for.cond59.preheader.lr.ph.us.us.us.us
  %52 = zext nneg i32 %cond13.us.us.us.us to i64
  %min.iters.check443 = icmp ult i32 %smin439, 32
  %53 = trunc i64 %23 to i32
  %54 = icmp ugt i64 %23, 4294967295
  %n.vec446 = and i64 %umax440, 4294967264
  %cmp.n448 = icmp eq i64 %n.vec446, %umax440
  br label %for.cond59.preheader.us.us.us.us.us

for.cond59.preheader.us.us.us.us.us:              ; preds = %for.cond59.preheader.us.us.us.us.us.preheader, %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us
  %indvars.iv386 = phi i64 [ 0, %for.cond59.preheader.us.us.us.us.us.preheader ], [ %indvars.iv.next387, %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us ]
  %55 = add nuw nsw i64 %indvars.iv386, %indvars.iv391
  %56 = trunc i64 %55 to i32
  %57 = mul i32 %56, %n
  %add63.us.us.us.us.us = add i32 %57, %jj.0225.us.us.us.us
  br i1 %min.iters.check443, label %for.body62.us.us.us.us.us.preheader, label %vector.scevcheck430

vector.scevcheck430:                              ; preds = %for.cond59.preheader.us.us.us.us.us
  %58 = mul i64 %indvars.iv386, %9
  %59 = add i64 %25, %58
  %60 = trunc i64 %59 to i32
  %61 = add i32 %60, %53
  %62 = icmp slt i32 %61, %60
  %63 = or i1 %62, %54
  br i1 %63, label %for.body62.us.us.us.us.us.preheader, label %vector.body449

vector.body449:                                   ; preds = %vector.scevcheck430, %vector.body449
  %offset.idx450 = phi i64 [ %index.next455, %vector.body449 ], [ 0, %vector.scevcheck430 ]
  %64 = trunc i64 %offset.idx450 to i32
  %65 = add i32 %add63.us.us.us.us.us, %64
  %66 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv386, i64 %offset.idx450
  %67 = getelementptr inbounds float, ptr %66, i64 8
  %68 = getelementptr inbounds float, ptr %66, i64 16
  %69 = getelementptr inbounds float, ptr %66, i64 24
  %wide.load451 = load <8 x float>, ptr %66, align 16, !tbaa !8
  %wide.load452 = load <8 x float>, ptr %67, align 16, !tbaa !8
  %wide.load453 = load <8 x float>, ptr %68, align 16, !tbaa !8
  %wide.load454 = load <8 x float>, ptr %69, align 16, !tbaa !8
  %70 = sext i32 %65 to i64
  %71 = getelementptr inbounds float, ptr %t, i64 %70
  %72 = getelementptr inbounds float, ptr %71, i64 8
  %73 = getelementptr inbounds float, ptr %71, i64 16
  %74 = getelementptr inbounds float, ptr %71, i64 24
  store <8 x float> %wide.load451, ptr %71, align 4, !tbaa !8
  store <8 x float> %wide.load452, ptr %72, align 4, !tbaa !8
  store <8 x float> %wide.load453, ptr %73, align 4, !tbaa !8
  store <8 x float> %wide.load454, ptr %74, align 4, !tbaa !8
  %index.next455 = add nuw i64 %offset.idx450, 32
  %75 = icmp eq i64 %index.next455, %n.vec446
  br i1 %75, label %middle.block441, label %vector.body449, !llvm.loop !18

middle.block441:                                  ; preds = %vector.body449
  br i1 %cmp.n448, label %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, label %for.body62.us.us.us.us.us.preheader

for.body62.us.us.us.us.us.preheader:              ; preds = %vector.scevcheck430, %for.cond59.preheader.us.us.us.us.us, %middle.block441
  %indvars.iv383.ph = phi i64 [ 0, %vector.scevcheck430 ], [ 0, %for.cond59.preheader.us.us.us.us.us ], [ %n.vec446, %middle.block441 ]
  br label %for.body62.us.us.us.us.us

for.body62.us.us.us.us.us:                        ; preds = %for.body62.us.us.us.us.us.preheader, %for.body62.us.us.us.us.us
  %indvars.iv383 = phi i64 [ %indvars.iv.next384, %for.body62.us.us.us.us.us ], [ %indvars.iv383.ph, %for.body62.us.us.us.us.us.preheader ]
  %76 = trunc i64 %indvars.iv383 to i32
  %add66.us.us.us.us.us = add i32 %add63.us.us.us.us.us, %76
  %arrayidx70.us.us.us.us.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv386, i64 %indvars.iv383
  %77 = load float, ptr %arrayidx70.us.us.us.us.us, align 4, !tbaa !8
  %idxprom71.us.us.us.us.us = sext i32 %add66.us.us.us.us.us to i64
  %arrayidx72.us.us.us.us.us = getelementptr inbounds float, ptr %t, i64 %idxprom71.us.us.us.us.us
  store float %77, ptr %arrayidx72.us.us.us.us.us, align 4, !tbaa !8
  %indvars.iv.next384 = add nuw nsw i64 %indvars.iv383, 1
  %cmp60.us.us.us.us.us = icmp ult i64 %indvars.iv.next384, %52
  br i1 %cmp60.us.us.us.us.us, label %for.body62.us.us.us.us.us, label %for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us, !llvm.loop !19

for.cond59.for.cond.cleanup61_crit_edge.us.us.us.us.us: ; preds = %for.body62.us.us.us.us.us, %middle.block441
  %indvars.iv.next387 = add nuw nsw i64 %indvars.iv386, 1
  %cmp55.us.us.us.us.us = icmp slt i64 %indvars.iv.next387, %13
  br i1 %cmp55.us.us.us.us.us, label %for.cond59.preheader.us.us.us.us.us, label %for.cond.cleanup56.us.us.us.us, !llvm.loop !20

for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us: ; preds = %for.cond.cleanup56.us.us.us.us, %for.cond1.preheader.us.us
  %indvars.iv.next392 = add nuw nsw i64 %indvars.iv391, 8
  %cmp.us.us = icmp ult i64 %indvars.iv.next392, %6
  %indvar.next436 = add i64 %indvar435, 1
  br i1 %cmp.us.us, label %for.cond1.preheader.us.us, label %for.cond86.preheader, !llvm.loop !21

for.cond1.preheader.us:                           ; preds = %for.cond1.preheader.us.preheader, %for.cond1.for.cond.cleanup3_crit_edge.split.us302
  %indvar421 = phi i64 [ 0, %for.cond1.preheader.us.preheader ], [ %indvar.next422, %for.cond1.for.cond.cleanup3_crit_edge.split.us302 ]
  %indvars.iv361 = phi i64 [ 0, %for.cond1.preheader.us.preheader ], [ %indvars.iv.next362, %for.cond1.for.cond.cleanup3_crit_edge.split.us302 ]
  %78 = mul i64 %indvar421, %2
  %79 = sub nsw i64 %0, %indvars.iv361
  %cmp55222.us = icmp sgt i64 %79, 0
  br i1 %cmp55222.us, label %for.body4.us255.us.preheader, label %for.cond1.for.cond.cleanup3_crit_edge.split.us302

for.body4.us255.us.preheader:                     ; preds = %for.cond1.preheader.us
  %80 = trunc i64 %79 to i32
  %cond.us = tail call i32 @llvm.smin.i32(i32 %80, i32 8)
  %81 = sext i32 %cond.us to i64
  br label %for.body4.us255.us

for.cond1.for.cond.cleanup3_crit_edge.split.us302: ; preds = %for.cond54.for.cond.cleanup56_crit_edge.us270.us, %for.cond1.preheader.us
  %indvars.iv.next362 = add nuw nsw i64 %indvars.iv361, 8
  %cmp.us = icmp ult i64 %indvars.iv.next362, %0
  %indvar.next422 = add i64 %indvar421, 1
  br i1 %cmp.us, label %for.cond1.preheader.us, label %for.cond86.preheader, !llvm.loop !21

for.body4.us255.us:                               ; preds = %for.body4.us255.us.preheader, %for.cond54.for.cond.cleanup56_crit_edge.us270.us
  %indvar423 = phi i64 [ 0, %for.body4.us255.us.preheader ], [ %indvar.next424, %for.cond54.for.cond.cleanup56_crit_edge.us270.us ]
  %indvar = phi i32 [ 0, %for.body4.us255.us.preheader ], [ %indvar.next, %for.cond54.for.cond.cleanup56_crit_edge.us270.us ]
  %jj.0225.us256.us = phi i32 [ 0, %for.body4.us255.us.preheader ], [ %add80.us260.us, %for.cond54.for.cond.cleanup56_crit_edge.us270.us ]
  %indvar423.tr = trunc i64 %indvar423 to i32
  %82 = shl i32 %indvar423.tr, 5
  %83 = sub i32 %n, %82
  %smin425 = tail call i32 @llvm.smin.i32(i32 %83, i32 32)
  %84 = tail call i32 @llvm.umax.i32(i32 %smin425, i32 1)
  %umax426 = zext i32 %84 to i64
  %85 = shl i32 %indvar, 5
  %86 = sub i32 %n, %85
  %smin = tail call i32 @llvm.smin.i32(i32 %86, i32 32)
  %87 = tail call i32 @llvm.umax.i32(i32 %smin, i32 1)
  %umax = zext i32 %87 to i64
  %88 = add nsw i64 %umax, -1
  %89 = shl nuw nsw i64 %indvar423, 5
  %90 = add i64 %78, %89
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %acc) #4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1024) %acc, i8 0, i64 1024, i1 false)
  %sub7.us257.us = sub nsw i32 %n, %jj.0225.us256.us
  %cmp60220.us267.us = icmp sgt i32 %sub7.us257.us, 0
  br i1 %cmp60220.us267.us, label %for.cond59.preheader.us.us272.us.preheader, label %for.cond54.for.cond.cleanup56_crit_edge.us270.us

for.cond59.preheader.us.us272.us.preheader:       ; preds = %for.body4.us255.us
  %cond13.us258.us = tail call i32 @llvm.smin.i32(i32 %sub7.us257.us, i32 32)
  %91 = zext nneg i32 %cond13.us258.us to i64
  %min.iters.check = icmp ult i32 %smin425, 32
  %92 = trunc i64 %88 to i32
  %93 = icmp ugt i64 %88, 4294967295
  %n.vec = and i64 %umax426, 4294967264
  %cmp.n = icmp eq i64 %n.vec, %umax426
  br label %for.cond59.preheader.us.us272.us

for.cond54.for.cond.cleanup56_crit_edge.us270.us: ; preds = %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us, %for.body4.us255.us
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %acc) #4
  %add80.us260.us = add nuw nsw i32 %jj.0225.us256.us, 32
  %cmp2.us261.us = icmp slt i32 %add80.us260.us, %n
  %indvar.next = add i32 %indvar, 1
  %indvar.next424 = add i64 %indvar423, 1
  br i1 %cmp2.us261.us, label %for.body4.us255.us, label %for.cond1.for.cond.cleanup3_crit_edge.split.us302, !llvm.loop !5

for.cond59.preheader.us.us272.us:                 ; preds = %for.cond59.preheader.us.us272.us.preheader, %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us
  %indvars.iv356 = phi i64 [ 0, %for.cond59.preheader.us.us272.us.preheader ], [ %indvars.iv.next357, %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us ]
  %94 = add nuw nsw i64 %indvars.iv356, %indvars.iv361
  %95 = trunc i64 %94 to i32
  %96 = mul i32 %95, %n
  %add63.us.us276.us = add nuw i32 %96, %jj.0225.us256.us
  br i1 %min.iters.check, label %for.body62.us.us278.us.preheader, label %vector.scevcheck

vector.scevcheck:                                 ; preds = %for.cond59.preheader.us.us272.us
  %97 = mul i64 %indvars.iv356, %3
  %98 = add i64 %90, %97
  %99 = trunc i64 %98 to i32
  %100 = add i32 %99, %92
  %101 = icmp slt i32 %100, %99
  %102 = or i1 %101, %93
  br i1 %102, label %for.body62.us.us278.us.preheader, label %vector.body

vector.body:                                      ; preds = %vector.scevcheck, %vector.body
  %offset.idx = phi i64 [ %index.next, %vector.body ], [ 0, %vector.scevcheck ]
  %103 = trunc i64 %offset.idx to i32
  %104 = add i32 %add63.us.us276.us, %103
  %105 = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv356, i64 %offset.idx
  %106 = getelementptr inbounds float, ptr %105, i64 8
  %107 = getelementptr inbounds float, ptr %105, i64 16
  %108 = getelementptr inbounds float, ptr %105, i64 24
  %wide.load = load <8 x float>, ptr %105, align 16, !tbaa !8
  %wide.load427 = load <8 x float>, ptr %106, align 16, !tbaa !8
  %wide.load428 = load <8 x float>, ptr %107, align 16, !tbaa !8
  %wide.load429 = load <8 x float>, ptr %108, align 16, !tbaa !8
  %109 = sext i32 %104 to i64
  %110 = getelementptr inbounds float, ptr %t, i64 %109
  %111 = getelementptr inbounds float, ptr %110, i64 8
  %112 = getelementptr inbounds float, ptr %110, i64 16
  %113 = getelementptr inbounds float, ptr %110, i64 24
  store <8 x float> %wide.load, ptr %110, align 4, !tbaa !8
  store <8 x float> %wide.load427, ptr %111, align 4, !tbaa !8
  store <8 x float> %wide.load428, ptr %112, align 4, !tbaa !8
  store <8 x float> %wide.load429, ptr %113, align 4, !tbaa !8
  %index.next = add nuw i64 %offset.idx, 32
  %114 = icmp eq i64 %index.next, %n.vec
  br i1 %114, label %middle.block, label %vector.body, !llvm.loop !22

middle.block:                                     ; preds = %vector.body
  br i1 %cmp.n, label %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us, label %for.body62.us.us278.us.preheader

for.body62.us.us278.us.preheader:                 ; preds = %vector.scevcheck, %for.cond59.preheader.us.us272.us, %middle.block
  %indvars.iv.ph = phi i64 [ 0, %vector.scevcheck ], [ 0, %for.cond59.preheader.us.us272.us ], [ %n.vec, %middle.block ]
  br label %for.body62.us.us278.us

for.body62.us.us278.us:                           ; preds = %for.body62.us.us278.us.preheader, %for.body62.us.us278.us
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body62.us.us278.us ], [ %indvars.iv.ph, %for.body62.us.us278.us.preheader ]
  %115 = trunc i64 %indvars.iv to i32
  %add66.us.us280.us = add i32 %add63.us.us276.us, %115
  %arrayidx70.us.us282.us = getelementptr inbounds [8 x [32 x float]], ptr %acc, i64 0, i64 %indvars.iv356, i64 %indvars.iv
  %116 = load float, ptr %arrayidx70.us.us282.us, align 4, !tbaa !8
  %idxprom71.us.us283.us = sext i32 %add66.us.us280.us to i64
  %arrayidx72.us.us284.us = getelementptr inbounds float, ptr %t, i64 %idxprom71.us.us283.us
  store float %116, ptr %arrayidx72.us.us284.us, align 4, !tbaa !8
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %cmp60.us.us286.us = icmp ult i64 %indvars.iv.next, %91
  br i1 %cmp60.us.us286.us, label %for.body62.us.us278.us, label %for.cond59.for.cond.cleanup61_crit_edge.us.us287.us, !llvm.loop !23

for.cond59.for.cond.cleanup61_crit_edge.us.us287.us: ; preds = %for.body62.us.us278.us, %middle.block
  %indvars.iv.next357 = add nuw nsw i64 %indvars.iv356, 1
  %cmp55.us.us289.us = icmp slt i64 %indvars.iv.next357, %81
  br i1 %cmp55.us.us289.us, label %for.cond59.preheader.us.us272.us, label %for.cond54.for.cond.cleanup56_crit_edge.us270.us, !llvm.loop !20

for.cond86.preheader:                             ; preds = %for.cond1.for.cond.cleanup3_crit_edge.split.us302, %for.cond1.for.cond.cleanup3_crit_edge.split.us.us.us
  %cmp92339 = icmp sgt i32 %n, 0
  %or.cond417 = and i1 %cmp291, %cmp92339
  br i1 %or.cond417, label %for.cond91.preheader.us.preheader, label %for.cond113.preheader

for.cond91.preheader.us.preheader:                ; preds = %for.cond86.preheader
  %wide.trip.count403 = zext nneg i32 %m to i64
  %wide.trip.count = zext nneg i32 %n to i64
  %min.iters.check478 = icmp ult i32 %n, 32
  %n.vec481 = and i64 %wide.trip.count, 2147483616
  %cmp.n483 = icmp eq i64 %n.vec481, %wide.trip.count
  br label %for.cond91.preheader.us

for.cond91.preheader.us:                          ; preds = %for.cond91.preheader.us.preheader, %for.cond91.for.cond.cleanup93_crit_edge.us
  %indvars.iv399 = phi i64 [ 0, %for.cond91.preheader.us.preheader ], [ %indvars.iv.next400, %for.cond91.for.cond.cleanup93_crit_edge.us ]
  %117 = trunc i64 %indvars.iv399 to i32
  %118 = mul i32 %117, %n
  %119 = zext i32 %118 to i64
  br i1 %min.iters.check478, label %for.body94.us.preheader, label %vector.body484

vector.body484:                                   ; preds = %for.cond91.preheader.us, %vector.body484
  %index485 = phi i64 [ %index.next494, %vector.body484 ], [ 0, %for.cond91.preheader.us ]
  %120 = add nuw nsw i64 %index485, %119
  %121 = getelementptr inbounds float, ptr %t, i64 %120
  %122 = getelementptr inbounds float, ptr %121, i64 8
  %123 = getelementptr inbounds float, ptr %121, i64 16
  %124 = getelementptr inbounds float, ptr %121, i64 24
  %wide.load486 = load <8 x float>, ptr %121, align 4, !tbaa !8
  %wide.load487 = load <8 x float>, ptr %122, align 4, !tbaa !8
  %wide.load488 = load <8 x float>, ptr %123, align 4, !tbaa !8
  %wide.load489 = load <8 x float>, ptr %124, align 4, !tbaa !8
  %125 = getelementptr inbounds float, ptr %b, i64 %index485
  %126 = getelementptr inbounds float, ptr %125, i64 8
  %127 = getelementptr inbounds float, ptr %125, i64 16
  %128 = getelementptr inbounds float, ptr %125, i64 24
  %wide.load490 = load <8 x float>, ptr %125, align 4, !tbaa !8
  %wide.load491 = load <8 x float>, ptr %126, align 4, !tbaa !8
  %wide.load492 = load <8 x float>, ptr %127, align 4, !tbaa !8
  %wide.load493 = load <8 x float>, ptr %128, align 4, !tbaa !8
  %129 = fadd <8 x float> %wide.load486, %wide.load490
  %130 = fadd <8 x float> %wide.load487, %wide.load491
  %131 = fadd <8 x float> %wide.load488, %wide.load492
  %132 = fadd <8 x float> %wide.load489, %wide.load493
  %133 = getelementptr inbounds float, ptr %u, i64 %120
  %134 = getelementptr inbounds float, ptr %133, i64 8
  %135 = getelementptr inbounds float, ptr %133, i64 16
  %136 = getelementptr inbounds float, ptr %133, i64 24
  store <8 x float> %129, ptr %133, align 4, !tbaa !8
  store <8 x float> %130, ptr %134, align 4, !tbaa !8
  store <8 x float> %131, ptr %135, align 4, !tbaa !8
  store <8 x float> %132, ptr %136, align 4, !tbaa !8
  %index.next494 = add nuw i64 %index485, 32
  %137 = icmp eq i64 %index.next494, %n.vec481
  br i1 %137, label %middle.block476, label %vector.body484, !llvm.loop !24

middle.block476:                                  ; preds = %vector.body484
  br i1 %cmp.n483, label %for.cond91.for.cond.cleanup93_crit_edge.us, label %for.body94.us.preheader

for.body94.us.preheader:                          ; preds = %for.cond91.preheader.us, %middle.block476
  %indvars.iv395.ph = phi i64 [ 0, %for.cond91.preheader.us ], [ %n.vec481, %middle.block476 ]
  br label %for.body94.us

for.body94.us:                                    ; preds = %for.body94.us.preheader, %for.body94.us
  %indvars.iv395 = phi i64 [ %indvars.iv.next396, %for.body94.us ], [ %indvars.iv395.ph, %for.body94.us.preheader ]
  %138 = add nuw nsw i64 %indvars.iv395, %119
  %arrayidx98.us = getelementptr inbounds float, ptr %t, i64 %138
  %139 = load float, ptr %arrayidx98.us, align 4, !tbaa !8
  %arrayidx100.us = getelementptr inbounds float, ptr %b, i64 %indvars.iv395
  %140 = load float, ptr %arrayidx100.us, align 4, !tbaa !8
  %add101.us = fadd float %139, %140
  %arrayidx105.us = getelementptr inbounds float, ptr %u, i64 %138
  store float %add101.us, ptr %arrayidx105.us, align 4, !tbaa !8
  %indvars.iv.next396 = add nuw nsw i64 %indvars.iv395, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next396, %wide.trip.count
  br i1 %exitcond.not, label %for.cond91.for.cond.cleanup93_crit_edge.us, label %for.body94.us, !llvm.loop !25

for.cond91.for.cond.cleanup93_crit_edge.us:       ; preds = %for.body94.us, %middle.block476
  %indvars.iv.next400 = add nuw nsw i64 %indvars.iv399, 1
  %exitcond404.not = icmp eq i64 %indvars.iv.next400, %wide.trip.count403
  br i1 %exitcond404.not, label %for.cond113.preheader, label %for.cond91.preheader.us, !llvm.loop !26

for.cond113.preheader:                            ; preds = %for.cond91.for.cond.cleanup93_crit_edge.us, %entry, %for.cond86.preheader
  %mul114 = mul nsw i32 %n, %m
  %cmp115343 = icmp sgt i32 %mul114, 0
  br i1 %cmp115343, label %for.body117.preheader, label %for.cond.cleanup116

for.body117.preheader:                            ; preds = %for.cond113.preheader
  %wide.trip.count408 = zext nneg i32 %mul114 to i64
  %min.iters.check497 = icmp ult i32 %mul114, 32
  br i1 %min.iters.check497, label %for.body117.preheader511, label %vector.ph498

vector.ph498:                                     ; preds = %for.body117.preheader
  %n.vec500 = and i64 %wide.trip.count408, 2147483616
  br label %vector.body503

vector.body503:                                   ; preds = %vector.body503, %vector.ph498
  %index504 = phi i64 [ 0, %vector.ph498 ], [ %index.next509, %vector.body503 ]
  %141 = getelementptr inbounds float, ptr %u, i64 %index504
  %142 = getelementptr inbounds float, ptr %141, i64 8
  %143 = getelementptr inbounds float, ptr %141, i64 16
  %144 = getelementptr inbounds float, ptr %141, i64 24
  %wide.load505 = load <8 x float>, ptr %141, align 4, !tbaa !8
  %wide.load506 = load <8 x float>, ptr %142, align 4, !tbaa !8
  %wide.load507 = load <8 x float>, ptr %143, align 4, !tbaa !8
  %wide.load508 = load <8 x float>, ptr %144, align 4, !tbaa !8
  %145 = fcmp ogt <8 x float> %wide.load505, zeroinitializer
  %146 = fcmp ogt <8 x float> %wide.load506, zeroinitializer
  %147 = fcmp ogt <8 x float> %wide.load507, zeroinitializer
  %148 = fcmp ogt <8 x float> %wide.load508, zeroinitializer
  %149 = select <8 x i1> %145, <8 x float> %wide.load505, <8 x float> zeroinitializer
  %150 = select <8 x i1> %146, <8 x float> %wide.load506, <8 x float> zeroinitializer
  %151 = select <8 x i1> %147, <8 x float> %wide.load507, <8 x float> zeroinitializer
  %152 = select <8 x i1> %148, <8 x float> %wide.load508, <8 x float> zeroinitializer
  %153 = getelementptr inbounds float, ptr %y, i64 %index504
  %154 = getelementptr inbounds float, ptr %153, i64 8
  %155 = getelementptr inbounds float, ptr %153, i64 16
  %156 = getelementptr inbounds float, ptr %153, i64 24
  store <8 x float> %149, ptr %153, align 4, !tbaa !8
  store <8 x float> %150, ptr %154, align 4, !tbaa !8
  store <8 x float> %151, ptr %155, align 4, !tbaa !8
  store <8 x float> %152, ptr %156, align 4, !tbaa !8
  %index.next509 = add nuw i64 %index504, 32
  %157 = icmp eq i64 %index.next509, %n.vec500
  br i1 %157, label %middle.block495, label %vector.body503, !llvm.loop !27

middle.block495:                                  ; preds = %vector.body503
  %cmp.n502 = icmp eq i64 %n.vec500, %wide.trip.count408
  br i1 %cmp.n502, label %for.cond.cleanup116, label %for.body117.preheader511

for.body117.preheader511:                         ; preds = %for.body117.preheader, %middle.block495
  %indvars.iv405.ph = phi i64 [ 0, %for.body117.preheader ], [ %n.vec500, %middle.block495 ]
  br label %for.body117

for.cond.cleanup116:                              ; preds = %for.body117, %middle.block495, %for.cond113.preheader
  ret void

for.body117:                                      ; preds = %for.body117.preheader511, %for.body117
  %indvars.iv405 = phi i64 [ %indvars.iv.next406, %for.body117 ], [ %indvars.iv405.ph, %for.body117.preheader511 ]
  %arrayidx119 = getelementptr inbounds float, ptr %u, i64 %indvars.iv405
  %158 = load float, ptr %arrayidx119, align 4, !tbaa !8
  %cmp120 = fcmp ogt float %158, 0.000000e+00
  %cond126 = select i1 %cmp120, float %158, float 0.000000e+00
  %arrayidx128 = getelementptr inbounds float, ptr %y, i64 %indvars.iv405
  store float %cond126, ptr %arrayidx128, align 4, !tbaa !8
  %indvars.iv.next406 = add nuw nsw i64 %indvars.iv405, 1
  %exitcond409.not = icmp eq i64 %indvars.iv.next406, %wide.trip.count408
  br i1 %exitcond409.not, label %for.cond.cleanup116, label %for.body117, !llvm.loop !28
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
!19 = distinct !{!19, !6, !13}
!20 = distinct !{!20, !6}
!21 = distinct !{!21, !6}
!22 = distinct !{!22, !6, !13, !14}
!23 = distinct !{!23, !6, !13}
!24 = distinct !{!24, !6, !13, !14}
!25 = distinct !{!25, !6, !14, !13}
!26 = distinct !{!26, !6}
!27 = distinct !{!27, !6, !13, !14}
!28 = distinct !{!28, !6, !14, !13}
