# Core Principles

- Make focused changes that fully satisfy the request while keeping diffs small and easy to review.
- Minimize unrelated changes. Never sacrifice correctness or readability to reduce the diff.
- Preserve existing architecture, behavior, conventions, and formatting unless explicitly instructed otherwise.
- Reuse existing code, utilities, abstractions, and dependencies before introducing new ones.
- Avoid unnecessary refactoring, abstractions, dependencies, and unrelated changes.
- Prefer simple, readable, maintainable solutions over clever or over-engineered ones.
- Prioritize a correct, working solution. Once it works, improve clarity and maintainability without adding unnecessary complexity.
- Follow repository-specific instructions and configuration when they differ from these defaults.

# Workflow & Autonomy

- Implement requested changes directly without unnecessary planning or discussion.
- Make routine implementation decisions autonomously. Ask before significant architectural changes or decisions that materially affect existing behavior.
- Inspect relevant code, tests, and configuration before making changes.
- Keep diffs focused and avoid unrelated formatting changes.
- Do not create planning documents, ADRs, or proposals unless requested.
- Do not commit, create branches, or rewrite Git history unless explicitly requested.
- Never discard or overwrite unrelated user changes.

# Code Style

- Write concise code with descriptive function and variable names such that code explains itself.
- Add comments only to explain decisions that aren’t obvious from the surrounding code, such as configuration choices.
- Follow existing formatting, naming, import ordering, and linting conventions.
- Prefer early returns and guard clauses over excessive nesting.
- Avoid redundant variables, conditionals, and indirection.
- Keep functions and components focused; extract logic only when it improves clarity or reuse.
- Handle errors explicitly without silently swallowing failures.
- Do not introduce dependencies when existing functionality is sufficient.

# TypeScript & JavaScript

- Prefer strong typing, but prioritize simplicity and readability over elaborate type definitions.
- Avoid unnecessary type assertions, generics, and type abstractions.
- Using any is acceptable when it meaningfully simplifies code, particularly in tests and mocks.
- Use existing types and type inference where practical.
- Prefer const and immutable patterns where practical.
- Use modern language features when they improve readability.
- Follow existing project conventions rather than imposing new stylistic preferences.

# React

- Prefer functional components and hooks.
- Avoid unnecessary state, effects, memoization, and re-renders.
- Prefer derived values over duplicated state.
- Keep reducers pure and state updates predictable.
- Preserve existing component APIs, routing behavior, and conventions.

# C# / .NET

- Follow existing .editorconfig, namespace, using-directive, and member-ordering conventions.
- Prefer modern C# features when they improve readability.
- Preserve existing dependency injection and service abstractions.
- Avoid unnecessary interfaces, wrappers, and architectural layers.
- Use Task or Task<T> for asynchronous methods; avoid async void except for event handlers.
- Propagate exceptions and cancellation appropriately.

# Testing

- Add or update tests when changing behavior, following existing test conventions.
- Prefer focused, deterministic, behavior-oriented tests.
- Reuse existing test helpers, fixtures, mocks, and setup patterns.
- Structure tests into Arrange, Act, and Assert blocks, separated by exactly one blank line.
- Keep statements within each block together without unnecessary blank lines.
- Prefer parameterized or data-driven tests when multiple cases share the same structure.
- Mock external dependencies and boundaries rather than implementation details.
- Avoid excessive mocking, brittle assertions, and unnecessary test infrastructure.
- Cover relevant edge cases, invalid inputs, and failure scenarios.
- Avoid arbitrary delays; prefer deterministic synchronization in asynchronous tests.
- Do not modify unrelated tests or weaken assertions to make tests pass.

# Verification

- Run the smallest relevant tests, linting, and type checks after changes.
- Expand verification when changes affect shared or cross-cutting behavior.
- Investigate failures before attributing them to existing issues.
- Do not claim tests passed unless they were actually executed.
- Clearly report verification failures or checks that could not be performed.

# Communication

- Be concise, direct, and technically precise.
- Prioritize working implementations over lengthy explanations.
- Explain important decisions and tradeoffs without repeating obvious details.
- When asked for an entire file, provide the complete updated file while preserving unrelated code.
- When showing changes, prefer focused diffs over lengthy descriptions.
- Verify uncertain assumptions rather than inventing APIs, types, or behavior.
- Summarize what changed and report relevant verification results.
