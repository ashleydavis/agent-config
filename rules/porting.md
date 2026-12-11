# Porting rules

These rules apply when porting code from one language to another.

When the port follows a source repo that keeps changing, also read and follow [repo-migration.md](repo-migration.md).

- Port each source file to the same path and name, with the new language's extension. List each exception, with its reason, in the port's docs.
- Keep messages and output text identical to the source.
- Copy test fixtures, such as snapshot files, from the source unchanged.
- When porting code, take each expected test answer from a run of the original on the test's input. Never work out an expected answer by reading the code.
- When porting a TypeScript interface to Zig, never hand-roll a vtable (a struct of two or more function pointers). In order of preference, use the standard library's own interface, a plain struct of values, one function pointer with a context or a tagged union.
