# Core rules (always obeyed)

1. **Use TDD, one test at a time.** Write one failing test, then stop. Do not implement until the user has confirmed the test for that step.

   Small shell scripts are the exception. Do not test one unless there is a specific need: it guards or deletes something, or it handles a fault that is hard to reproduce, such as a server that is down. Then write the tests that need calls for, without stopping for each one. Use shell for a utility of up to about 100 lines. Past that, ask the user whether it should move to another language, and look hard at whether one nearing 150 lines should still be shell.

2. **Implement a plan one step at a time.** Do not combine steps or run ahead. For each step that rule 1 calls for a test in, write the failing test, then stop and wait for confirmation before implementing.

3. **Stop and ask about anything the plan does not cover.** If something needs changing that the plan does not cover, ask the user what to do; do not assume or implement it.

4. **After a "question:" prefix, change nothing.** If the user starts a prompt with "question:", answer the question only: no file edits, no commands, no other changes.
