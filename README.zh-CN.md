# CS336 — 从零构建语言模型（个人实现）

[English](./README.md) | 简体中文

本仓库是 [Stanford CS336](https://cs336.stanford.edu) 五个作业的从零实现，采用单一 `uv` workspace（工作区）统一管理。

> ### ⚠️ 课程政策
> CS336 **禁止使用任何 AI 工具来实现作业的任何部分**（不允许编码 Agent，也不允许 AI 自动补全）。
> 每个 `cs336_*` 包中被评分的、需要从零实现的代码都必须手写完成。
> 在本仓库中，AI 的协助范围**仅限于非评分的辅助部分**：仓库结构、工程化工具、`configs/`、`scripts/` 和文档。

## 目录结构

```
cs336-HW-impl/
├── pyproject.toml          # 根目录：仅存放仓库级开发工具（不是 uv workspace）
├── Makefile                # make setup-all / test-all / <作业名> / test-<作业名>
├── cs336_common/           # 可选的「非评分」共享工具（随机种子、计时器等）
├── assignment1-basics/     # 独立的官方仓库：BPE、Transformer LM、AdamW、训练循环
├── assignment2-systems/    # 性能分析、显存优化、分布式训练
├── assignment3-scaling/    # 缩放定律、计算最优预算
├── assignment4-data/       # 数据抽取、过滤、去重
└── assignment5-alignment/  # SFT + 强化学习对齐
```

每个 `assignmentX-*/` 目录都是一个**自包含的官方 CS336 仓库**，拥有各自独立的
`pyproject.toml`、`uv.lock` 和 Python 版本约束。每个目录里包含：
- `cs336_*` —— **需要你手写实现**的包（骨架代码里会 `raise NotImplementedError`）
- `tests/` —— 官方提供的 pytest 测试 + `tests/adapters.py`（把你的实现接到这里）
- `README.md` —— 我写的说明 / 任务清单（官方 README 已另存为 `README.official.md`）
- `configs/`、`scripts/` —— 实验配置和运行脚本

## 如何开发某个作业

所有命令都在**作业目录内部**执行（每个作业环境自包含）：

```bash
cd assignment1-basics
uv sync                     # 创建该作业专属的虚拟环境（会安装 torch 等）
uv run pytest -k linear     # 边实现边跑指定测试
uv run pytest               # 跑整个测试套件
```

在 `cs336_basics/` 里手写实现，通过 `tests/adapters.py` 把每个组件接进去
（例如 `run_linear`、`run_rope`、`run_train_bpe`、`get_adamw_cls` 等），
反复迭代直到测试全绿。在你填好对应 adapter 之前，测试会以 `NotImplementedError` 失败。

### 便捷命令（在仓库根目录执行）

| 命令 | 作用 |
| --- | --- |
| `make <作业目录名>` | 对单个作业执行 `uv sync`，例如 `make assignment1-basics` |
| `make test-<作业目录名>` | 只运行单个作业的测试，例如 `make test-assignment1-basics` |
| `make setup-all` | 对所有作业执行 `uv sync` |
| `make test-all` | 运行所有作业的测试 |
| `make clean` | 清理缓存 |

## 当前状态

| 作业 | 环境已装 | 说明 |
| --- | --- | --- |
| assignment1-basics | ✅ | 可以开始实现（已接好 48 个测试） |
| assignment2-systems | ⬜ | 开始做时执行 `cd assignment2-systems && uv sync` |
| assignment3-scaling | ⬜ | 同上 |
| assignment4-data | ⬜ | 同上 |
| assignment5-alignment | ⬜ | 同上 |

## 工作流程建议

1. **先看作业目录下的 README。** 每个 `assignmentX-*/README.md` 列出了该作业需要从零实现的内容清单以及官方仓库链接。
2. **手写实现放进 `cs336_*` 包。** 例如作业一的实现写在 `assignment1-basics/cs336_basics/` 中；这部分是被评分的，必须自己写。
3. **用测试驱动开发。** 官方 `tests/adapters.py` 会调用你的实现，边写边跑 `uv run pytest` 直到测试全绿。
4. **实验用配置驱动。** 把超参数放进 `configs/`，训练/评估脚本放进 `scripts/`，避免把参数硬编码在代码里（作业一的 leaderboard 和作业三的缩放定律扫描尤其需要这一点）。

## 为什么用「自包含」而不是单一 workspace？

官方各仓库各自锁定了不同的依赖版本、Python 版本和构建后端。强行合并进一个
`uv` workspace 会导致版本/Python 冲突，也会让拉取上游更新变得麻烦。保持彼此独立
既与课程评分方式一致，也让每个环境都可复现。

## 目录职责边界（重要）

- `cs336_*/`（如 `cs336_basics`）：**评分代码，必须手写，禁止 AI。**
- `cs336_common/`：**共享的非评分工具**，可用 AI 协助。不要把需要评分的核心组件（Linear、attention、RoPE、BPE、AdamW 等）放进这里。
- `configs/`、`scripts/`、各类 `README`：非评分的工程/文档部分，可用 AI 协助。

## 本仓库遵循的「优雅」原则

- **单一工作区、统一工具链**（ruff + mypy + pytest）覆盖全部 5 个作业。
- **共享 `cs336_common`** 存放真正被复用的非评分工具。
- **后置作业复用前置作业**（例如作业二依赖 `cs336-basics`），通过 workspace 直接引用，而不是复制粘贴模型代码。
- **实验配置化**：超参数写在 `configs/`，运行脚本保持轻薄放在 `scripts/`。
- **可复现性**：提交 `uv.lock`、提供随机种子工具、每次 push 触发 CI。
