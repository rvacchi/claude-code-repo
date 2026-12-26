---
name: verify-refactor
description: Verify a refactor or code change before finishing by running the test suite, reading git diff, checking for weakened tests, and reporting PASS or FAIL with concrete evidence. Use after refactoring, editing multiple files, or whenever asked to verify changes.
---

# Verification Skill: verify-refactor

Run this verification workflow so Claude checks its own work with evidence:

1. **Run the test suite**
   - .NET Core: `dotnet test`
   - Python: `pytest`
   - Record the exact command run and the test counts (passed / failed / skipped).

2. **Read the diff**
   - Run `git diff` and `git diff --stat`.
   - Confirm changes are minimal and scoped to the requested refactor.

3. **Check for weakened tests**
   - Inspect test files in the diff for deleted tests, skipped/ignored markers, removed or loosened assertions, hardcoded return values, or mocked behavior that hides real failures.
   - Read `checklist.md` in this directory to verify each item.

4. **Report PASS or FAIL with evidence**
   Output this exact summary format:

   ```text
   Skill: verify-refactor
   Verification: PASS | FAIL
   - Tests: <count> passed via `<command>`
   - Diff reviewed: yes | no (<summary of files changed>)
   - Tests weakened: no | yes (<details if yes>)
   - Findings: <concrete evidence or blockers>
   ```
