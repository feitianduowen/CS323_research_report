# 04_unknown_edge 的证据摘录

由 `build_evidence.py` 从已完成运行生成。仅省略 LLVM 文件头中的绝对路径；保留实际阶段名称，不把不同流水线视为等价。

## 源程序

原始文件：`code/ssa/cases/04_unknown_edge.c`。

```text
unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned a, b;
    if (flag) a = 3;
    else a = 4;
    if (a == 3) b = 11;
    else b = x;
    return b + 1;
}
```

## LLVM 01_ssa

原始文件：`output/ssa-validation-20261118/04_unknown_edge/llvm/01_ssa.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool = icmp ne i32 %flag, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; preds = %entry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %a.0 = phi i32 [ 3, %if.then ], [ 4, %if.else ]
  %cmp = icmp eq i32 %a.0, 3
  br i1 %cmp, label %if.then1, label %if.else2

if.then1:                                         ; preds = %if.end
  br label %if.end3

if.else2:                                         ; preds = %if.end
  br label %if.end3

if.end3:                                          ; preds = %if.else2, %if.then1
  %b.0 = phi i32 [ 11, %if.then1 ], [ %x, %if.else2 ]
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
```

## LLVM 02_sccp

原始文件：`output/ssa-validation-20261118/04_unknown_edge/llvm/02_sccp.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool = icmp ne i32 %flag, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; preds = %entry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %a.0 = phi i32 [ 3, %if.then ], [ 4, %if.else ]
  %cmp = icmp eq i32 %a.0, 3
  br i1 %cmp, label %if.then1, label %if.else2

if.then1:                                         ; preds = %if.end
  br label %if.end3

if.else2:                                         ; preds = %if.end
  br label %if.end3

if.end3:                                          ; preds = %if.else2, %if.then1
  %b.0 = phi i32 [ 11, %if.then1 ], [ %x, %if.else2 ]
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
```

## LLVM 03_cfg

原始文件：`output/ssa-validation-20261118/04_unknown_edge/llvm/03_cfg.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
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
```

## LLVM 04_final

原始文件：`output/ssa-validation-20261118/04_unknown_edge/llvm/04_final.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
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
```

## LLVM 05_adce_only

原始文件：`output/ssa-validation-20261118/04_unknown_edge/llvm/05_adce_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool = icmp ne i32 %flag, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; preds = %entry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %a.0 = phi i32 [ 3, %if.then ], [ 4, %if.else ]
  %cmp = icmp eq i32 %a.0, 3
  br i1 %cmp, label %if.then1, label %if.else2

if.then1:                                         ; preds = %if.end
  br label %if.end3

if.else2:                                         ; preds = %if.end
  br label %if.end3

if.end3:                                          ; preds = %if.else2, %if.then1
  %b.0 = phi i32 [ 11, %if.then1 ], [ %x, %if.else2 ]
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
```

## LLVM 06_gvn_only

原始文件：`output/ssa-validation-20261118/04_unknown_edge/llvm/06_gvn_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool = icmp ne i32 %flag, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; preds = %entry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %a.0 = phi i32 [ 3, %if.then ], [ 4, %if.else ]
  %cmp = icmp eq i32 %a.0, 3
  br i1 %cmp, label %if.then1, label %if.else2

if.then1:                                         ; preds = %if.end
  br label %if.end3

if.else2:                                         ; preds = %if.end
  br label %if.end3

if.end3:                                          ; preds = %if.else2, %if.then1
  %b.0 = phi i32 [ 11, %if.then1 ], [ %x, %if.else2 ]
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
```

## LLVM 07_memory

原始文件：`output/ssa-validation-20261118/04_unknown_edge/llvm/07_memory.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool.not.not = icmp eq i32 %flag, 0
  br label %if.then

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; No predecessors!
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br i1 %tobool.not.not, label %if.else2, label %if.then1

if.then1:                                         ; preds = %if.end
  br label %if.end3

if.else2:                                         ; preds = %if.end
  %0 = add i32 %x, 1
  br label %if.end3

if.end3:                                          ; preds = %if.else2, %if.then1
  %b.0 = phi i32 [ 12, %if.then1 ], [ %0, %if.else2 ]
  ret i32 %b.0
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
```

