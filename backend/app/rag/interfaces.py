from typing import Any, Protocol


class RetrieverProtocol(Protocol):
    """Interface for knowledge-base document retrieval."""

    def retrieve(self, query: str, top_k: int = 5) -> list[dict[str, Any]]: ...
