"""Shared utilities for the CS336 assignments.

IMPORTANT — course policy:
    Do NOT place graded / from-scratch primitives here (Linear, attention,
    RoPE, BPE, AdamW, cross-entropy, etc.). Those must be implemented by hand
    inside each assignment. This package is only for non-graded plumbing that
    is genuinely reused: logging, config loading, checkpoint I/O, timing, and
    plotting helpers.
"""

__all__ = ["seed", "timer"]

from .seed import seed_everything as seed
from .timer import timer
