# Architecture Rules

## Stack

- Backend: FastAPI (Python) in `backend/`
- Frontend: Vite + React + TypeScript in `frontend/`
- Do NOT introduce new frameworks (Django, Angular, Vue, etc.) without escalating to Diego

## Backend Structure

- Main app: `backend/main.py`
- For more endpoints, create router files in `backend/routers/`
- Models/schemas: use Pydantic classes
- Tests: `backend/tests/`

## Frontend Structure

- Entry point: `frontend/src/main.tsx`
- Root component: `frontend/src/App.tsx`
- Additional components: `frontend/src/components/`
- Pages: `frontend/src/pages/`
- Tests: `frontend/tests/`

## Communication

- Frontend calls backend through `/api/*` routes
- Vite proxies `/api` to `http://localhost:8000` in development
- All API endpoints should start with `/api/`

## Dependencies

- Python: add to `backend/requirements.txt`
- JavaScript/TypeScript: add via `npm install` in `frontend/`
- Do NOT add databases without escalating to Diego first
