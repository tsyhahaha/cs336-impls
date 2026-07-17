# Assignment 4 — Data

Official repo: https://github.com/stanford-cs336/assignment4-data

## Scope (implement yourself — NO AI)
- Extract text from Common Crawl (WARC) data
- Language ID + quality filtering + harmful-content filtering
- Exact and fuzzy (MinHash/LSH) deduplication

## Notes
- Add heavy deps (fasttext, resiliparse, mmh3) to `pyproject.toml` as needed.
- Graded code lives in `cs336_data/` (clone the official repo here first).

## Run tests (from repo root)
```bash
uv run pytest assignment4-data/tests
```
