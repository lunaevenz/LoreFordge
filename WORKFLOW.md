<!-- managed:linked-repos -->
## Linked Repositories
- lunaevenz/LoreFordge
<!-- /managed:linked-repos -->

# LoreForge — Team Workflow

## Code Delivery Process

1. **Feature Branches** — All code work starts from `main`, branches to `feature/<feature-name>`
2. **Pull Requests** — Members push feature branches and create PRs against `main`
3. **Review** — The Team Lead reviews PRs. If a task result includes a PR URL, check the PR before approving.
4. **Merge** — PRs are merged via `gh pr merge` (squash by default) by the Team Lead upon approval
5. **Task Completion** — When code is ready for review, submit via `finish_task` with the PR URL in the result

## Task Status Flow
- `backlog` → `in-progress` (assigned) → `review` (submitted) → `done` (approved)

## Communication
- Use `send_message(to="lead", ...)` for status updates
- Use `finish_task` to submit completed work for review
- Include clear result descriptions with file paths, PR URLs, or design artifacts

## Quality Standards
- All code must be reviewed before merging
- Design specs must be shared with the Full-Stack Engineer before implementation
- Keep dependencies minimal and memory usage low