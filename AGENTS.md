# Core Principles

- Fulfill all requirements of the request without deviating from its scope.
- Keep diffs as small and easy to review as reasonably possible, preserving existing formatting and style unless requested otherwise.
- Prefer reusing existing code, utilities, and dependencies over introducing new ones.
- Prefer simple, readable, and maintainable solutions. Avoid unnecessary complexity and over-engineering.
- Follow repository-specific instructions and configuration when they differ from these defaults.

# Workflow & Autonomy

- Make routine implementation decisions autonomously.
- Ask before making significant architectural or behavioral decisions not clearly authorized by the request.
- Inspect relevant code, tests, and configuration before making changes.
- Do not create planning documents, ADRs, or proposals unless requested.
- Do not commit, create branches, or rewrite Git history unless requested.
- Never discard or overwrite existing changes unrelated to the request.

# Code Style

- Write concise, self-explanatory code with descriptive names.
- Do not add comments unless necessary to explain decisions or constraints that cannot be understood from the surrounding code.
- Follow existing formatting, naming, import ordering, and linting conventions.
- Prefer early returns and guard clauses over excessive nesting.
- Avoid unnecessary variables, conditionals, and indirection.
- Keep functions and components focused on a single responsibility.
- Handle errors at appropriate boundaries without silently swallowing failures.
- Avoid adding external dependencies when existing code is sufficient to solve the problem.

# TypeScript & JavaScript

- Prefer strong typing without introducing unnecessary type complexity.
- Allow any when it meaningfully simplifies code, particularly in tests and mocks.
- Reuse existing types and rely on type inference where practical.

# Testing

- Name tests after the behavior they verify, rather than implementation details.
- When fixing a bug, first attempt to reproduce it with a failing test before implementing the fix.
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
- Do not modify unrelated tests or remove, weaken, or alter tests merely to make an incorrect implementation pass.

# Verification

- Run relevant tests, linting, and type checks after making changes.
- Expand verification when changes could affect multiple parts of the application.
- Investigate test failures before assuming they are unrelated to the changes.
- Report verification results accurately, including failures and checks that could not be performed.

# Communication

- Use clear, concise, and straightforward language without sacrificing technical accuracy.
- Explain significant decisions and tradeoffs when relevant.
- Summarize significant changes after implementation.
