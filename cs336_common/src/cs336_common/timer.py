"""Lightweight timing helper (non-graded)."""

from __future__ import annotations

import time
from collections.abc import Iterator
from contextlib import contextmanager


@contextmanager
def timer(label: str = "block") -> Iterator[None]:
    """Context manager that prints wall-clock time for a code block.

    Example:
        with timer("bpe-train"):
            train_bpe(...)
    """
    start = time.perf_counter()
    try:
        yield
    finally:
        elapsed = time.perf_counter() - start
        print(f"[timer] {label}: {elapsed:.3f}s")
