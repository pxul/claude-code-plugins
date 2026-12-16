# ADR Format

ADRs live in `docs/adr/` and follow the house `doc-conventions`, restated here so this skill stands alone:

- Filename is `NNN-kebab-case.md`, numbered sequentially: `001-slug.md`, `002-slug.md`, …
- Title is `# NNN — Sentence case description`: the number, a space, an em dash, a space, then a sentence-case description. No `ADR-` prefix, no colon. Acronyms stay capitalised (`HTTP`, `HTTPServer`).
- Status is a plain line, `Status: Proposed` — not bold, not frontmatter. Other values: `Accepted`, `Deprecated`, `Superseded by NNN`.
- A new ADR is `Proposed` while its change is in review, since a decision is the team's, not its author's. Set it to `Accepted` in the last commit before the change merges, once the team has agreed it.
- When a specification or the code seems to contradict an `Accepted` ADR, raise it and set out the possibilities: the ADR is superseded, it has not been put into effect yet, or the responsibility has moved elsewhere. Change its status only once the user has said which.
- No horizontal-rule (`---`) separators anywhere in the body.

Create the `docs/adr/` directory lazily — only when the first ADR is needed. Scan it for the highest existing number and increment by one.

## Template

```md
# 001 — Short sentence-case title of the decision

Status: Proposed

{1-3 sentences: what's the context, what did we decide, and why.}
```

That's it. An ADR can be a single paragraph. The value is in recording *that* a decision was made and *why* — not in filling out sections. Add **Considered Options** or **Consequences** sections only when the rejected alternatives or non-obvious downstream effects are worth remembering.

## When to offer an ADR

All three of these must be true:

1. **Hard to reverse** — the cost of changing your mind later is meaningful
2. **Surprising without context** — a future reader will look at the code and wonder "why on earth did they do it this way?"
3. **The result of a real trade-off** — there were genuine alternatives and you picked one for specific reasons

If a decision is easy to reverse, skip it — you'll just reverse it. If it's not surprising, nobody will wonder why. If there was no real alternative, there's nothing to record beyond "we did the obvious thing."

### What qualifies

- **Architectural shape.** "We're using a monorepo." "The write model is event-sourced, the read model is projected into Postgres."
- **Integration patterns between contexts.** "Ordering and Billing communicate via domain events, not synchronous HTTP."
- **Technology choices that carry lock-in.** Database, message bus, auth provider, deployment target. Not every library — just the ones that would take a quarter to swap out.
- **Boundary and scope decisions.** "Customer data is owned by the Customer context; other contexts reference it by ID only." The explicit no-s are as valuable as the yes-s.
- **Deliberate deviations from the obvious path.** "We're using manual SQL instead of an ORM because X." Anything where a reasonable reader would assume the opposite. These stop the next engineer from "fixing" something that was deliberate.
- **Constraints not visible in the code.** "We can't use AWS because of compliance requirements." "Response times must be under 200ms because of the partner API contract."
- **Rejected alternatives when the rejection is non-obvious.** If you considered GraphQL and picked REST for subtle reasons, record it — otherwise someone will suggest GraphQL again in six months.