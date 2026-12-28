from typing import Protocol


class LLMProviderProtocol(Protocol):
    """Interface for pluggable LLM backends (NVIDIA AI, local Ollama, etc.)."""

    def generate(self, prompt: str, **kwargs: object) -> str: ...
