# 中文研究报告的编译与绘图

主文件是 `main.tex`，章节在 `sections/` 中。报告采用 ACM 的 `acmart` 期刊类和 `acmsmall` 版式，以 `nonacm` 模式排课程报告，署名可在主文件的 `author` 与 `shortauthors` 中修改。XeLaTeX 使用 Noto Serif CJK SC、Noto Sans CJK SC 和 Noto Sans Mono CJK SC，另需 acmart、xeCJK 及 TikZ。四张数据图已保存为矢量 PDF，提交顺序示意图由 LaTeX 绘制。[ACM 作者模板说明](https://www.acm.org/publications/authors/submissions)

进入 `report` 目录后连续运行两次：

```sh
xelatex -halt-on-error main.tex
xelatex -halt-on-error main.tex
```

重新生成图表时，保留源码包中的目录结构。下面两条命令从解压根目录执行，第一条按九个进程重算交叉对照及区间，第二条生成报告中的四张数据图。绘图使用 NumPy、Matplotlib 和中文字体。

```sh
python3 code/linear/cuda/control_effects.py analysis/linear/cuda/controls
python3 report/figures.py
```

三组主实验共附 21 份原始计时 CSV，每个形状的主对照各有 75 对批次。RTX 交叉对照另附 9 份逐批记录。源码包也收录所引用的设备内核、代表性反汇编、昇腾剖析摘要、TorchInductor 生成产物及 CPU 向量化对照。设备时间的单位为微秒，Host 选择函数为纳秒，GPU 等待插桩为周期/tile。
