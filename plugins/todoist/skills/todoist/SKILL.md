---
name: todoist
description: How the house planning conventions map onto Todoist through the Todoist connector: areas, Someday, cancelling, task descriptions, reading completions, time blocks and finding a project. Use whenever a task reads from or writes to Todoist.
---

# Todoist

Todoist is reached through the Todoist connector, whose tools are named `mcp__claude_ai_Todoist__*` (`find-tasks`, `add-tasks`, `find-activity` and so on). Each tool's own description says how to call it. This skill says how the `project-planning` conventions are kept in Todoist, which has no areas, no Someday list and no cancelled state. When to change things, and whether to ask first, is for the project using this skill to say.

If the connector's tools are missing, the connector is not connected: say so and stop, rather than writing the change anywhere else.

## Whose work it is

Before adding a task, decide whose work it is, as `project-planning` says. Work Claude could finish once the user says "go", recurring or not, goes in the project's `backlog.md`, not in Todoist, even when the user is the one who starts the session.

## Projects and areas

- **An area** is a parent project. Its child projects are the area's projects, and tasks directly in the parent are the area's own loose tasks.
- **A project** is found by the name its `AGENTS.md` gives for it in the todo app.
- **The inbox** is Todoist's Inbox project.

## Dates and lists

- **Today** is a task due today. An action that cannot wait gets today's date as it is added.
- **Someday** is the `someday` label: a task to come back to, not one to do now. Its due date is the date of its next review, so a task with the label and a date is not planned work and is never missed, and a reading of planned or overdue tasks leaves it out. Take the label off when the user decides to start it. An undated task without the label can be done any time, which is not the same thing.
- **A block** of time is a task with a due time and a duration. A task with no date yet gets its first date or time, and its duration, from `update-tasks` with a `dueString` and a `duration`, since `reschedule-tasks` refuses a task with no due date. `reschedule-tasks` moves a task that already has a date to another date or time, and sets its duration, without replacing a repeating task's pattern.
- **A comment on a worked task:** the comment `project-planning` asks of a session that works on a task is added with `add-comments`, never by editing an earlier one with `update-comments`, since Todoist keeps no earlier versions of an edited comment and still shows its first posting date.
- **A task's description** says only what is current: what the task is, what it is for, where its material is, and the miss count. A task whose material is documents names each one by its path from the project's root, one per line, never only the folder it is in, so that the user can open each without searching. A change to the task, such as a move, a rebooking or a change of scope, is recorded in a new comment, added with `add-comments`, saying what changed, when and why. The description is then rewritten with `update-tasks` to match, so the task's history builds up in its comments and never in its description.
- **A missed or partly done task**, one whose date or time passed with it undone or only part done, is moved to its new slot with `reschedule-tasks` by the hub project, so everything said about it stays on one task. Other sessions leave it where it is, and never call a task missed: an open task past its time may have been done without being ticked off, so ask, or say only that it is still open.
- **Open tasks from earlier days** stay at their old date until moved, so any reading of what is open includes them. `find-tasks-by-date` includes overdue tasks only when `startDate` is `today`, so a reading that starts from an earlier date makes a second call with `overdueOption` `overdue-only`.
- **A miss count** ends the description of a missed task, such as `Missed 3 times: 2, 5 and 6 November.`, updated each time it is moved after a miss, so a task missed again and again stands out. This holds for every task, timed or not, except a block for ongoing work with a weekly time budget, named after the work ("Reading") rather than a piece of it: each such block is one of many interchangeable hours, so its misses show against the week's budget, not on the task.

## Finishing a task

- **Completing:** complete the task. A repeating task completed only moves to its next date.
- **Cancelling:** Todoist has no cancelled state, so add the `cancelled` label and then complete the task. The label is what tells a cancelled task from a done one.
- **Deleting** is for mistakes such as duplicates, as `project-planning` says, since a deleted task leaves no record.

## Reading what was done

Read completions from the activity log, not from the list of completed tasks: call `find-activity` with `objectType` `task`, `eventType` `completed`, the user's own id (from `user-info`) as `initiatorId`, and the date range. The list of completed tasks misses repeating tasks, which stay open and only move to their next date when ticked off. Each completed event gives the due date of the occurrence that was completed and the task's labels, so a `cancelled` label shows which were cancelled.

A completion is recorded at the time it is made, and its time cannot be set to an earlier date. When a task was done earlier than it is ticked off, say so in a comment on it if the date matters.
