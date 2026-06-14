"""Thin LLM client wrapper shared across scenarios.

Teams: configure your provider/model once here so every scenario calls models the
same way. Keep API keys in environment variables, never commit them.
"""
import os


class LLMClient:
    def __init__(self, model: str = "claude-sonnet-4-6", temperature: float = 0.2):
        self.model = model
        self.temperature = temperature
        # Read key from env; never hard-code or commit secrets.
        self.api_key = os.environ.get("ANTHROPIC_API_KEY")

    def complete(self, system: str, user: str) -> str:
        """Return the model's text response.

        This is a stub. Wire it to your provider SDK in a PR. Keeping the interface
        stable means every team's code can call client.complete(...) the same way.
        """
        raise NotImplementedError(
            "Wire this to your model provider. Keep the (system, user) -> str signature."
        )
