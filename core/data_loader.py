"""Consistent dataset loading for all scenarios."""
import csv
from pathlib import Path


def load_text(path: str) -> str:
    """Load a plain-text dataset (claims, intake, catalogue, etc.)."""
    return Path(path).read_text(encoding="utf-8")


def load_csv(path: str) -> list[dict]:
    """Load a CSV dataset (e.g. LogisticsPro deliveries) as a list of dict rows."""
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))
