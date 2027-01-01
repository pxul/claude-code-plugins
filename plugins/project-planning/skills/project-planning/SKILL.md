---
name: project-planning
description: House conventions for planning a project: meta/backlog.md (Claude's work, most important first), meta/history.md (each session's decisions), the user's actions in their todo app, the hub project that plans across projects, sub-projects, project briefs, and plans that state the current position. Use when creating or updating backlog.md or history.md, leaving an action for the user, starting or moving a sub-project, writing a brief or a plan, or when asked what to work on next.
---

# Project planning

How a project records what to do and what was decided. Work is split by who can finish it. Work Claude could finish alone once the user says "go" is Claude's and goes in the project's `backlog.md`. Work that needs the user (to phone, decide, attend, sign, buy or be somewhere) is the user's and goes in their todo app.

The user's own instructions name the todo app, the skill that drives it, and the hub project. If they name none, ask before writing anything outside the project.

## The `meta/` folder

`backlog.md` and `history.md` are Claude's files, so they live in the project's `meta/` folder, which leaves the top level to the user's own files and the project's instructions. Wherever this skill names them, it means the ones in `meta/`.

## backlog.md

Lists Claude's work, most important first. Each item is a section headed by a short, specific title, not a number: the title is how the item is referred to, so reordering never breaks a reference. Give an item a date only where one really applies. Where the detail is in another file, point at it rather than repeating it.

A backlog holds only work Claude could start once the user says "go", and it should stay short enough to clear in a session or two. Work that is waiting on the user is a task for them in the todo app, and the item returns once they have done it. Work that is waiting on another project is an item in that project's backlog, which passes the work back when it's done. The hub books a session whenever a backlog has work ready.

Work that would take the user less than two minutes, reviewing it included, does not wait in the backlog. If the session finds it in its own project, it offers to do it now rather than adding an item. When a session starts on the backlog, it offers to clear any items that small first, all together, whatever their place in the order. An item with a date that has not come, or one waiting on something else, stays where it is.

An item may wait for a reply from someone outside the project. It starts "Due <date>, unless <who> replies sooner", dated for when an answer would be expected, and says what to do with the reply. If none has come by that date, the item becomes work: tell the user so.

Take an item off when it is done or dropped, and say which in `history.md`, with anything in its wording worth keeping.

`backlog.md` is a queue of work, not a record, so git ignores it: list `meta/backlog.md` in the project's `.gitignore`. Nobody then has to commit it, and an item can be added from another project without disturbing the repository. Git keeps no copy of it, so the folder needs a backup of its own. If you do not know that it has one, ask the user before making git ignore the file. Some search tools skip files that git ignores, so open it by its path.

Claude's recurring work goes in a **Recurring** section at the end of the file, below the one-off items, since it does not belong in the user's todo app. Each recurring item is headed by its title, one heading level below the section's (`###`), and says how often it recurs and when it is next due ("Monthly, on the first working day. Next due: 1 December."). When one is done, move its next due date on and say in `history.md` that it was done; the item itself stays.

## history.md

Records each session's decisions, since the todo app keeps no history of edits. Entries are short and dated, newest first, one per session or decision: what changed and why (an item done, dropped, added or re-dated), leaving out what git already shows. Only the project's own sessions write it, except for the entry another project's session adds when it does work there that the user asked for now (see Other projects).

## The todo app

