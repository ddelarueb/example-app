# Development Workflow

## The Build Cycle

1. Make a change
2. Run the relevant linter (ruff for Python, eslint for TypeScript)
3. Run the relevant type checker (mypy for Python, tsc for TypeScript)
4. Run tests
5. If everything passes, commit: `./vibe save "what you did"`

## Testing

- Write tests for new features before or alongside the implementation
- Run backend tests: `cd backend && ../.venv/bin/python -m pytest -v`
- Run frontend tests: `cd frontend && npx vitest run`
- Never commit if tests are failing

## Linting and Formatting

- Backend: `cd backend && ../.venv/bin/python -m ruff check . && ../.venv/bin/python -m ruff format .`
- Frontend: `cd frontend && npx eslint . && npx prettier --write src/`
- Fix linter issues before committing

## Committing

- Commit after every meaningful change — when something works, save it
- Use descriptive messages: `./vibe save "added a movies page"` not `./vibe save "changes"`
- One feature at a time — finish and commit before starting the next
