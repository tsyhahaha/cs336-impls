# CS336 — Language Modeling from Scratch (my implementations)

English | [简体中文](./README.zh-CN.md)

From-scratch implementations of the five [Stanford CS336](https://cs336.stanford.edu)
assignments, organized as a single `uv` workspace.

> ### ⚠️ Course policy
> CS336 **prohibits using AI tools to implement any part of the assignments**
> (no coding agents, no AI autocomplete). All graded, from-scratch code in each
> `cs336_*` package must be written by hand. In this repo, AI assistance is
> scoped to non-graded plumbing only: repo structure, tooling, `configs/`,
> `scripts/`, and docs.

## Layout

```
cs336-HW-impl/
├── pyproject.toml          # root: repo-level dev tooling only (NOT a uv workspace)
├── Makefile                # make setup-all / test-all / <assignment> / test-<assignment>
├── cs336_common/           # OPTIONAL shared NON-graded utils (seed, timer, ...)
├── assignment1-basics/     # self-contained official repo: BPE, Transformer LM, AdamW
├── assignment2-systems/    # profiling, memory optimization, distributed training
├── assignment3-scaling/    # scaling laws, compute-optimal budgets
├── assignment4-data/       # data extraction, filtering, dedup
└── assignment5-alignment/  # SFT + RL alignment
```

Each `assignmentX-*/` folder is a **self-contained official CS336 repo** with its
own `pyproject.toml`, `uv.lock`, and Python pin. Inside each you'll find:
- `cs336_*` — the package **you implement by hand** (stubs raise `NotImplementedError`)
- `tests/` — the provided pytest suite + `tests/adapters.py` (wire your code here)
- `README.md` — my notes / task checklist (official README kept as `README.official.md`)
- `configs/`, `scripts/` — experiment configs and runners

## How to work on an assignment

Everything runs **inside** the assignment folder (self-contained env):

```bash
cd assignment1-basics
uv sync                     # create the per-assignment venv (installs torch etc.)
uv run pytest -k linear     # run a specific test while you implement
uv run pytest               # run the whole suite
```

Implement in `cs336_basics/`, connect each piece via `tests/adapters.py`
(e.g. `run_linear`, `run_rope`, `run_train_bpe`, `get_adamw_cls`, ...), and
iterate until tests go green. Tests fail with `NotImplementedError` until you
fill in the corresponding adapter.

### Convenience targets (from repo root)

```bash
make assignment1-basics         # uv sync a single assignment
make test-assignment1-basics    # run a single assignment's tests
make setup-all                  # uv sync every assignment
make test-all                   # run every assignment's tests
```

## Status

| Assignment | Env synced | Notes |
| --- | --- | --- |
| assignment1-basics | ✅ | ready to implement (48 tests wired) |
| assignment2-systems | ⬜ | `cd assignment2-systems && uv sync` when you start it |
| assignment3-scaling | ⬜ | same |
| assignment4-data | ⬜ | same |
| assignment5-alignment | ⬜ | same |

## Why self-contained instead of one big workspace?
The official repos each pin their own dependency versions, Python version, and
build backend. Forcing them into a single `uv` workspace causes version/Python
conflicts and makes pulling upstream updates painful. Keeping them independent
matches how the course grades them and keeps each environment reproducible.

## Course policy reminder
All graded code in each `cs336_*` package must be written **by hand** — no AI
implementation (see each folder's `AGENTS.md`). AI help is limited to concepts,
debugging guidance, code review, and non-graded plumbing (`configs/`, `scripts/`,
docs, and `cs336_common`).
