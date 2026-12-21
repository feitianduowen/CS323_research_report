# 07_loop_fixed 的证据摘录

由 `build_evidence.py` 从已完成运行生成。仅省略 LLVM 文件头中的绝对路径；保留实际阶段名称，不把不同流水线视为等价。

## 源程序

原始文件：`code/ssa/cases/07_loop_fixed.c`。

```text
unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned sum = 0;
    for (unsigned i = 0; i < 4; ++i) sum += i;
    return sum;
}
```

## LLVM 01_ssa

原始文件：`output/ssa-validation-20261118/07_loop_fixed/llvm/01_ssa.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
  %cmp = icmp ult i32 %i.0, 4
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %add = add i32 %sum.0, %i.0
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %inc = add i32 %i.0, 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  ret i32 %sum.0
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
```

## LLVM 02_sccp

原始文件：`output/ssa-validation-20261118/07_loop_fixed/llvm/02_sccp.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
  %cmp = icmp ult i32 %i.0, 4
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %add = add i32 %sum.0, %i.0
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %inc = add i32 %i.0, 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  ret i32 %sum.0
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
```

## LLVM 03_cfg

原始文件：`output/ssa-validation-20261118/07_loop_fixed/llvm/03_cfg.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, 4
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %add = add i32 %sum.0, %i.0
  %inc = add i32 %i.0, 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  ret i32 %sum.0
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
```

## LLVM 04_final

原始文件：`output/ssa-validation-20261118/07_loop_fixed/llvm/04_final.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, 4
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %add = add i32 %sum.0, %i.0
  %inc = add i32 %i.0, 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  ret i32 %sum.0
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
```

## LLVM 05_adce_only

原始文件：`output/ssa-validation-20261118/07_loop_fixed/llvm/05_adce_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
  %cmp = icmp ult i32 %i.0, 4
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %add = add i32 %sum.0, %i.0
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %inc = add i32 %i.0, 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  ret i32 %sum.0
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
```

## LLVM 06_gvn_only

原始文件：`output/ssa-validation-20261118/07_loop_fixed/llvm/06_gvn_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, 4
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %add = add i32 %sum.0, %i.0
  %inc = add i32 %i.0, 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  ret i32 %sum.0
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
```

## LLVM 07_memory

原始文件：`output/ssa-validation-20261118/07_loop_fixed/llvm/07_memory.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, 4
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %add = add i32 %sum.0, %i.0
  %inc = add nuw nsw i32 %i.0, 1
  br label %for.cond, !llvm.loop !6

for.end:                                          ; preds = %for.cond
  ret i32 %sum.0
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
```

## GCC O1.c.006t.gimple

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.006t.gimple`。

```text
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int D.2156;
  unsigned int sum;

  sum = 0;
  {
    unsigned int i;

    i = 0;
    goto <D.2154>;
    <D.2153>:
    sum = sum + i;
    i = i + 1;
    <D.2154>:
    if (i <= 3) goto <D.2153>; else goto <D.2151>;
    <D.2151>:
  }
  D.2156 = sum;
  return D.2156;
}
```

## GCC O1.c.021t.ssa

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.021t.ssa`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;
  unsigned int _5;

  <bb 2> :
  sum_3 = 0;
  i_4 = 0;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_7 = sum_1 + i_2;
  i_8 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <sum_3(2), sum_7(3)>
  # i_2 = PHI <i_4(2), i_8(3)>
  if (i_2 <= 3)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  _5 = sum_1;
  return _5;

}
```

## GCC O1.c.034t.ccp1

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.034t.ccp1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> :
  goto <bb 4>; [INV]

  <bb 3> :
  sum_7 = sum_1 + i_2;
  i_8 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_7(3)>
  # i_2 = PHI <0(2), i_8(3)>
  if (i_2 <= 3)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.035t.forwprop1

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.035t.forwprop1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> :
  goto <bb 4>; [INV]

  <bb 3> :
  sum_7 = sum_1 + i_2;
  i_8 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_7(3)>
  # i_2 = PHI <0(2), i_8(3)>
  if (i_2 <= 3)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.036t.ethread

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.036t.ethread`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

;; 2 loops found
;;
;; Loop 0
;;  header 0, latch 1
;;  depth 0, outer -1
;;  nodes: 0 1 2 3 4 5
;;
;; Loop 1
;;  header 4, latch 3
;;  depth 1, outer 0
;;  nodes: 4 3
;; 2 succs { 4 }
;; 3 succs { 4 }
;; 4 succs { 3 5 }
;; 5 succs { 1 }
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> :
  goto <bb 4>; [INV]

  <bb 3> :
  sum_7 = sum_1 + i_2;
  i_8 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_7(3)>
  # i_2 = PHI <0(2), i_8(3)>
  if (i_2 <= 3)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.039t.fre1

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.039t.fre1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> :
  goto <bb 4>; [INV]

  <bb 3> :
  sum_7 = sum_1 + i_2;
  i_8 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_7(3)>
  # i_2 = PHI <0(2), i_8(3)>
  if (i_2 <= 3)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.041t.mergephi1

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.041t.mergephi1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> :
  goto <bb 4>; [INV]

  <bb 3> :
  sum_7 = sum_1 + i_2;
  i_8 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_7(3)>
  # i_2 = PHI <0(2), i_8(3)>
  if (i_2 <= 3)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.042t.dse1

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.042t.dse1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> :
  goto <bb 4>; [INV]

  <bb 3> :
  sum_7 = sum_1 + i_2;
  i_8 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_7(3)>
  # i_2 = PHI <0(2), i_8(3)>
  if (i_2 <= 3)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.254t.optimized

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.254t.optimized`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  <bb 2> [local count: 214748371]:
  return 6;

}
```

