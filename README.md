# 实验一：层次法设计组合电路（半加器/全加器）

本工程使用 Verilog HDL 进行层次化设计：
- `half_adder.v`：半加器
- `or2.v`：2 输入或门
- `full_adder_struct.v`：由两个半加器和一个或门组成的全加器
- `top_basys3.v`：开发板顶层（开关输入 + LED 输出）
- `tb_full_adder.v`：仿真测试文件（遍历 8 组输入）

## 逻辑关系
- `sum = a ^ b ^ cin`
- `cout = (a & b) | (cin & (a ^ b))`

## Vivado 2019.2 使用建议
1. 新建 RTL Project，器件选择 Basys3 对应器件（`xc7a35tcpg236-1`）。
2. 添加 `src/` 目录下源文件。
3. 仅做仿真时，将 `sim/tb_full_adder.v` 作为 Simulation Sources。
4. 上板时将 `top_basys3` 设为 Top Module。
5. 添加约束文件 `constraints/basys3_full_adder.xdc`。
6. 生成比特流并下载。

## 板上对应关系
- `SW0 -> a`
- `SW1 -> b`
- `SW2 -> cin`
- `LED0 -> sum`
- `LED1 -> cout`

上下拨动 SW0/SW1/SW2，观察 LED0/LED1 即可验证结果。
