from typing import Any, Protocol


class ExternalClientProtocol(Protocol):
    """Base interface for weather, satellite, mandi, SMS, and WhatsApp clients."""

    def health(self) -> dict[str, Any]: ...
