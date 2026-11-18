# 10_memory_restrict 的证据摘录

由 `build_evidence.py` 从已完成运行生成。仅省略 LLVM 文件头中的绝对路径；保留实际阶段名称，不把不同流水线视为等价。

## 源程序

原始文件：`code/ssa/cases/10_memory_restrict.c`。

```text
unsigned example(unsigned x, unsigned flag,
                 unsigned *restrict p, unsigned *restrict q) {
    *p = 3;
    *q = 7;
    return *p;
}
```

## LLVM 01_ssa

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/01_ssa.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
  store i32 3, ptr %p, align 4
  store i32 7, ptr %q, align 4
  %0 = load i32, ptr %p, align 4
  ret i32 %0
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

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/02_sccp.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
  store i32 3, ptr %p, align 4
  store i32 7, ptr %q, align 4
  %0 = load i32, ptr %p, align 4
  ret i32 %0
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

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/03_cfg.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
  store i32 3, ptr %p, align 4
  store i32 7, ptr %q, align 4
  %0 = load i32, ptr %p, align 4
  ret i32 %0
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

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/04_final.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
  store i32 3, ptr %p, align 4
  store i32 7, ptr %q, align 4
  %0 = load i32, ptr %p, align 4
  ret i32 %0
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

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/05_adce_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
  store i32 3, ptr %p, align 4
  store i32 7, ptr %q, align 4
  %0 = load i32, ptr %p, align 4
  ret i32 %0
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

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/06_gvn_only.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
  store i32 3, ptr %p, align 4
  store i32 7, ptr %q, align 4
  ret i32 3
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

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/07_memory.ll`。

```text
; ModuleID = [local path omitted]
source_filename = "[local path omitted]"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
  store i32 3, ptr %p, align 4
  store i32 7, ptr %q, align 4
  ret i32 3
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

## LLVM MemorySSA 分析

原始文件：`output/ssa-validation-20261118/10_memory_restrict/llvm/memoryssa-analysis.txt`。

```text
MemorySSA for function: example
; Function Attrs: noinline nounwind uwtable
define dso_local i32 @example(i32 noundef %x, i32 noundef %flag, ptr noalias noundef %p, ptr noalias noundef %q) #0 {
entry:
; 1 = MemoryDef(liveOnEntry)
  store i32 3, ptr %p, align 4
; 2 = MemoryDef(1)
  store i32 7, ptr %q, align 4
; MemoryUse(1)
  %0 = load i32, ptr %p, align 4
  ret i32 %0
}
```

## GCC O1.c.006t.gimple

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.006t.gimple`。

```text
unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  unsigned int D.2150;

  *p = 3;
  *q = 7;
  D.2150 = *p;
  return D.2150;
}
```

## GCC O1.c.021t.ssa

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.021t.ssa`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  unsigned int _6;

  <bb 2> :
  *p_2(D) = 3;
  *q_4(D) = 7;
  _6 = *p_2(D);
  return _6;

}
```

## GCC O1.c.034t.ccp1

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.034t.ccp1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  unsigned int _6;

  <bb 2> :
  *p_2(D) = 3;
  *q_4(D) = 7;
  _6 = *p_2(D);
  return _6;

}
```

## GCC O1.c.035t.forwprop1

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.035t.forwprop1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  unsigned int _6;

  <bb 2> :
  *p_2(D) = 3;
  *q_4(D) = 7;
  _6 = *p_2(D);
  return _6;

}
```

## GCC O1.c.036t.ethread

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.036t.ethread`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

;; 1 loops found
;;
;; Loop 0
;;  header 0, latch 1
;;  depth 0, outer -1
;;  nodes: 0 1 2
;; 2 succs { 1 }
unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  unsigned int _6;

  <bb 2> :
  *p_2(D) = 3;
  *q_4(D) = 7;
  _6 = *p_2(D);
  return _6;

}
```

## GCC O1.c.039t.fre1

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.039t.fre1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  <bb 2> :
  *p_2(D) = 3;
  *q_4(D) = 7;
  return 3;

}
```

## GCC O1.c.041t.mergephi1

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.041t.mergephi1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  <bb 2> :
  *p_2(D) = 3;
  *q_4(D) = 7;
  return 3;

}
```

## GCC O1.c.042t.dse1

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.042t.dse1`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  <bb 2> :
  *p_2(D) = 3;
  *q_4(D) = 7;
  return 3;

}
```

## GCC O1.c.254t.optimized

原始文件：`output/ssa-validation-20261118/10_memory_restrict/gcc/O1.c.254t.optimized`。

```text
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * restrict p, unsigned int * restrict q)
{
  <bb 2> [local count: 1073741824]:
  *p_2(D) = 3;
  *q_4(D) = 7;
  return 3;

}
```