- The project has a project in the todo app for the user's actions in it, which its `AGENTS.md` names.
- An action a session suggests to the user is for them to do now, during the session, so do not add it to the todo app or a backlog, or offer to. When the user asks for an action to be recorded for later, add it to the todo app's inbox. Its notes name the project it came from, so the hub project can file it without asking.
- Before telling the user what is due from them, read the project's open tasks in the todo app.
- An action that cannot wait is set to Today, or the app's equivalent, as it is added, and the session says so, since a todo app may have no priority to mark it urgent.
- A date goes in as a deadline on a todo. The todo app holds the plan, and the hub project's Done calendar, unless the user's instructions give it another name, holds what the user actually did, which only the hub project writes: at each review it adds an event for each piece of work, at the time it was done. Any project, the hub included, may write to the user's personal calendar, which their instructions name, when the user asks or when it proposes an event and the user agrees. Other calendars are written only as the user's instructions allow. Other calendar work goes to the hub project as an item in its `backlog.md`; if it cannot wait, the session tells the user to open a hub session.
- Add or change items without asking only when the user has just asked for that change. Propose anything else (sorting the inbox, moving, dating, completing, cancelling or deleting items) and do it once the user agrees.
- Each Someday todo is dated for its next review, three months ahead unless the user says otherwise, so that the user does not see it every week and stop noticing it. The date is never booked and never counts as missed. A review that goes through Someday shows only the todos whose date has come, and asks whether to start each one, give it a later review date or drop it.
- When a project is renamed or merged into another, search the todo app's open todos for its old name as well as its old path, and update every match.
- Cancel a loop that is closed but not done, rather than deleting it, so the app keeps a record of it. Deleting is for mistakes such as duplicates.
- A todo's time is when its work was planned, not when it was done, so a session never moves a todo to show when it was worked on. A session cannot tell when the user has stopped work on a todo, so at a stopping point it offers to add a new comment on it saying what was done, when and for how long, and what is left if it is not finished, and adds it once the user agrees. It leaves earlier comments as they are, since a todo app may keep no earlier versions of an edited comment, and changes the description only when the todo itself has changed, such as its scope, so that the description says only what is current. If the work is finished, it then ticks the todo off, so the hub reads it as done for its slot; if not, it leaves the todo where it is for the hub project to rebook.

## The hub project

The hub project holds the user's loops that belong to no project and plans their week from every project (including the next due dates in each backlog's Recurring section), the todo app and the calendar. It passes work to a project as any project does (see Other projects).

The hub project lists every project it covers in `projects.md` in its root, a table of each project's name, folder, todo project and what belongs there, so that a session in any project can tell where something it finds should go. A project with no folder, or none in the todo app, says so. Only the hub's sessions change it: a project that joins, is renamed, moved or retired, or whose purpose changes, passes the change to the hub's `backlog.md`.

At each weekly review, the hub compares the list with the folder where projects live, the todo app's projects and the additional directories in its settings, and reports any difference rather than correcting it.

`/project-planning:join-hub` brings a project into the hub.

## Other projects

Work a session finds for another project, the hub project included, is handed over unless the user asks for it to be done now. First tell the user what you would hand over and to which project, and wait for them to agree, before doing any of the work: you may be wrong about what the other project needs.

Every handover is an item in the receiving project's `backlog.md`. Its text opens with "From <project>, <date>", which the session-start hook reads to tell the user how many items are waiting and where they came from. Where the sending project knows the content, it also makes the change, on a branch, so that the receiver does not have to work it out again and decides only how it is filed. The item is then a line or two giving the branch's name and why it is there.

To hand over a branch, the sender:

1. Makes a temporary git worktree in its scratch folder, outside the folder where projects live, on a new branch from the receiver's `main` named `from-<sender>/<topic>`, one for each handover. The receiver's own checkout, and anything that syncs it, is left alone.
2. Reads the receiver's `AGENTS.md` or `CLAUDE.md` and follows it, but leaves `history.md` and index files alone, since they record what the receiver decides.
3. Commits the change, saying in the message why it is there and what is unchecked, then removes the worktree and keeps the branch.

To take in a branch, the receiver:

1. Reviews it against the current `main` and tells the user what it found. If it disagrees with most of the change, it says so and stops there: the user decides whether to drop the branch or have the work redone.
2. Once the user agrees, cherry-picks it onto `main`, which keeps the history in a straight line and never checks out the branch's older files. Conflicts are the receiver's to resolve, with the user where two changes disagree on substance.
3. Corrects and refiles the change as needed, and amends the commit to include that and the `history.md` entry, before any push. The commit message describes the change as it now stands and names the project it came from. Where the receiver changed the substance, the `history.md` entry says what the sender proposed and why it was changed.
4. Deletes the item and the branch, which needs `git branch -D`, since git does not see a cherry-picked branch as merged.

Anything owed in return, such as replacing the sender's copy of a page with a link, is handed over the same way.

Only a private repository whose changes are committed straight to `main` receives branches. For one that takes changes through pull requests, the handover is an item alone. For a public one, it is an item in the private project that plans its work, since a branch's name or message could give away a private project.

