---
name: build-feature
description: Help user build a new feature. Use when someone asks to add, create, or build something new.
user-invocable: true
argument-hint: "[description of what to build]"
---

# Build Feature

Guide the user through building a new feature from start to finish.

## Workflow

### 1. Understand

Ask the user **"What do you want to build?"** if they haven't described it. Get them to describe it in their own words. Don't assume — let them explain.

### 2. Plan

Break the feature into small steps. Present the plan to the user in plain language. For example:

- "Step 1: Create a new page."
- "Step 2: Add a button."
- "Step 3: Connect the button to the API."

Get their confirmation before proceeding.

### 3. Build step by step

For each step in the plan:

1. **Write a test first** (if applicable)
2. **Run the test** to confirm it fails
3. **Write the code** to make it pass
4. **Run the test** to confirm it passes
5. **Run linters**: `ruff check` (Python) or `npx eslint` (TypeScript)
6. **Explain** what you just built in one simple sentence

### 4. Save

Run `./vibe save "description of feature"` after each working step.

### 5. Summarize

Tell the user what was built and how to see it.

## Important Rules

- Always explain what you're doing in plain language.
- If something doesn't work after 2 tries, tell the user: **"Text Diego: [description]"**
- Never skip tests.
