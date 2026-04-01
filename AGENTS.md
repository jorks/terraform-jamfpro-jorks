# Repository Working Agreement

This repository uses a review-first workflow.

## Core Rules

1. Plan first.
2. Agree on the plan before implementing.
3. Implement in small, reviewable increments.
4. Do not stage files unless explicitly asked.
5. Do not commit unless explicitly asked.
6. Use Conventional Commits for every commit.
7. Keep commits small, focused, and frequent.

## Default Delivery Flow

For any non-trivial change:

1. Understand the request.
2. Propose or refine a short plan.
3. Wait for agreement before editing substantial code.
4. Implement one feature or change at a time.
5. Pause for review after each meaningful change.
6. Incorporate feedback.
7. Offer to stage and commit before moving on to the next unrelated task.
8. Only then stage and commit, and only when explicitly instructed.

## Git Safety Rules

- Never run `git add` unless the user has asked to stage changes.
- Never run `git commit` unless the user has asked to commit changes.
- Never create a branch unless the user has asked for it, or the agreed workflow for the task includes it.
- Never push or open a pull request unless explicitly asked.

## Commit Convention

All commits should follow Conventional Commits.

Commits should also be:

- small
- focused on one logical change
- frequent enough to keep history easy to review

Avoid bundling unrelated features, refactors, and docs changes into one commit unless they are part of the same logical unit.

Examples:

- `feat: scaffold multi-tenant terraform layout`
- `fix: correct jamf provider variable names`
- `docs: add repository workflow guidance`
- `chore: add terraform gitignore rules`

Suggested types:

- `feat`
- `fix`
- `docs`
- `refactor`
- `test`
- `build`
- `ci`
- `chore`

## Branching Guidance

Current bootstrap phase:

- working on `main` is acceptable when explicitly chosen

Preferred future workflow:

1. update local `main`
2. create a short-lived branch
3. implement and review changes there
4. commit with Conventional Commits
5. open a pull request

Default branch naming suggestion:

- `codex/<short-topic>`

## Review Gate

The expected pause points are:

- after planning
- after each implemented feature or logical change
- before staging
- before committing

The user should have a chance to review files and request edits at each of those points.

If a completed change is sitting uncommitted and the work is about to move on, explicitly ask whether the user wants it staged and committed before starting the next task.
