---
name: skeleton_claude_code_project
description: Create a tested, documented .NET or Python project skeleton that fits the current repository and its purpose. Use when the user asks to start, scaffold, or set up a project.
---

# Skeleton Claude Code Project

Create a minimal but production-minded project skeleton in the user's requested workspace. Tailor it to the task; do not copy this repository's layout blindly.

## Before creating files

1. Read the current repository's instructions and inspect its structure, existing project files, SDKs, and installed tools. Preserve existing work and conventions.
2. Confirm the stack and purpose. If the stack is unclear, ask whether the user wants .NET or Python.
3. For .NET, ask which target framework/version the user wants before scaffolding. If they ask for a recommendation, check currently supported releases and recommend an appropriate stable/LTS version.
4. For Python, inspect the available Python versions and project tooling. Ask about a required version only when compatibility or deployment needs make it consequential; otherwise recommend a supported version and state the choice.
5. Ask before overwriting conflicting files or replacing an existing project. Do not create secrets or silently alter unrelated files.

## .NET projects

- Use `dotnet new` templates and the selected target framework; don't hand-write generated project boilerplate.
- Choose the project type from the stated purpose (for example, ASP.NET Core API, worker, console app, or class library).
- Add a separate test project with focused tests, connect it to the solution, and use the repository's existing test framework when present. Otherwise use a standard supported test template.
- Keep nullable reference types and implicit usings enabled where compatible with the selected framework and project.
- Add only useful supporting files, such as a solution, `.gitignore`, `.editorconfig`, and README with build, test, and run commands. Do not add analyzers or packages without a clear benefit.
- Validate with restore/build and run the relevant tests. Report the exact commands and results.

## Python projects

- Before creating or changing Python project dependencies, invoke the `managing-python-dependencies` skill and follow its environment and dependency-management guidance.
- Prefer a `pyproject.toml`-based project and the repository's existing dependency manager. If none exists, recommend `uv` when available; do not install packages globally.
- Add a clear source layout, type hints, focused `pytest` tests, and `ruff` lint/format configuration when appropriate.
- Include a `.gitignore`, safe configuration example (never credentials), and README with environment setup, test, lint, and run commands.
- Validate in the project's environment by running its tests and configured lint checks. Report unavailable tools or failed checks explicitly.

## Quality and scope

- Include only files that support the requested project's purpose. Add CI, containers, databases, or deployment configuration only when requested or clearly needed.
- Tests should exercise meaningful behavior, not merely duplicate implementation details.
- Keep secrets out of source control; use environment variables and example configuration files.
- Run the smallest relevant validation first, then expand only if it exposes a problem.
- Finish with a concise summary of the generated structure, selected versions, run/test commands, and validation results.

## Stack update checks

This skill does not run in the background and cannot notify the user when a release happens. When invoked for project creation or maintenance, check the relevant official release/support information if current web access is available. If the current stack is outdated or a newer supported stable version is relevant, tell the user what changed and ask whether they want an update. Never upgrade a framework or dependencies without their approval.
