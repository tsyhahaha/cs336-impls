# Assignment 1 — Basics

Official repo: https://github.com/stanford-cs336/assignment1-basics

## Scope (from-scratch, implement yourself — NO AI)
1. Byte-Pair Encoding (BPE) tokenizer — train / encode / decode
2. Decoder-only Transformer LM — Linear, Embedding, RMSNorm, SwiGLU FFN,
   RoPE, softmax, scaled dot-product attention, causal MHA, Transformer block
3. Cross-entropy loss + AdamW optimizer
4. Training loop with checkpoint save/load, LR schedule, gradient clipping
5. Experiments: train on TinyStories, then OpenWebText (leaderboard)

## Setup
Clone the official student repo *into this directory* (it provides
`cs336_basics/` skeleton + `tests/` with adapters):

```bash
# from repo root
git clone https://github.com/stanford-cs336/assignment1-basics tmp-a1
# move its contents in, or work inside and keep this README/configs/scripts
```

## Run tests (from repo root)
```bash
uv run pytest assignment1-basics/tests
```

## Layout
- `cs336_basics/` — your graded, from-scratch implementation (after cloning)
- `configs/`      — hyperparameter configs (AI-safe, non-graded)
- `scripts/`      — train / tokenize / generate / eval runners (AI-safe)
- `tests/`        — provided pytest suite + `adapters.py`

> Policy reminder: keep AI assistance to `configs/`, `scripts/`, and docs.
> All of `cs336_basics/*` must be written by hand.
