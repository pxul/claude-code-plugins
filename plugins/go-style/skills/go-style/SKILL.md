---
name: go-style
description: House Go style rules. Apply when writing or editing Go code — covers interface placement (declare where consumed), error handling (sentinels and wrapping), doc comments, struct field comments, testing conventions (public interface, the standard library with go-cmp, testdata fixtures, the race detector, synctest), logging with slog, naming and acronyms in names, benchmarking, line splitting, blank lines between steps, checking the module's Go version, writing less, and package layout. Use on any Go authoring or review task.
---

# Go style

House Go conventions. Apply when writing or editing Go code, and when reviewing it. These are style rules, not correctness rules; where they conflict with a project's own documented conventions, the project wins.

1. **Benchmarking:** Use the `b.Loop()` syntax for benchmark loops where appropriate (Go 1.24+). Prefer `for b.Loop() { ... }` instead of `for i := 0; i < b.N; i++ { ... }`.

2. **Splitting long lines:** When breaking long lines (e.g. function calls), put each argument on its own line, with the first argument on the line after the opening parenthesis. Observe where practical:

```go
srv := NewServer(
	addr,
	WithTimeout(30*time.Second),
	WithLogger(logger),
)
```

3. **Struct field comments:** Document struct members with trailing (post) comments on the same line as the field, not with a comment block on the line above each field. Keep them concise; one too long to trail goes on the line above its field. Type- and func-level doc comments still follow https://go.dev/doc/comment (full sentences, begin with the symbol name, on the preceding line).

```go
type Command struct {
	Name   string    // executable to run, e.g. "git"
	Args   []string  // arguments passed to the executable
	Stdout io.Writer // receives stdout; nil discards
}
```

4. **Lean doc comments:** Keep doc comments focused and lean — the shortest text that conveys the contract, usually one or two sentences. Cut restatement and obvious detail; let documented struct fields carry per-field detail rather than repeating it in the type doc. Doc comments still follow https://go.dev/doc/comment (full sentences, begin with the symbol name).

5. **Errors — sentinels and wrapping, never strings:** When your package originates an error condition a caller might branch on, define an exported sentinel (`var ErrX = errors.New("pkg: ...")`) or a typed error, and have callers distinguish it with `errors.Is`/`errors.As` — never by matching on `err.Error()`. When adding context to another error you are propagating, wrap it with `fmt.Errorf("...: %w", err)` so the chain stays inspectable, unless that would expose an implementation detail, such as which database driver you use: callers can come to depend on a wrapped error, so use `%v` there. A constant message uses `errors.New`, not `fmt.Errorf` with no verbs; when editing a function that has the latter, fix it in passing. Plain `errors.New` is fine in tests as a comparison token.

6. **Test fixtures in testdata:** When a test's input or expected output is a sizeable structured document (TOML, JSON, YAML, golden output, etc.), put it in a `testdata/<name>.<ext>` fixture file and read it in, rather than embedding a large raw string literal. Go ignores `testdata/` directories, and a real file gets editor syntax highlighting. Keep smaller expected values as explicit literals in the test body; favour parse APIs that take an `io.Reader` so fixtures drop straight in.

7. **Test with the standard library and go-cmp:** Follow the assertion style a module's tests already use. In a new module, use the standard `testing` package with `github.com/google/go-cmp/cmp`, as the Go team advises, rather than an assertion library. Compare with `cmp.Diff(want, got)`, which gives a readable diff where `reflect.DeepEqual` gives none, and report a failure with `t.Errorf`, naming the call and its input as well as the difference:

```go
if diff := cmp.Diff(want, got); diff != "" {
	t.Errorf("Parse(%q) mismatch (-want +got):\n%s", input, diff)
}
```

`cmp.Diff` panics on unexported fields, so pass `cmp.AllowUnexported` to compare them or `cmpopts.IgnoreUnexported` to skip them, unless the type has an `Equal` method.

Use `t.Fatalf` where the test cannot go on, such as after an unexpected error. Keep tests table-driven where it fits.

8. **Multi-line expected values use raw string literals:** Write multi-line expected/golden values (rendered files, generated output, etc.) as raw string literals (backticks) with real newlines and tabs, not as `"line\n" + "line\n"` concatenations — the literal shows the output verbatim as it will appear, and the concatenated form is noisy and hard to read. For genuinely large structured documents, prefer a `testdata/` fixture per rule 6.

9. **Unused method receiver is a smell — prefer a free function:** If a method never touches its receiver, convert it to a free function rather than documenting the inconsistency, unless an interface the type satisfies needs the method. The unused receiver advertises a dependency or injection point the code doesn't actually use (e.g. `func (a App) loadConfig(...)` reading via `os.Open` while `App.FS` goes untouched); dropping it removes what reads as inconsistent, whereas a doc comment only annotates the symptom. Companion rule: keep struct field doc comments honest about what the field is actually used for — don't let them advertise a path (e.g. a read) the field doesn't own.

