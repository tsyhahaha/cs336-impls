"""Smoke tests for the shared package (safe to keep; not graded)."""

from cs336_common import seed
from cs336_common.timer import timer


def test_seed_returns_value() -> None:
    assert seed(123) == 123


def test_timer_runs() -> None:
    with timer("noop"):
        pass
