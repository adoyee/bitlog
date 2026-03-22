# bitlog

个人学习笔记仓库，覆盖数字电路、Verilog、组成原理、体系结构。

## 目录结构

```
bitlog/
├── digital/             # 数字电路基础
│   ├── notes/           # 笔记
│   └── labs/            # 配套仿真练习
│
├── verilog/             # Verilog HDL
│   ├── notes/           # 笔记
│   ├── basics/          # 语法练习代码
│   ├── combinational/   # 组合逻辑小模块
│   ├── sequential/      # 时序逻辑小模块
│   └── projects/        # 稍大的综合练习
│
├── comp-org/            # 计算机组成原理
│   └── notes/
│
├── arch/                # 计算机体系结构
│   └── notes/
│
└── tools/               # 辅助工具（非核心）
    ├── ivrun.sh         # 一键编译运行（Icarus Verilog）
    └── templates/       # Verilog 模块 / Testbench / cocotb 模板
```

## 工具链

| 工具 | 用途 |
|------|------|
| [Icarus Verilog](https://github.com/steveicarus/iverilog) | Verilog 编译与仿真 |
| [GTKWave](https://gtkwave.sourceforge.net/) | 波形查看 |
| [Yosys](https://github.com/YosysHQ/yosys) | 逻辑综合 |
| [Verilator](https://www.veripool.org/verilator/) | 高速仿真 / Lint |
| [cocotb](https://www.cocotb.org/) | Python 驱动的验证框架 |
