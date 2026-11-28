; ModuleID = '/mnt/d/comp_sci/CS323/report/code/ssa/cases/04_unknown_edge.c'
source_filename = "/mnt/d/comp_sci/CS323/report/code/ssa/cases/04_unknown_edge.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %x.addr = alloca i32, align 4
  %flag.addr = alloca i32, align 4
  %p.addr = alloca ptr, align 8
  %q.addr = alloca ptr, align 8
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i32 %x, ptr %x.addr, align 4
  store i32 %flag, ptr %flag.addr, align 4
  store ptr %p, ptr %p.addr, align 8
  store ptr %q, ptr %q.addr, align 8
  %0 = load i32, ptr %flag.addr, align 4
  %tobool = icmp ne i32 %0, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  store i32 3, ptr %a, align 4
  br label %if.end

if.else:                                          ; preds = %entry
  store i32 4, ptr %a, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %1 = load i32, ptr %a, align 4
  %cmp = icmp eq i32 %1, 3
  br i1 %cmp, label %if.then1, label %if.else2

if.then1:                                         ; preds = %if.end
  store i32 11, ptr %b, align 4
  br label %if.end3

if.else2:                                         ; preds = %if.end
  %2 = load i32, ptr %x.addr, align 4
  store i32 %2, ptr %b, align 4
  br label %if.end3

if.end3:                                          ; preds = %if.else2, %if.then1
  %3 = load i32, ptr %b, align 4
  %add = add i32 %3, 1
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
