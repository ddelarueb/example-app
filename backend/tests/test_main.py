"""Tests for the main API endpoints."""

import pytest
from httpx import ASGITransport, AsyncClient

from main import app


@pytest.mark.asyncio
async def test_hello_endpoint_returns_greeting() -> None:
    """GET /api/hello should return a greeting message."""
    transport = ASGITransport(app=app)
    async with AsyncClient(transport=transport, base_url="http://test") as client:
        response = await client.get("/api/hello")

    assert response.status_code == 200
    data = response.json()
    assert "message" in data
    assert data["message"] == "Hello from your app!"
