.PHONY: test lint format typecheck all clean

# Run all checks
all: lint typecheck test

# Run tests
test:
	uv run pytest tests/

# Run linting
lint:
	uv run ruff check src/ tests/

# Format code
format:
	uv run ruff format src/ tests/

# Type checking
typecheck:
	uv run mypy src/

# Install pre-commit hooks
hooks:
	uv run pre-commit install

# Clean build artifacts
clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".mypy_cache" -exec rm -rf {} +
	find . -type d -name ".ruff_cache" -exec rm -rf {} +
