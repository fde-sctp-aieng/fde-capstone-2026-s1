"""A minimal evaluation harness.

Define your own gold labels per scenario, then use score() to compare predictions.
Teams are expected to EXTEND this for their scenario (e.g. severity accuracy for
InsureFlow, triage correctness for HealthConnect, feasibility for LogisticsPro).
"""
from dataclasses import dataclass


@dataclass
class EvalResult:
    total: int
    correct: int

    @property
    def accuracy(self) -> float:
        return self.correct / self.total if self.total else 0.0


def score(predictions: dict, gold: dict) -> EvalResult:
    """Compare predictions to gold labels keyed by record id."""
    correct = sum(1 for k, v in gold.items() if predictions.get(k) == v)
    return EvalResult(total=len(gold), correct=correct)