## GCC O1.c.152t.loopinit

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.152t.loopinit`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

;; 2 loops found
;;
;; Loop 0
;;  header 0, latch 1
;;  depth 0, outer -1
;;  nodes: 0 1 2 3 5 4
;;
;; Loop 1
;;  header 3, latch 5
;;  depth 1, outer 0
;;  nodes: 3 5
;; 2 succs { 3 }
;; 3 succs { 5 4 }
;; 5 succs { 3 }
;; 4 succs { 1 }

SSA replacement table
N_i -> { O_1 ... O_j } means that N_i replaces O_1, ..., O_j

sum_9 -> { sum_4 }
Incremental SSA update started at block: 3
Number of blocks in CFG: 6
Number of blocks to update: 3 ( 50%)


unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> [local count: 214748368]:

  <bb 3> [local count: 858993457]:
  # sum_8 = PHI <sum_4(5), 0(2)>
  # i_10 = PHI <i_5(5), 0(2)>
  sum_4 = sum_8 + i_10;
  i_5 = i_10 + 1;
  if (i_5 <= 3)
    goto <bb 5>; [80.00%]
  else
    goto <bb 4>; [20.00%]

  <bb 5> [local count: 687194763]:
  goto <bb 3>; [100.00%]

  <bb 4> [local count: 214748368]:
  # sum_9 = PHI <sum_4(3)>
  return sum_9;

}
```

## GCC O1.c.154t.sccp

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.154t.sccp`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)


final value replacement:
  sum_9 = PHI <sum_4(3)>
 with expr: 6
 final stmt:
  sum_9 = 6;

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> [local count: 214748368]:

  <bb 3> [local count: 858993457]:
  # sum_8 = PHI <sum_4(5), 0(2)>
  # i_10 = PHI <i_5(5), 0(2)>
  sum_4 = sum_8 + i_10;
  i_5 = i_10 + 1;
  if (i_5 <= 3)
    goto <bb 5>; [80.00%]
  else
    goto <bb 4>; [20.00%]

  <bb 5> [local count: 687194763]:
  goto <bb 3>; [100.00%]

  <bb 4> [local count: 214748368]:
  sum_9 = 6;
  return sum_9;

}
```

## GCC O1.c.159t.ivcanon

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.159t.ivcanon`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;
  unsigned int ivtmp_4;
  unsigned int ivtmp_8;

  <bb 2> [local count: 214748368]:

  <bb 3> [local count: 858993457]:
  # i_10 = PHI <i_5(5), 0(2)>
  # ivtmp_8 = PHI <ivtmp_4(5), 4(2)>
  i_5 = i_10 + 1;
  ivtmp_4 = ivtmp_8 - 1;
  if (ivtmp_4 != 0)
    goto <bb 5>; [80.00%]
  else
    goto <bb 4>; [20.00%]

  <bb 5> [local count: 687194763]:
  goto <bb 3>; [100.00%]

  <bb 4> [local count: 214748368]:
  sum_9 = 6;
  return sum_9;

}
```

## GCC O1.c.162t.copyprop3

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.162t.copyprop3`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;
  unsigned int ivtmp_4;
  unsigned int ivtmp_8;

  <bb 2> [local count: 214748368]:

  <bb 3> [local count: 858993457]:
  # i_10 = PHI <i_5(5), 0(2)>
  # ivtmp_8 = PHI <ivtmp_4(5), 4(2)>
  i_5 = i_10 + 1;
  ivtmp_4 = ivtmp_8 - 1;
  if (ivtmp_4 != 0)
    goto <bb 5>; [80.00%]
  else
    goto <bb 4>; [20.00%]

  <bb 5> [local count: 687194763]:
  goto <bb 3>; [100.00%]

  <bb 4> [local count: 214748368]:
  return 6;

}
```

## GCC O1.c.175t.cunroll

原始文件：`output/ssa-validation-20261118/07_loop_fixed/gcc/O1.c.175t.cunroll`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

Removing basic block 13
Removing basic block 14
Removing basic block 15

SSA replacement table
N_i -> { O_1 ... O_j } means that N_i replaces O_1, ..., O_j

i_1 -> { i_5 }
ivtmp_2 -> { ivtmp_8 }
ivtmp_6 -> { ivtmp_4 }
i_7 -> { i_10 }
i_9 -> { i_10 }
ivtmp_11 -> { ivtmp_8 }
i_12 -> { i_5 }
ivtmp_13 -> { ivtmp_4 }
i_14 -> { i_10 }
ivtmp_15 -> { ivtmp_8 }
i_16 -> { i_5 }
ivtmp_17 -> { ivtmp_4 }
Incremental SSA update started at block: 6
Number of blocks in CFG: 16
Number of blocks to update: 7 ( 44%)


Removing basic block 5
Removing basic block 12
Merging blocks 2 and 6
Removing basic block 7
Removing basic block 9
Removing basic block 11
Merging blocks 2 and 8
Merging blocks 2 and 10
Merging blocks 2 and 3
Merging blocks 2 and 4
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;
  unsigned int ivtmp_4;
  unsigned int ivtmp_6;
  unsigned int ivtmp_13;
  unsigned int ivtmp_17;

  <bb 2> [local count: 214748371]:
  i_1 = 1;
  ivtmp_6 = 3;
  i_12 = i_1 + 1;
  ivtmp_13 = ivtmp_6 + 4294967295;
  i_16 = i_12 + 1;
  ivtmp_17 = ivtmp_13 + 4294967295;
  i_5 = i_16 + 1;
  ivtmp_4 = ivtmp_17 + 4294967295;
  return 6;

}
```