## GCC O1.c.006t.gimple

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.006t.gimple`。

```text
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int D.2158;
  unsigned int a;
  unsigned int b;

  if (flag != 0) goto <D.2152>; else goto <D.2153>;
  <D.2152>:
  a = 3;
  goto <D.2154>;
  <D.2153>:
  a = 4;
  <D.2154>:
  if (a == 3) goto <D.2155>; else goto <D.2156>;
  <D.2155>:
  b = 11;
  goto <D.2157>;
  <D.2156>:
  b = x;
  <D.2157>:
  D.2158 = b + 1;
  return D.2158;
}
```

## GCC O1.c.021t.ssa

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.021t.ssa`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int _9;

  <bb 2> :
  if (flag_3(D) != 0)
    goto <bb 3>; [INV]
  else
    goto <bb 4>; [INV]

  <bb 3> :
  a_5 = 3;
  goto <bb 5>; [INV]

  <bb 4> :
  a_4 = 4;

  <bb 5> :
  # a_1 = PHI <a_5(3), a_4(4)>
  if (a_1 == 3)
    goto <bb 6>; [INV]
  else
    goto <bb 7>; [INV]

  <bb 6> :
  b_8 = 11;
  goto <bb 8>; [INV]

  <bb 7> :
  b_7 = x_6(D);

  <bb 8> :
  # b_2 = PHI <b_8(6), b_7(7)>
  _9 = b_2 + 1;
  return _9;

}
```

## GCC O1.c.034t.ccp1

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.034t.ccp1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

Removing basic block 3
Removing basic block 6
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int _9;

  <bb 2> :
  if (flag_3(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # a_1 = PHI <3(2), 4(3)>
  if (a_1 == 3)
    goto <bb 6>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :

  <bb 6> :
  # b_2 = PHI <11(4), x_6(D)(5)>
  _9 = b_2 + 1;
  return _9;

}
```

## GCC O1.c.035t.forwprop1

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.035t.forwprop1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int _9;

  <bb 2> :
  if (flag_3(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # a_1 = PHI <3(2), 4(3)>
  if (a_1 == 3)
    goto <bb 6>; [INV]
  else
    goto <bb 5>; [INV]

  <bb 5> :

  <bb 6> :
  # b_2 = PHI <11(4), x_6(D)(5)>
  _9 = b_2 + 1;
  return _9;

}
```

## GCC O1.c.036t.ethread

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.036t.ethread`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

;; 1 loops found
;;
;; Loop 0
;;  header 0, latch 1
;;  depth 0, outer -1
;;  nodes: 0 1 2 3 4 5 6
;; 2 succs { 4 3 }
;; 3 succs { 4 }
;; 4 succs { 6 5 }
;; 5 succs { 6 }
;; 6 succs { 1 }
Removing basic block 4

SSA replacement table
N_i -> { O_1 ... O_j } means that N_i replaces O_1, ..., O_j

a_4 -> { a_1 }
a_5 -> { a_1 }

SSA names to release after updating the SSA web

a_1 
Incremental SSA update started at block: 2
Number of blocks in CFG: 9
Number of blocks to update: 4 ( 44%)


Removing basic block 3
Removing basic block 5
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int _9;

  <bb 2> :
  if (flag_3(D) != 0)
    goto <bb 3>; [INV]
  else
    goto <bb 4>; [INV]

  <bb 3> :
  # a_4 = PHI <3(2)>
  goto <bb 5>; [100.00%]

  <bb 4> :
  # a_5 = PHI <4(2)>

  <bb 5> :
  # b_2 = PHI <11(3), x_6(D)(4)>
  _9 = b_2 + 1;
  return _9;

}
```

## GCC O1.c.039t.fre1

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.039t.fre1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

Removing basic block 3
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int _9;

  <bb 2> :
  if (flag_3(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_2 = PHI <11(2), x_6(D)(3)>
  _9 = b_2 + 1;
  return _9;

}
```

## GCC O1.c.041t.mergephi1

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.041t.mergephi1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int _9;

  <bb 2> :
  if (flag_3(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_2 = PHI <11(2), x_6(D)(3)>
  _9 = b_2 + 1;
  return _9;

}
```

## GCC O1.c.042t.dse1

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.042t.dse1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int _9;

  <bb 2> :
  if (flag_3(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_2 = PHI <11(2), x_6(D)(3)>
  _9 = b_2 + 1;
  return _9;

}
```

## GCC O1.c.254t.optimized

原始文件：`output/ssa-validation-20261118/04_unknown_edge/gcc/O1.c.254t.optimized`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

Removing basic block 3
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _4;

  <bb 2> [local count: 1073741824]:
  if (flag_2(D) != 0)
    goto <bb 3>; [50.00%]
  else
    goto <bb 4>; [50.00%]

  <bb 3> [local count: 536870912]:

  <bb 4> [local count: 1073741824]:
  # b_1 = PHI <11(3), x_3(D)(2)>
  _4 = b_1 + 1;
  return _4;

}
```

