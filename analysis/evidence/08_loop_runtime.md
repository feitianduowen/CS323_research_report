# 08_loop_runtime 的证据摘录

由 `build_evidence.py` 从已完成运行生成。仅省略 LLVM 文件头中的绝对路径；保留实际阶段名称，不把不同流水线视为等价。

## 源程序

原始文件：`code/ssa/cases/08_loop_runtime.c`。

```text
unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned sum = 0, n = x & 15u;
    for (unsigned i = 0; i < n; ++i) sum += i;
    return sum;
}
```

## LLVM 01_ssa

原始文件：`output/ssa-validation-20261118/08_loop_runtime/llvm/01_ssa.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %and = and i32 %x, 15
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
  %cmp = icmp ult i32 %i.0, %and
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

原始文件：`output/ssa-validation-20261118/08_loop_runtime/llvm/02_sccp.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %and = and i32 %x, 15
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
  %cmp = icmp ult i32 %i.0, %and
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

原始文件：`output/ssa-validation-20261118/08_loop_runtime/llvm/03_cfg.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %and = and i32 %x, 15
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, %and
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

原始文件：`output/ssa-validation-20261118/08_loop_runtime/llvm/04_final.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %and = and i32 %x, 15
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, %and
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

原始文件：`output/ssa-validation-20261118/08_loop_runtime/llvm/05_adce_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %and = and i32 %x, 15
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
  %cmp = icmp ult i32 %i.0, %and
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

原始文件：`output/ssa-validation-20261118/08_loop_runtime/llvm/06_gvn_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %and = and i32 %x, 15
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, %and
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

原始文件：`output/ssa-validation-20261118/08_loop_runtime/llvm/07_memory.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %and = and i32 %x, 15
  br label %for.cond

for.cond:                                         ; preds = %for.body, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.body ]
  %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.body ]
  %cmp = icmp ult i32 %i.0, %and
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

## GCC O1.c.006t.gimple

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.006t.gimple`。

```text
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int D.2157;
  unsigned int sum;
  unsigned int n;

  sum = 0;
  n = x & 15;
  {
    unsigned int i;

    i = 0;
    goto <D.2155>;
    <D.2154>:
    sum = sum + i;
    i = i + 1;
    <D.2155>:
    if (i < n) goto <D.2154>; else goto <D.2152>;
    <D.2152>:
  }
  D.2157 = sum;
  return D.2157;
}
```

## GCC O1.c.021t.ssa

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.021t.ssa`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;
  unsigned int _7;

  <bb 2> :
  sum_3 = 0;
  n_5 = x_4(D) & 15;
  i_6 = 0;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_9 = sum_1 + i_2;
  i_10 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <sum_3(2), sum_9(3)>
  # i_2 = PHI <i_6(2), i_10(3)>
  if (i_2 < n_5)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  _7 = sum_1;
  return _7;

}
```

## GCC O1.c.034t.ccp1

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.034t.ccp1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;

  <bb 2> :
  n_5 = x_4(D) & 15;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_9 = sum_1 + i_2;
  i_10 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_9(3)>
  # i_2 = PHI <0(2), i_10(3)>
  if (i_2 < n_5)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.035t.forwprop1

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.035t.forwprop1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;

  <bb 2> :
  n_5 = x_4(D) & 15;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_9 = sum_1 + i_2;
  i_10 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_9(3)>
  # i_2 = PHI <0(2), i_10(3)>
  if (i_2 < n_5)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.036t.ethread

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.036t.ethread`。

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
  unsigned int n;
  unsigned int sum;

  <bb 2> :
  n_5 = x_4(D) & 15;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_9 = sum_1 + i_2;
  i_10 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_9(3)>
  # i_2 = PHI <0(2), i_10(3)>
  if (i_2 < n_5)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.039t.fre1

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.039t.fre1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;

  <bb 2> :
  n_5 = x_4(D) & 15;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_9 = sum_1 + i_2;
  i_10 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_9(3)>
  # i_2 = PHI <0(2), i_10(3)>
  if (i_2 < n_5)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.041t.mergephi1

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.041t.mergephi1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;

  <bb 2> :
  n_5 = x_4(D) & 15;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_9 = sum_1 + i_2;
  i_10 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_9(3)>
  # i_2 = PHI <0(2), i_10(3)>
  if (i_2 < n_5)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.042t.dse1

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.042t.dse1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;

  <bb 2> :
  n_5 = x_4(D) & 15;
  goto <bb 4>; [INV]

  <bb 3> :
  sum_9 = sum_1 + i_2;
  i_10 = i_2 + 1;

  <bb 4> :
  # sum_1 = PHI <0(2), sum_9(3)>
  # i_2 = PHI <0(2), i_10(3)>
  if (i_2 < n_5)
    goto <bb 3>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :
  return sum_1;

}
```

## GCC O1.c.254t.optimized

原始文件：`output/ssa-validation-20261118/08_loop_runtime/gcc/O1.c.254t.optimized`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

Removing basic block 5
Removing basic block 6
Removing basic block 7
Removing basic block 8
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;

  <bb 2> [local count: 118111600]:
  n_4 = x_3(D) & 15;
  if (n_4 != 0)
    goto <bb 3>; [89.00%]
  else
    goto <bb 4>; [11.00%]

  <bb 3> [local count: 955630225]:
  # sum_10 = PHI <sum_6(3), 0(2)>
  # i_12 = PHI <i_7(3), 0(2)>
  sum_6 = sum_10 + i_12;
  i_7 = i_12 + 1;
  if (n_4 != i_7)
    goto <bb 3>; [89.00%]
  else
    goto <bb 4>; [11.00%]

  <bb 4> [local count: 118111600]:
  # sum_11 = PHI <sum_6(3), n_4(2)>
  return sum_11;

}
```

