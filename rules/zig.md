---
paths:
  - "**/*.zig"
  - "**/build.zig.zon"
---

# Zig coding rules

The human can explicitly ask to override any of these rules. When they do, follow the request and do not argue against it.

These rules apply only to new code and to code being edited. Do not rewrite existing code just to make it match these rules unless the human has explicitly asked for that.

- Watch for buffer bleeds: a buffer that is not fully used, with its padding not zeroed, which can leak data.
- Show your intent with division: use `@divExact()`, `@divFloor()` or `std.math.divCeil()` so the reader knows you have thought about rounding.
- Assert the relationships between compile-time constants, to check and document invariants and type sizes before the program runs.
- A shared code library never reads the environment. Any input the library needs is passed in explicitly, never read by the library itself, because letting it read what it wants is a security issue.

## Project layout

To be added.

## Imports and exports

- Every `@import` goes in a `const` declaration at the top of the file. Never write `@import` anywhere else: not inside a function, a type, a parameter list or an expression.

## Functions

- Stick to deterministic functional-style global functions where possible unless the human instructs you otherwise. Avoid member functions and vtables.
- When a function calls a helper or callback of its own, prefix the helper with the caller's name: `read_sector()` and `read_sector_callback()`.
- Callbacks go last in the list of parameters, because they are invoked last.
- Use an options struct when arguments can be mixed up. A function taking two `u64`s must use one. If an argument can be `null`, name it so `null` at the call site is clear. Pass dependencies like an allocator positionally, most general first.
- Place an options struct immediately before the first function that uses it.
- If an argument over 16 bytes should not be copied, pass it as `*const`, to catch accidental copies on the stack.
- Construct larger structs in place by passing an out pointer to `init`, rather than returning them by value. If any field is built in place, build the whole containing struct in place too.

## Types

- Use explicitly sized types like `u32` for everything. Avoid architecture-specific `usize`.

## Formatting

- Wrap the body of every `if` statement in curly brackets, even when it is one line.
- Never run `zig fmt`: it causes unnecessary formatting changes.
- Hard limit all lines to at most 100 columns. To wrap a signature, call or data structure, add a trailing comma and let `zig fmt` do the rest.
- When updating code, do not break an existing function or function call over multiple lines: it makes the diff difficult to review. Breaking a new one is fine.
- Use blank lines to group a resource allocation with its `defer`: a blank line before the allocation and after the `defer`, so leaks are easier to spot.

## Builds

- Always use a debug build for local and test builds and workflows. Use ReleaseSafe by default for production releases, unless the project rules say otherwise.

## Naming

- Use `snake_case` for function and variable names.
- Use kebab-case (lowercase with hyphens) for file and directory names, for example `select-key.zig` and `node-readline/`, never `select_key.zig`.
- Make every function `pub` so a unit test can reach it, and prefix with two underscores a function that is intended to be private and exposed only for its test: `renameIntoPlace` becomes `__renameIntoPlace`.
- Give names meaning beyond their type. `gpa: Allocator` and `arena: Allocator` say more than `allocator: Allocator`.
- Name a function so it says what it does or what it returns; a bare noun naming only the type is too little.

## Memory

- Arenas are banned. Do not use an arena allocator, including in tests, unless the human has approved that use. The name `arena` (or similar) is not allowed for allocators, except for exceptions approved by the human.
- Never initialise a debug allocator in production or release code. Debug allocators must be used in all tests, except where the human has approved otherwise, so leaks fail tests.
- Never write an arena allocator, a stored allocator or a stored `std.Io` into the code without first asking the human and getting explicit authorisation back. The agent can never decide to use one itself. The question must be asked on its own, not buried in a wall of text, and a question hidden like that never counts as permission granted. Every authorised use carries a comment saying the human authorised it.
- Every allocation has one owner and one free. The owner decides when the memory is no longer used; it is not necessarily the function that allocated it. Transfer ownership rather than copying. Copy when two owners need the same bytes, when the value must outlive the allocation it borrows from, or when ownership at a boundary is unclear; borrow only when the lifetime is provable at the allocation site.
- Avoid `dupe` unless it is absolutely necessary.
- A function that returns allocated memory returns it owned and says so in its doc comment. Its caller frees it.
- A function that borrows memory never frees it. A slice passed in as an argument is borrowed unless the function's doc says it takes ownership.
- Never free a value a caller still owns. A container that stores a key or value the caller also keeps duplicates it and frees its own copy.
- Free with the allocator that allocated, on the thread that allocated.
- An allocator is used by one thread only. Each thread makes its own.
- An allocator or a `std.Io` is never stored in a struct. Every function that needs one takes it as an argument and passes it to what it calls. The only exception is an allocator that wraps another allocator, which must keep its backing allocator in order to forward to it.
- The global allocator (`std.heap.smp_allocator`, `std.heap.page_allocator`) is used only in a root call. Never ignore a passed-in allocator, and never replace one with a global allocator.
- Use `std.json.parseFromSlice`, which returns `std.json.Parsed(T)`, not `parseFromSliceLeaky`. Free the parse with `deinit` once the values made from it are no longer used.
- If a result must outlive the parse, copy the strings and values it keeps, free the parse, and give the result to its owner; or return the parse alongside the result and free both together. Do not return slices that borrow a parse the caller does not receive and free.
- Use `toOwnedSlice` to turn an ArrayList into an exact-size slice before returning it. A returned `items` slice keeps the capacity the list grew to.
- Ownership flags are to be avoided. A value should either be owned by the struct or borrowed from something whose lifetime is known, not switch between the two at runtime. If one struct needs both cases, use separate types for the owning and borrowing versions, or copy the value so the struct always owns it.
- When an owned value is replaced, free the old one at once unless something can still read it. If a reader can still reach it, keep it only until that reader is finished or the owner is destroyed, then free it. A borrowed value is not freed here at all.
- Use `defer` for the success path and `errdefer` for each partial allocation that must be undone on an error path. Do not rely on a later `defer` to clean up something that failed before it was reached.
- A `defer` runs at the end of its scope and reads its variable at that moment, not where it is written. If the variable is reassigned or its memory is freed before then, the defer acts on whatever it holds at the end. Capture the value in a `const` local and defer the free on that.
- A leak report names where the memory was allocated, not necessarily where it should be freed. Follow the stack to the owner and fix the free there: free where the caller stops using the value, or where the owner stops keeping it.

## Error handling

To be added.

## Testing

- Tests go in their own file beside the code: `config.zig` is tested by `config.test.zig`. This keeps code changes and test changes apart in a diff.
- The code file imports its test file at the bottom, or the tests never run:

  ```zig
  test {
      _ = @import("config.test.zig");
  }
  ```

  A package root that re-exports its modules must also reference each one in its own `test` block, or their tests never run.
- Every Zig test uses `std.testing.allocator`, never an arena allocator, so a leak fails the test rather than being invisible, and everything that can fail to allocate gets a `std.testing.checkAllAllocationFailures` test.
