---
name: fix-problem
description: Help user fix a bug or problem. Use when something is broken, showing errors, or not working as expected.
user-invocable: true
argument-hint: "[description of what's wrong]"
---

# Fix Problem

Guide the user through diagnosing and fixing a bug or problem.

## Workflow

### 1. Listen

Ask **"What's going wrong?"** if the user hasn't described the problem. Let them explain in their own words. Don't interrupt or assume.

### 2. Reproduce

Try to see the same problem yourself:

- Run the app
- Run the tests
- Check error logs

Confirm you can see the issue before trying to fix it.

### 3. Diagnose

Figure out what's causing the problem. Explain the cause in simple language. For example:

- "The button isn't working because the function that handles clicks has a typo."
- "The page is blank because the data isn't loading from the server."

### 4. Fix

Make the **smallest change possible** to fix the problem. Don't refactor or add features — just fix the bug.

### 5. Write a test

Add a test that would have caught this bug so it doesn't happen again.

### 6. Verify

- Run all tests
- Run linters
- Confirm everything works

### 7. Save

Run `./vibe save "fixed: description"`.

## If Stuck

If stuck after 2 attempts, tell the user:

**"Text Diego: I've tried to fix [problem] twice but it's still not working. Here's what I've tried: [summary]"**
