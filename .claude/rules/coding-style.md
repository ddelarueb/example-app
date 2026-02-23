# Coding Style

## Python (Backend)

- Use ruff for linting and formatting
- Use mypy in strict mode for type checking
- Use Pydantic models for all request/response schemas
- Add type hints to ALL function parameters and return types
- Use snake_case for variables, functions, and file names
- Use PascalCase for class names
- Add docstrings to all public functions and classes
- Maximum line length: 88 characters (ruff default)

## TypeScript (Frontend)

- TypeScript strict mode is enabled — do not use `any` type
- Use ESLint for linting, Prettier for formatting
- Use camelCase for variables and functions
- Use PascalCase for components and interfaces
- Prefer interfaces over type aliases for object shapes
- Use functional components with hooks (no class components)

## General

- Keep files under 200 lines — split into modules when growing
- Prefer small, focused functions over long ones
- Use descriptive names that explain what something does
