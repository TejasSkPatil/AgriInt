from typing import Any, Protocol


class OCRProcessorProtocol(Protocol):
    """Interface for soil health card / document OCR extraction."""

    def extract(self, image_bytes: bytes) -> dict[str, Any]: ...
