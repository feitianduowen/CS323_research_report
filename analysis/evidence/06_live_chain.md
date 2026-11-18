# 06_live_chain 的证据摘录

由 `build_evidence.py` 从已完成运行生成。仅省略 LLVM 文件头中的绝对路径；保留实际阶段名称，不把不同流水线视为等价。

## 源程序

原始文件：`code/ssa/cases/06_live_chain.c`。

```text
unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned a = x + 3;
    unsigned b = a * 7;
    unsigned c = b ^ flag;
    return c;
}
```

## LLVM 01_ssa

原始文件：`output/ssa-validation-20261118/06_live_chain/llvm/01_ssa.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %add = add i32 %x, 3
  %mul = mul i32 %add, 7
  %xor = xor i32 %mul, %flag
  ret i32 %xor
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

原始文件：`output/ssa-validation-20261118/06_live_chain/llvm/02_sccp.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %add = add i32 %x, 3
  %mul = mul i32 %add, 7
  %xor = xor i32 %mul, %flag
  ret i32 %xor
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

原始文件：`output/ssa-validation-20261118/06_live_chain/llvm/03_cfg.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %add = add i32 %x, 3
  %mul = mul i32 %add, 7
  %xor = xor i32 %mul, %flag
  ret i32 %xor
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

原始文件：`output/ssa-validation-20261118/06_live_chain/llvm/04_final.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %add = add i32 %x, 3
  %mul = mul i32 %add, 7
  %xor = xor i32 %mul, %flag
  ret i32 %xor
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

原始文件：`output/ssa-validation-20261118/06_live_chain/llvm/05_adce_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %add = add i32 %x, 3
  %mul = mul i32 %add, 7
  %xor = xor i32 %mul, %flag
  ret i32 %xor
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

原始文件：`output/ssa-validation-20261118/06_live_chain/llvm/06_gvn_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %add = add i32 %x, 3
  %mul = mul i32 %add, 7
  %xor = xor i32 %mul, %flag
  ret i32 %xor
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

原始文件：`output/ssa-validation-20261118/06_live_chain/llvm/07_memory.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noundef %p, ptr noundef %q) #0 {
entry:
  %0 = mul i32 %x, 7
  %mul = add i32 %0, 21
  %xor = xor i32 %mul, %flag
  ret i32 %xor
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

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.006t.gimple`。

```text
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int D.2153;
  unsigned int a;
  unsigned int b;
  unsigned int c;

  a = x + 3;
  b = a * 7;
  c = b ^ flag;
  D.2153 = c;
  return D.2153;
}
```

## GCC O1.c.021t.ssa

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.021t.ssa`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;
  unsigned int _6;

  <bb 2> :
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  _6 = c_5;
  return _6;

}
```

## GCC O1.c.034t.ccp1

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.034t.ccp1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;

  <bb 2> :
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  return c_5;

}
```

## GCC O1.c.035t.forwprop1

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.035t.forwprop1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;

  <bb 2> :
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  return c_5;

}
```

## GCC O1.c.036t.ethread

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.036t.ethread`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

;; 1 loops found
;;
;; Loop 0
;;  header 0, latch 1
;;  depth 0, outer -1
;;  nodes: 0 1 2
;; 2 succs { 1 }
unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;

  <bb 2> :
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  return c_5;

}
```

## GCC O1.c.039t.fre1

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.039t.fre1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;

  <bb 2> :
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  return c_5;

}
```

## GCC O1.c.041t.mergephi1

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.041t.mergephi1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;

  <bb 2> :
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  return c_5;

}
```

## GCC O1.c.042t.dse1

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.042t.dse1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;

  <bb 2> :
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  return c_5;

}
```

## GCC O1.c.254t.optimized

原始文件：`output/ssa-validation-20261118/06_live_chain/gcc/O1.c.254t.optimized`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int c;
  unsigned int b;
  unsigned int a;

  <bb 2> [local count: 1073741824]:
  a_2 = x_1(D) + 3;
  b_3 = a_2 * 7;
  c_5 = b_3 ^ flag_4(D);
  return c_5;

}
```

