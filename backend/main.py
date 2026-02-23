"""FastAPI backend application."""

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

app = FastAPI(title="My App Backend")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


class HelloResponse(BaseModel):
    """Response model for the hello endpoint."""

    message: str


@app.get("/api/hello", response_model=HelloResponse)
async def hello() -> HelloResponse:
    """Return a greeting message."""
    return HelloResponse(message="Hello from your app!")
