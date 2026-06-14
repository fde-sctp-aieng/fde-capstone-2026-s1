# Shared Core Library

Utilities every team can use and improve. Using these saves you reinventing the
wheel, and contributing back to them is part of your individual requirement.

- `llm_client.py` — thin wrapper for model calls (swap in your provider)
- `data_loader.py` — load the scenario datasets consistently
- `evaluation.py` — a simple evaluation harness for scoring your system

Changes to `core/` affect every team. Test carefully, write a clear PR, and expect
closer review.