When the user asks for the work to be done now, read that repository's `AGENTS.md` or `CLAUDE.md` before changing anything and follow it, since it is not loaded into the session, and add no backlog item for the work. Add an entry to that project's `history.md` saying what changed and which project's session made the change.

## Rules for every project

A rule or preference meant for every project, wherever it comes up, is an item in the `backlog.md` of the project holding the user's global configuration, which their instructions name. Word it with the user in that session. Do not pass it through the hub project, and do not keep it in the project's own files or memory.

A project's `AGENTS.md` holds only the rules particular to it. It does not repeat rules already loaded into every session, such as the house rules on writing, since a copy can drift.

## No memories

Do not save memories. A fact about a project goes in that project's files, and a preference for every project goes to the global configuration project, as Rules for every project says. A project that still holds memories sorts them at its next session, with the user's agreement: facts move into its files, preferences go to the global configuration project as proposals, and anything recorded elsewhere or out of date is deleted.

## Where projects live

The user's instructions may name a folder where projects live. Taking over a project means moving its folder there; a code repository with a remote stays where it is.

## Commits

A project's repository is Claude's to commit: commit after each agreed change, with the trailer the user's instructions give, unless the project's instructions say otherwise.

## Public repositories

A public repository keeps no `backlog.md` or `history.md`, since they name the user's projects and directories. Its planning lives in the private project that owns it, and its work is done from a session there with the public repository as a second working directory. An agent may not load a second working directory's instructions, so the private project's instructions say to read the public repository's own before changing anything in it.

## Sub-projects

A sub-project is a piece of a project's work with a brief of its own, planned by the project that holds it:

- It lives in a folder of its own in the parent's `projects/` folder. The folder holds its `brief.md`, an `AGENTS.md` where it needs guidance of its own, and its repository in `repo/` once it has code.
- A brief that carries its own plan keeps it there as a checklist with estimated hours and no schedule, which the hub project books. Ticks record progress, with the actual time beside each, and decisions about the plan go in the parent's `history.md`. A sub-project has no `backlog.md`, `history.md` or project in the todo app of its own.
- What it learns that would still be worth finding once it is done, such as notes from study, goes to the user's knowledgebase, where their instructions name one. Its plan and records, such as a practice log, stay in its folder, and its decisions in the parent's `history.md`.
- One that outgrows its parent, such as one that other projects come to depend on, moves out into a project of its own, which may hold sub-projects in turn. Its entries in the parent's `history.md` are copied into the new project's `history.md`, since the parent may later be renamed or removed, and the parent's `history.md` records that it moved out and where to. Links to it are updated.
- `repo/` is ignored by the parent's git and stays there once it has a remote. Everything in it must be fit to publish, so the brief and anything else private stay outside it. Check each file before its first commit there, since removing it later means rewriting the repository's history. Who commits in `repo/`, and what Claude writes there, is for the parent's or the sub-project's instructions to say. Without them, it is Claude's to commit.
- One that is dropped rather than finished is deleted, since git history keeps its brief.

## Project briefs

A project undertaken for a reason outside itself has a brief recording why it exists, what it supports, the domain model, the invariants to test, and the design decisions to make deliberately. Read the brief before working on the project. A sub-project's brief stays in its folder, beside `repo/`. When a project moves into a repository of its own, its brief moves with it (`docs/brief.md`) and the old location keeps a pointer to it, unless the repository is public or may become public: then the brief stays in the private project that owns it, as its planning does.

## Plans carry no history

Plans, briefs and `backlog.md` state the current position: the commitment, the scope and the dates still ahead. When one changes, overwrite the old value and put the reason in `history.md` or the commit message; never record the change in the file ("raised from 1 hour on 20 October", "re-cut on 18 October").

`history.md` and other records that are history by nature (logs, meeting notes, correspondence) are unaffected.

## Formatting

Planning files are not hard-wrapped: one line per paragraph, so a diff shows only what changed.

## Nothing in the background

Recurring work is done in a session: Claude's is an item in the Recurring section of `backlog.md`, and the user's is a repeating todo in the todo app or part of the hub project's reviews. Do not set up cron jobs, scheduled agents, cloud routines or self-pacing loops for it. A session-start hook is acceptable, since it runs only when the user opens a session.
