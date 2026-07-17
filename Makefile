.DEFAULT_GOAL := help
ASSIGNMENTS := assignment1-basics assignment2-systems assignment3-scaling assignment4-data assignment5-alignment

.PHONY: help setup-all test-all $(ASSIGNMENTS) $(addprefix test-,$(ASSIGNMENTS)) clean

help: ## Show this help
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-24s\033[0m %s\n", $$1, $$2}'

# Each assignment is a SELF-CONTAINED uv project: we cd into it and use its
# own pyproject.toml / uv.lock / Python pin.

setup-all: ## uv sync every assignment (creates each per-assignment venv)
	@for a in $(ASSIGNMENTS); do \
		echo "==> uv sync $$a"; \
		(cd $$a && uv sync) || exit 1; \
	done

# Per-assignment install, e.g. `make assignment1-basics`
$(ASSIGNMENTS): ## Install a single assignment (uv sync inside it)
	cd $@ && uv sync

# Per-assignment tests, e.g. `make test-assignment1-basics`
test-%: ## Run tests for one assignment (make test-<dir>)
	cd $* && uv run pytest

test-all: ## Run tests across every assignment
	@for a in $(ASSIGNMENTS); do \
		echo "==> pytest $$a"; \
		(cd $$a && uv run pytest) || exit 1; \
	done

clean: ## Remove caches and build artifacts (keeps .venv and uv.lock)
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name '.pytest_cache' -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name '.ruff_cache' -exec rm -rf {} + 2>/dev/null || true
