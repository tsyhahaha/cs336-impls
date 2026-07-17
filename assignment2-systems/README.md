# Assignment 2 — Systems

Official repo: https://github.com/stanford-cs336/assignment2-systems

## Scope (implement yourself — NO AI)
- Benchmarking & profiling (FLOPs, memory, timing) of your Transformer
- Memory-efficient training (mixed precision, activation checkpointing, etc.)
- Distributed data-parallel training + communication optimization

## Notes
- Reuses your Assignment 1 model via the `cs336-basics` workspace dependency.
- Graded code lives in `cs336_systems/` (clone the official repo here first).

## Run tests (from repo root)
```bash
uv run pytest assignment2-systems/tests
```