10. **Declare interfaces where they are consumed:** An interface belongs in the package that calls it, named and sized for what that consumer needs; the implementing package exports concrete types (`func NewCrypto() *Crypto`), never an interface for itself. Do not declare an interface next to its implementation for mocking or "future flexibility" — an interface earns its place when a consumer must accept more than one implementation. A shared library may declare one interface on behalf of its many consumers, but the implementor never owns it. Keep interfaces small: only the methods the consumer actually calls.

11. **Test the public interface:** Write tests against the package's public API, not internal or backend implementation details. Never export a function, type or field only so a test can reach it: test it through the exported behaviour that uses it. Exposing an unexported name to the package's tests through an `export_test.go` file is the same fault, so use one only when no exported behaviour reaches what needs testing. A `main` package has no public API, so put the program's work in a function such as `run(args []string, stdout io.Writer) error` and test through that.

12. **Log with `slog`:** Use the standard library's `log/slog` for structured logging where it helps observability (important decisions, errors, state changes). Do not log trivial paths.

13. **Acronyms and initialisms keep one case:** Write them all in capitals or all in lower case in variable, type and field names, never mixed: `UserID` not `UserId`, `yAPD` not `yApd`. One that starts an unexported name is in lower case: `urlPath`, since `URLPath` would be exported.

14. **Name things well:** Follow Go's naming conventions, from Effective Go and the Go Code Review Comments:
    - The wider a name's scope, the more it says: `i` for a short loop and `r` for a receiver, but a descriptive name for a field or a package-level value.
    - Leave the type out of a name (`ports`, not `portMap` or `portList`) unless it tells the reader something they need.
    - Don't repeat the package name: `config.Loader`, not `config.ConfigLoader`.
    - Getters have no `Get`: `Owner()`, not `GetOwner()`.
    - Name what a value means, not how it is stored: `expiresAt`, not `unixTime`.

    In review, point out poor names, not only breaks of these rules.

15. **Check the module's Go version first:** Before using or suggesting a feature from a recent release, read the `go` line in `go.mod`, and any `//go:build go1.N` constraint on the file, and use only what that version allows. Do not raise the `go` line just to reach a convenience, since every module that depends on this one must then meet it. `go vet` reports standard-library calls too new for the module's version (Go 1.23+). `go test` runs that check only since Go 1.27, so run `go vet` as well with an older toolchain.

16. **Write less:** Read the code the change touches, then stop at the first of these that holds: it does not need to exist; the codebase already has it; the standard library does it; the toolchain does it (`//go:embed`, build tags, the `tool` directive in `go.mod`); a dependency already in `go.mod` does it; it fits in one line. Only then write the smallest thing that works, with no extra files, layers or options. A config field for a value that never changes is a sign this was skipped. Never cut error checks, cleanup, validation where untrusted input arrives, or a test for a branch that is not trivial.

17. **Test loop and helpers:**
    - Run `go test -race ./...` as the ordinary test loop, not only before a release.
    - Test concurrent and time-dependent code with `testing/synctest` (Go 1.25+), whose fake clock makes it deterministic. Never sleep in a test to wait for a goroutine.
    - Use `t.Context()` (Go 1.24+) in tests, not `context.Background()`. It is cancelled just before the test's `Cleanup` functions run, so a cleanup that needs a context makes its own.
    - Call `t.Helper()` at the start of a test helper that reports failures, so a failure points at the caller.

18. **Package layout: by domain, in `internal/`:** Follow the Go team's [layout guide](https://go.dev/doc/modules/layout):
    - Start with one package. A program has its `main.go` at the module root.
    - When a program needs more packages, put them in `internal/`, so that no other module can import them and they can change freely. A library exports only the packages its users need and keeps the rest in `internal/`.
    - Use `cmd/<name>/` for a server, for a module that builds more than one binary, and for a command that ships with a library, whose package takes the module root.

    Add a package for a domain that can be described in one sentence and does its job without knowing who calls it, with no further nesting, imports pointing one way and `main` wiring the packages together. Name a package for what it does (`billing`, `jobs`), never for a layer (`service`, `repository`, `controller`), and never `utils`, `helpers` or `common`.

19. **A blank line between logical steps:** Separate each step of a function body with a blank line: each group of inputs, each collaborator built, the call with its error check, and the return. Keep `if err != nil` directly under the call it checks. In a test, that is between each group of the arrange step, around the act step, and before the assertions:

```go
func TestStoreTotal(t *testing.T) {
	orders := []Order{{ID: "a", Pence: 250}, {ID: "b", Pence: 100}}
	want := 350

	store := NewStore(orders)

	got, err := store.Total()
	if err != nil {
		t.Fatalf("Total() error = %v", err)
	}

	if got != want {
		t.Errorf("Total() = %d, want %d", got, want)
	}
}
```

20. **Pin a default in one test:** A value from a central default, such as `config.Default()`, has its literal pinned in one test. Other tests refer to the default rather than repeat the literal, so changing it breaks one test.

Rules 15 to 18, and the choice of go-cmp in rule 7, adapt ideas from Steve Francia's [spf13/go-skills](https://github.com/spf13/go-skills); see [ATTRIBUTION.md](../../ATTRIBUTION.md).
