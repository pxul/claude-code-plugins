#!/bin/sh
# Shows the user how many items wait in the project's meta/backlog.md and which
# projects they came from. An item handed over opens "From <project>, <date>",
# so one that does not is the project's own. Recurring items, each under a third
# level heading, are counted apart. An empty or missing backlog shows nothing.

backlog="${CLAUDE_PROJECT_DIR:-.}/meta/backlog.md"
[ -f "$backlog" ] || exit 0

recurring=$(awk '
	/^## / { section = /^## Recurring/ }
	/^### / && section { n++ }
	END { print n + 0 }' "$backlog")

# The first awk prints each item's source, or an empty line for the project's
# own, without the characters that would need escaping in JSON.
awk '
	function finish() { if (item) print source; item = 0; source = "" }
	/^## / { finish(); item = !/^## Recurring/ }
	/^From [^,]+, [0-9]/ && item && source == "" {
		source = $0
		sub(/^From /, "", source); sub(/,.*/, "", source); gsub(/["\\[:cntrl:]]/, "", source)
	}
	END { finish() }' "$backlog" | sort | uniq -c | sort -rn |
	awk -v recurring="$recurring" '
	{
		n = $1; total += n
		sub(/^ *[0-9]+ ?/, "")
		if ($0 == "") own = n
		else list = list "\\n- " n " from " $0
	}
	END {
		if (!total && !recurring) exit
		if (list != "" && own) list = list "\\n- " own " from this project"
		if (!total) count = recurring " recurring backlog item" (recurring == 1 ? "" : "s")
		else count = total " backlog item" (total == 1 ? "" : "s") (recurring ? ", plus " recurring " recurring" : "")
		print "{\"systemMessage\": \"" count list "\"}"
	}'
