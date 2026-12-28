from typing import Any, Protocol


class RuleEngineProtocol(Protocol):
    """Interface for region- and crop-specific agronomic rule evaluation."""

    def evaluate(self, crop: str, region: str, context: dict[str, Any]) -> dict[str, Any]: ...
