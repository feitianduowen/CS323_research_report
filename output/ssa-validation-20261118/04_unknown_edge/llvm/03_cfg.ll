; ModuleID = '/mnt/d/comp_sci/CS323/report/output/ssa-validation-20261118/04_unknown_edge/llvm/02_sccp.ll'
source_filename = "/mnt/d/comp_sci/CS323/report/code/ssa/cases/04_unknown_edge.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool = icmp ne i32 %flag, 0
  %. = select i1 %tobool, i32 3, i32 4
  %cmp = icmp eq i32 %., 3
  %b.0 = select i1 %cmp, i32 11, i32 %x
  %add = add i32 %b.0, 1
  ret i32 %add
}

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
