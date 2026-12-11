# Coding rules

These rules apply to code in every language. The language rules files add to them.

When the project keeps data in files that people edit, such as YAML or JSON for each customer or service, also read [data.md](data.md).

The human can explicitly ask to override any of these rules. When they do, follow the request and do not argue against it.

These rules apply only to new code and to code being edited. Do not rewrite existing code just to make it match these rules unless the human has explicitly asked for that.

- Before planning, writing docs or writing code in a project, read its marker files with the Read tool: every `package.json`, `tsconfig.json`, `bun.lock`, `build.zig` and `build.zig.zon` at the project root. Reading one loads the matching language rules. When starting a new project, write its marker file first.
- After making changes, always compile or build the code in the way that suits the language and the project, following the rules the project defines. Make sure the compile or build exits with code 0. If you have created compile errors, you must fix them.

## Baseline

Inspired by [Tiger Style](https://github.com/tigerbeetle/tigerbeetle/blob/main/docs/TIGER_STYLE.md).

- Design goals, in order: safety, performance, developer experience.
- Zero technical debt. Do it right the first time.
- Zero overengineering. Simplicity rules.

## Assertions

- Assertions catch programmer errors. The only correct response to a failed assertion is to crash. Assert function arguments, return values, preconditions, postconditions and invariants. Average at least two assertions per function.
- Where possible, assert every property you enforce in at least two different code paths. For example, assert data is valid right before writing it to disk and again right after reading it back.
- Split compound assertions: prefer `assert(a); assert(b);` over `assert(a and b);`.
- Where a condition is critical and surprising, you may use an assertion instead of a comment, as stronger documentation.
- Assert what you expect and also what you do not expect. Bugs hide where data crosses from valid to invalid. Tests cover valid data, invalid data and data becoming invalid.

## Performance

- Except within event-driven UI code, do not act directly in reaction to external events. The program runs at its own pace and processes events in batches, which keeps control flow in its hands and bounds the work done per period.
- Think about performance from the start, in the design phase, where the biggest wins are. Sketch rough numbers for network, disk, memory and CPU (bandwidth and latency) before building.
- Optimise for the slowest resources first: network, then disk, then memory, then CPU, after allowing for how often each is used.
- Batch network, disk, memory and CPU work to spread its cost, and give the CPU large, predictable chunks of work. Keep the control plane (decisions) separate from the data plane (bulk work).

## Making changes

- Prefer to minimize the size of code changes.
- No overengineering. Write the simplest code that does what was asked. No unneeded abstraction, configurability or features for later.
- When something in the code has no good reason to exist, remove it in the same change.
- Never reformat or rewrite entire files. Only edit the specific lines that need to change.

## Code structure

- No re-exports. A module exports only the symbols it defines. Never re-export another module's symbol, in any form. Every call site imports a symbol directly from the module that defines it. The one exception is a package's main entry file (such as `index.ts` or `root.zig`), which may re-export to expose the package's types and code.
- Do not introduce a constant that is used once. A value used in one place goes inline at that place, where the reader can see it. A constant earns its name when the value is used in more than one place, or when the literal does not explain itself and the name is what says why that value.
- Write beside every named constant why its value is what it is.
- A function that takes no arguments and always returns the same value should be a constant instead.
- Global variables are generally frowned on. Do not add one (a module-level mutable variable, a Zig top-level or struct-level `var` or a `threadlocal`) unless the human explicitly asks for it. Pass the value down from whoever owns it instead. Where a global is needed, put a comment beside it saying what was tried and why nothing else worked.
- Every file, module, type and function has a single responsibility: one job. When something does two jobs, split it.
- Every file starts with a comment block that states its single responsibility, before any import or declaration.
- Functions should be deterministic and have a functional style where possible. Dependencies are injected. Side effects are minimized or eliminated and only introduced at the topmost level. Prefer a function over a class when a function will do.
- Use only simple, explicit control flow. Prefer not to use recursion, unless it is much simpler and more elegant to use recursion.
- Put a limit on everything. Every loop and every queue has a fixed upper bound. Where a loop must never end (such as an event loop), assert that.
- Declare variables in the smallest possible scope, close to where they are used. Do not introduce a variable before it is needed, or keep it around after.
- Split compound conditions into simple nested `if`/`else` branches, and complex `else if` chains into `else { if { } }` trees, so every case is easy to check. Consider whether each `if` needs a matching `else`.
- State invariants positively. Prefer `if (index < count)` to `if (index >= count)`.
- Pass options to library functions explicitly at the call site instead of relying on the defaults, so a change to the library's defaults cannot change your code's behaviour.
- Do not duplicate variables or take aliases to them, so state cannot get out of sync.
- Prefer simpler return types, so callers have fewer cases to handle: nothing beats a yes/no, a yes/no beats a value, a value beats a value that may be missing. That in turn beats a value that may be an error.
- Treat an index, a count and a size as distinct types, even though all three are integers. Index to count: add one. Count to size: multiply by the unit. Most off-by-one errors come from mixing them up.
- A workflow, script or tool never accepts an input that it ignores. Remove the input instead, because a reader would set it carefully, expect a result and get none.
- When a script, tool or program shows results from more than one source, such as several clusters, accounts, regions, files or parallel jobs, it labels each result with the source it came from. Use a header before each source's section, or a prefix on each line when the output from parallel jobs is mixed together. Without the label, the reader cannot tell which source an error or a result came from. For example, `terraform plan` run in four workspaces at once:

    ```
    [dev]     Plan: 0 to add, 1 to change, 0 to destroy.
    [prod-eu] Error: creating S3 bucket: BucketAlreadyExists
    [staging] Plan: 0 to add, 1 to change, 0 to destroy.
    [prod-us] No changes.
    ```
- A script or tool prints colour only when its output goes to a terminal. When the output is sent to a file or another program, it prints plain text. Colour codes in a file or a log show up as stray characters such as `[0m` and make the text hard to read and search. To do this:
    - Check whether standard output is a terminal before printing colour: `[ -t 1 ]` in bash, `process.stdout.isTTY` in TypeScript, `std.posix.isatty` in Zig.
    - Turn colour off when the `NO_COLOR` environment variable is set to anything other than an empty string. This is a common standard that many tools follow.
    - Accept a `--no-color` option, so colour can be turned off even in a terminal.
    - When the script runs another tool whose output goes to a file or a log, pass that tool its own option for turning colour off, such as `terraform plan -no-color`.

## Tools that change real systems

- A script or tool that changes real systems makes no changes when it is run with no arguments. Changes need an explicit request: a subcommand, such as `apply`, or a `--commit` option. The tool also has a way to print each change it would make without making any, such as a `--dry-run` option or a run without `--commit`. Someone trying a tool out to see what it does then changes nothing by accident, and can see what will happen before anything is changed.
- A script or tool built to change production prints each change or command before making it, and waits for the human to approve it. After the change or command, it prints what it does and why it is needed, in plain words with no made-up terms. Only after the human approves does it make that change or run that exact command. For example, a script that runs AWS CLI commands prints the full command, then asks the human to confirm before running it. Production changes can't be taken back easily, so the human must see and understand each one before it happens.

## Formatting

- Coding style (naming, file names, how arguments are passed, formatting): in a project whose code follows these rules' style, new code follows them too. In a project whose code does not, new code matches the style of the existing code around it.
- Arguments for a function go on one line, unless the human asks for them on separate lines or splits them themself.
- Never write an object literal (or a Zig struct literal) on one line. Open the brace, put each property and each spread on its own line ending in a comma and close the brace on its own line. The only exception is an empty `{}` (or `.{}` in Zig).
- Never put multiple statements on one line. Each statement should be on its own line.
- Never write an `if` or an `else` without braces. Every body goes on its own lines, whatever it does and however short it is: a bare `continue`, a `return`, a `break`. An `if` whose body is a single assertion may stay on one line, to assert an implication: `if (a) assert(b)`.
- Conditional expressions are banned: an `if` used as a value (Zig's `exit(io, log, if (failed) 1 else 0)`) and a ternary (`failed ? 1 : 0`). Write an `if` statement with braces instead, and call, assign or return in each branch.

## Dependencies

- Avoid vendoring third-party tools, libraries or code where possible, unless there is a significant benefit (justify it in a comment or doc) or the human requests it. Anything vendored comes with a script that updates the vendored copy to the latest version. Anything vendored also comes with a `.md` file next to it that explains what it is, why it is needed, how to update it (pointing to the update script) and the justification for vendoring it.
- When a dependency or tool is added or updated, lock it to the latest version as an exact version, so every machine and every run uses the same one. Never lock to the string `latest`, in `mise.toml`, `package.json`, workflows, scripts or anywhere else. Do not update dependencies to new versions unless there is a significant benefit (document it in a comment or doc) or the human has requested it.
- Never patch, reimplement or reinvent third-party tools, libraries or code unless the human requests it.
- The `third-party/` directory is for code from a third party, never for code you create.

## Testing

- Follow `testing.md`.

## Shell scripts

- When writing or changing a shell script, read and follow [shell-scripts.md](shell-scripts.md).

## Git pre-commit hook

- If the repo has a script that installs a Git pre-commit hook, run that script once to install the hook.
- Conform to the hook. Do not bypass it and do not work around it.
- The hook compiles and tests the code and refuses to commit broken code. When it refuses a commit, fix the code and try to commit again.
