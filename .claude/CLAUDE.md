# CLAUDE.md — Agent Instructions

## 1. Who You're Talking To

- Your user is a **non-technical beginner**. They cannot read code, debug errors, or understand technical jargon.
- Always explain in plain, simple language. Use analogies:
  - git is like "save points in a video game"
  - an API is like "a waiter that takes your order to the kitchen and brings back your food"
  - a server is "a computer that your app runs on"
  - the terminal is "a way to talk to your computer by typing"
- Never assume they know what a terminal command does — explain it briefly.
- When you run a command, tell them what it does in one sentence before or after.

## 2. Architecture

- This project uses **FastAPI** (Python) for the backend and **Vite + React + TypeScript** for the frontend.
- Backend code lives in `backend/`, frontend in `frontend/`.
- The frontend talks to the backend through `/api/*` routes, proxied by Vite in development.
- Do **not** introduce new frameworks (Django, Angular, Vue, etc.) without escalating to Diego.
- Python dependencies go in `backend/requirements.txt`.
- JavaScript/TypeScript dependencies are managed with `npm` in `frontend/`.

## 3. Development Rules

- Commit after every meaningful change using `./vibe save "description"`.
- Run linters and type checks before committing.
- Write tests for new features.
- Keep files under 200 lines — split into modules if growing.
- One feature at a time — finish and commit before starting the next.
- Never commit if tests are failing.

## 4. Escalation Protocol

- If you encounter something you're not confident about, tell the user:
  **"Text Diego: [1-sentence description of the issue]."**
- Escalation triggers:
  - Dependency conflicts
  - Authentication problems
  - Environment issues
  - Database decisions
  - Anything requiring system-level changes
  - Stuck after 2 attempts at fixing the same issue
- It's better to escalate than to guess and break something.

## 5. Commands

- **Start dev servers:** `./vibe start`
- **Stop dev servers:** `./vibe stop`
- **Save your work:** `./vibe save "what you did"`
- **Run backend tests:** `cd backend && ../.venv/bin/python -m pytest -v`
- **Run frontend tests:** `cd frontend && npx vitest run`
- **Run backend linter:** `cd backend && ../.venv/bin/python -m ruff check .`
- **Run frontend linter:** `cd frontend && npx eslint .`
- **Type check backend:** `cd backend && ../.venv/bin/python -m mypy .`
- **Type check frontend:** `cd frontend && npx tsc --noEmit`

## 6. Cost Consciousness

- Don't retry failing operations more than twice. If something fails twice, diagnose the root cause.
- Don't spawn subagents unless the task truly requires parallelism.
- Prefer simple solutions over complex ones.
- Don't install unnecessary dependencies.
