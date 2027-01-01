---
name: join-hub
description: Bring a project into the hub project: create its project in the todo app, split its existing lists between meta/backlog.md and the todo app, start meta/history.md, add a section to its instructions, and ask the hub to list it. Use when the user asks to join, onboard or add a project to the hub.
disable-model-invocation: true
---

# Join the hub

Brings the current project under the conventions of the `project-planning` skill. Read that skill first. The user's own instructions name the todo app, the skill that drives it, and the hub project; if they name none, stop and ask.

1. If the project is a public repository, stop: its planning belongs in the private project that owns it.
2. If the user's instructions name a folder for projects and the project is not in it, propose moving it there, unless it is a code repository with a remote, and move it once the user agrees.
3. Find the project's existing lists of work, such as `next-steps.md`, a `TODO` file or a todo section in its instructions, and its existing records of decisions or progress, such as a progress log or dated notes in a plan.
4. Propose the split: each open item either goes in `backlog.md`, if Claude could finish it alone once the user says "go", or to the todo app, if it needs the user. Claude's recurring items go in the backlog's Recurring section, each with how often it recurs and when it is next due. Show the user the whole split and the order of the backlog, and change nothing until they agree.
5. Create the project in the todo app. Ask the user where in the app it goes, such as an area, and add the user's items to it.
6. Write `meta/backlog.md`, and add it to the project's `.gitignore` as the `project-planning` skill says.
7. Start `meta/history.md`. If the old lists or records hold history worth keeping, summarise it in dated entries first; then add an entry, dated today and above them as the newest, saying the project joined the hub and where its lists went.
8. Remove the old lists and records once their content has moved, `next-steps.md` included. Ask before removing anything that is not purely a list of work or a record of it.
9. If the project's instructions are in `CLAUDE.md`, propose renaming it to `AGENTS.md`, so that every project's instructions have the same name. Once the user agrees, rename it with `git mv` and update links to it. Then add a short section to the instructions saying that its work is planned in `meta/backlog.md` and `meta/history.md` under the `project-planning` skill, that the user's actions are in its project in the todo app, giving that project's name, and that Claude commits its changes after each agreed change, unless the project's instructions already say otherwise. If the instructions repeat rules already loaded into every session, such as the house rules on writing, propose removing the copies.
10. Agree with the user a line saying what belongs in the project, worded so that a session in another project can tell whether something fits there. Commit in this project. Then add a dated item to the hub project's `backlog.md`, asking it to add the project's row to `projects.md`: its name, its folder, using `~` for the home folder, its todo project and what belongs there. Tell the user what moved where, and that the project is covered once the hub's next session adds the row.
