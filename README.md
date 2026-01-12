# Cohere

A Python project with Claude Code integration, GitHub Actions CI/CD, and MCP server support.

## Setup

### Prerequisites
- Python 3.10+
- [uv](https://github.com/astral-sh/uv) package manager

### Installation

```bash
# Clone the repository
git clone <repo-url>
cd Cohere

# Install dependencies
uv sync

# Copy environment template and fill in your values
cp .env.example .env
```

### Development

```bash
# Run tests
uv run pytest

# Lint and format
uv run ruff check src/
uv run ruff format src/

# Type check
uv run mypy src/

# Install pre-commit hooks
uv run pre-commit install
```

## Project Structure

```
Cohere/
├── src/cohere/          # Main package
├── tests/               # Test suite
├── .claude/             # Claude Code configuration
├── .github/workflows/   # GitHub Actions CI/CD
└── .mcp.json            # MCP server configuration
```

## GitHub Actions

This project includes automated workflows:
- **test.yml**: Runs pytest on every push/PR
- **lint.yml**: Runs ruff linting checks
- **code-review.yml**: AI-powered code review using Claude

To enable code review, add `ANTHROPIC_API_KEY` to your repository secrets and install the [Claude GitHub App](https://github.com/apps/claude).

## License

MIT
