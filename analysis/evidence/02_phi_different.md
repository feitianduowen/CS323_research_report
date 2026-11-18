# 02_phi_different 的证据摘录

由 `build_evidence.py` 从已完成运行生成。仅省略 LLVM 文件头中的绝对路径；保留实际阶段名称，不把不同流水线视为等价。

## 源程序

原始文件：`code/ssa/cases/02_phi_different.c`。

```text
unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned b;
    if (flag) b = 7;
    else b = 9;
    return b * 2;
}
```

## LLVM 01_ssa

原始文件：`output/ssa-validation-20261118/02_phi_different/llvm/01_ssa.ll`。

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
  %b.0 = phi i32 [ 7, %if.then ], [ 9, %if.else ]
  %mul = mul i32 %b.0, 2
  ret i32 %mul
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

原始文件：`output/ssa-validation-20261118/02_phi_different/llvm/02_sccp.ll`。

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
  %b.0 = phi i32 [ 7, %if.then ], [ 9, %if.else ]
  %mul = mul nuw nsw i32 %b.0, 2
  ret i32 %mul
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

原始文件：`output/ssa-validation-20261118/02_phi_different/llvm/03_cfg.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool = icmp ne i32 %flag, 0
  %. = select i1 %tobool, i32 7, i32 9
  %mul = mul nuw nsw i32 %., 2
  ret i32 %mul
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

原始文件：`output/ssa-validation-20261118/02_phi_different/llvm/04_final.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool = icmp ne i32 %flag, 0
  %. = select i1 %tobool, i32 7, i32 9
  %mul = mul nuw nsw i32 %., 2
  ret i32 %mul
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

原始文件：`output/ssa-validation-20261118/02_phi_different/llvm/05_adce_only.ll`。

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
  %b.0 = phi i32 [ 7, %if.then ], [ 9, %if.else ]
  %mul = mul i32 %b.0, 2
  ret i32 %mul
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

原始文件：`output/ssa-validation-20261118/02_phi_different/llvm/06_gvn_only.ll`。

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
  %b.0 = phi i32 [ 7, %if.then ], [ 9, %if.else ]
  %mul = mul i32 %b.0, 2
  ret i32 %mul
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

原始文件：`output/ssa-validation-20261118/02_phi_different/llvm/07_memory.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %tobool.not = icmp eq i32 %flag, 0
  br i1 %tobool.not, label %if.else, label %if.then

if.then:                                          ; preds = %entry
  br label %if.end

if.else:                                          ; preds = %entry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %b.0 = phi i32 [ 14, %if.then ], [ 18, %if.else ]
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

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.006t.gimple`。

```text
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int D.2154;
  unsigned int b;

  if (flag != 0) goto <D.2151>; else goto <D.2152>;
  <D.2151>:
  b = 7;
  goto <D.2153>;
  <D.2152>:
  b = 9;
  <D.2153>:
  D.2154 = b * 2;
  return D.2154;
}
```

## GCC O1.c.021t.ssa

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.021t.ssa`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _5;

  <bb 2> :
  if (flag_2(D) != 0)
    goto <bb 3>; [INV]
  else
    goto <bb 4>; [INV]

  <bb 3> :
  b_4 = 7;
  goto <bb 5>; [INV]

  <bb 4> :
  b_3 = 9;

  <bb 5> :
  # b_1 = PHI <b_4(3), b_3(4)>
  _5 = b_1 * 2;
  return _5;

}
```

## GCC O1.c.034t.ccp1

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.034t.ccp1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

Removing basic block 3
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _5;

  <bb 2> :
  if (flag_2(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_1 = PHI <7(2), 9(3)>
  _5 = b_1 * 2;
  return _5;

}
```

## GCC O1.c.035t.forwprop1

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.035t.forwprop1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _5;

  <bb 2> :
  if (flag_2(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_1 = PHI <7(2), 9(3)>
  _5 = b_1 * 2;
  return _5;

}
```

## GCC O1.c.036t.ethread

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.036t.ethread`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

;; 1 loops found
;;
;; Loop 0
;;  header 0, latch 1
;;  depth 0, outer -1
;;  nodes: 0 1 2 3 4
;; 2 succs { 4 3 }
;; 3 succs { 4 }
;; 4 succs { 1 }
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _5;

  <bb 2> :
  if (flag_2(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_1 = PHI <7(2), 9(3)>
  _5 = b_1 * 2;
  return _5;

}
```

## GCC O1.c.039t.fre1

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.039t.fre1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _5;

  <bb 2> :
  if (flag_2(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_1 = PHI <7(2), 9(3)>
  _5 = b_1 * 2;
  return _5;

}
```

## GCC O1.c.041t.mergephi1

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.041t.mergephi1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _5;

  <bb 2> :
  if (flag_2(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_1 = PHI <7(2), 9(3)>
  _5 = b_1 * 2;
  return _5;

}
```

## GCC O1.c.042t.dse1

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.042t.dse1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _5;

  <bb 2> :
  if (flag_2(D) != 0)
    goto <bb 4>; [INV]
  else
    goto <bb 3>; [INV]

  <bb 3> :

  <bb 4> :
  # b_1 = PHI <7(2), 9(3)>
  _5 = b_1 * 2;
  return _5;

}
```

## GCC O1.c.254t.optimized

原始文件：`output/ssa-validation-20261118/02_phi_different/gcc/O1.c.254t.optimized`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

Removing basic block 3
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int _3;

  <bb 2> [local count: 1073741824]:
  if (flag_2(D) != 0)
    goto <bb 3>; [50.00%]
  else
    goto <bb 4>; [50.00%]

  <bb 3> [local count: 536870912]:

  <bb 4> [local count: 1073741824]:
  # b_1 = PHI <7(3), 9(2)>
  _3 = b_1 * 2;
  return _3;

}
```

