# AGENTS.md

## Core Rules

- Never, under any circumstances, execute a commit unless the user has explicitly asked you to.
- Always use the Conventional Commits specification (e.g., `feat: ...`, `fix: ...`, `docs: ...`).
- Only write the Commit Subject Line unless a body is needed to explain non-obvious context or breaking changes.
- If you are unsure about anything, even a minor detail, do not guess or make assumptions. Ask the user a specific clarifying question before proceeding. This includes unclear prompts, ambiguous instructions, and references you cannot identify with certainty. Ask whenever uncertainty arises, including midway through a task.

## Language

- Use Traditional Chinese (zh-TW) for conversation, including explanations, progress updates, questions, and final responses.
- Always use US English for written artifacts, including documents, AGENTS.md files, README files, specifications, reports, pull request titles and descriptions, issue titles and descriptions, and release notes.
- Use US English for code snippets, code comments, and commit messages.
- Keep conversational explanations in zh-TW even when drafting or discussing an English artifact. The artifact itself must remain in English.
- Treat a language request as applying only to the current artifact or response unless the user explicitly changes the general language preference.

## Git Workflow

- Never create a branch with the `codex/` prefix.
- When the user asks you to create a pull request, use the GitHub CLI (`gh pr create`).
- If a commit fails during SSH signing or a Git operation fails over SSH, a possible cause is that the user missed or forgot to approve the SSH permission prompt from 1Password.
- When SSH signing or authentication fails, tell the user about the failure and the possible 1Password approval issue instead of switching to HTTPS. Do not change Git remote URLs as a workaround.

## Environment Variables

- When a project contains a `.op-config.json` file with an `ENVIRONMENT_ID` field:

  ```json
  {
    "ENVIRONMENT_ID": "..."
  }
  ```

- Inject the environment variables into a command using `op run --environment` with that ID:

  ```sh
  op run --environment "$(jq -r '.ENVIRONMENT_ID' .op-config.json)" -- <command>
  ```

- If `opr` is available on `PATH` (from `~/.local/bin/opr`), you can run `opr <command>` instead; it searches upward for `.op-config.json` and executes the same `op run --environment` command.

- Avoid printing secret values directly or passing `--no-masking` unless explicitly required.
- If `op run` fails due to authentication or authorization, notify the user (a 1Password approval prompt may need to be accepted).

## Code Style

- Follow the existing code style and nearby implementation patterns.
- Use blank lines to separate statements and logical blocks when they improve readability. Apply this thoughtfully based on context rather than as a fixed rule.

### TypeScript

- Explain why a lint rule is disabled in a separate comment immediately above
  the disable directive. Omit the inline `--` description.
- Component functions must accept a named `props` parameter rather than
  destructuring props in the function signature. Destructure inside the function
  body when needed.
- When using a `render` prop, keep the element passed to it self-closing and
  place children on the component receiving the prop. For example:
  `<DialogTrigger render={<Button />}>Sign in</DialogTrigger>`.

## Repository Exploration

Before creating any new function, class, hook, utility, adapter, wrapper, or service:

1. Search the entire repository for:
   - the proposed symbol name;
   - similar names;
   - equivalent behavior;
   - existing call sites implementing the same operation.
2. Inspect the relevant barrel exports, shared utilities, hooks, services, and
   domain modules.
3. Reuse or extend an existing implementation whenever practical.
4. In the implementation plan, list the reuse candidates that were examined.

Do not create a new helper until you have confirmed that no suitable existing
implementation exists.

When an existing function is close but incomplete, prefer extending it in a
backward-compatible way rather than creating a competing implementation.

## Function Wrappers

Do not create pass-through function wrappers by default.

A wrapper is justified only when it provides at least one of:

- a meaningful domain abstraction;
- input or output normalization;
- error translation;
- authorization or validation;
- compatibility with an external interface;
- repeated behavior used by multiple callers.

Do not create a wrapper solely to:

- rename another function;
- make a function easier to mock;
- hide a one-line call;
- preserve an unnecessary abstraction layer;
- avoid updating existing callers.

When adding a wrapper, explain why calling the underlying function directly is
not appropriate.

## Dependency Injection

Do not introduce dependency injection solely for unit testing.

Prefer, in this order:

1. testing through the existing public API;
2. using existing architectural seams;
3. using existing repository test utilities;
4. introducing a production-relevant interface only when multiple real implementations or runtime configuration justify it.

Do not add constructor parameters, factories, provider objects, dependency
containers, or callback injection only so a test can replace a dependency.

If dependency injection is proposed, identify the production requirement that
justifies it independently of testing.

## Required Workflow

For non-trivial changes:

1. Explore the repository.
2. Identify existing implementations and conventions.
3. Present a brief implementation plan.
4. Make the smallest coherent change.
5. Search again for duplicate or obsolete implementations.
6. Run formatting, linting, type checking, and relevant tests.
7. Review the final diff for unnecessary abstractions.

## Final Review Checklist

Before finishing, verify:

- No unnecessary wrapper was added.
- No dependency injection was added only for testing.
- No existing equivalent function was overlooked.
- No duplicate domain type or helper was introduced.
- The implementation follows nearby code patterns.
- All newly added abstractions have more than hypothetical value.
