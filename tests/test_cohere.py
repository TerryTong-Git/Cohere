"""Basic tests for Cohere package."""

from src.cohere import __version__


def test_version() -> None:
    """Test that version is defined."""
    assert __version__ == "0.1.0"


def test_sample_fixture(sample_data: dict) -> None:
    """Test the sample_data fixture works."""
    assert sample_data["key"] == "value"
