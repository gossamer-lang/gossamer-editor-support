# tree-sitter-gossamer

A [tree-sitter](https://tree-sitter.github.io/) grammar for the Gossamer
programming language.

## Build

```bash
npm install
npx tree-sitter generate
npx tree-sitter build
```

To smoke-test against a `.gos` source:

```bash
npx tree-sitter parse path/to/file.gos
```

## Editor wiring

- **Neovim** via `nvim-treesitter`: see `../neovim/`.
- **Helix**: see `../helix/`.
- **Zed**: see `../zed/`.
- Any other tree-sitter consumer: register `scope = "source.gossamer"`,
  file types `["gos"]`, and point the highlights query at
  `queries/highlights.scm`.

## Status

Tracks Gossamer 0.87.0: collection literals (`#[..]` Vec, `#{..}` Set,
`{k: v}` Map), triple-quoted `""" ... """` strings, interpolated
`f"..."` strings with their holes and format specs (`f"""..."""` reads
as one string), `cohort { }` and `arena { }` blocks, `comptime` blocks
and functions, `let ... else`, `if let` / `while let` chains, labels,
open ranges, slice patterns, tuple index access (`t.0.1`), both closure
forms (`|x| body` and `fn(x) { }`), the `name!(..)` spelling the
compiler rewrites to a call, `?` propagation, `as` casts and the
wrapping `as%`, turbofish calls (`json::decode::<T>(...)`),
const-generic literal arguments, closure trait types (`Fn(i64) ->
i64`), associated types and their equality constraints (`T:
Iterator<Item = i64>`), parameter defaults and `name: value` arguments,
braced named-struct literals with keyed and `..base` fields,
variant-level attributes (`#[default]`), comma-list bindings and
assignments (`let tx, rx = channel()`, `a, b = b, a`), the wrapping
operators (`+%`, `-%`, `*%`) and masking shifts (`<<%`, `>>%`), calls on
a call's result (`make(3)(4)`), range patterns bounded by constants and
negative literals (`i64::MIN..=-1`), declared names in any case (`struct
shapes_point`, `enum C { red }`), opaque `type` and bodiless `static`
declarations in `extern` blocks, `packed enum` and `enum Level: u16`
representations, field defaults (`width: i64 = 800`), type bodies that
hold a type's functions, associated types, and constants after its
fields, with the traits they implement listed after the name (`struct
Sieve: Bench { limit: i64  fn run(&mut self) { .. } }`, `struct
Pair(i64, i64): Display { .. }`, `enum Level: u16 + Display { .. }`),
weak capture lists (`[weak o] || ..`), `mut` closure parameters
(`|mut l| ..`), `newtype` aliases, `pub(package)`, grouped `use
{std::{env, fs}, util::add}`, `use "example.com/pkg" as alias`, raw
strings holding quotes (`r#"a "b""#`), the block words as ordinary
names (`let select = 1`, `q.defer()`), and UAX #31 Unicode identifiers.

Delimited lists take a newline wherever a comma would go, so struct
fields, enum variants, arguments, and match arms parse unseparated
across lines. `src/scanner.c` is the external scanner: it lexes nesting
block comments, triple-quoted strings, raw strings, the zero-width
separator that a line break stands for, and the zero-width statement end
before a line that opens with `&`, `*`, `-`, `|`, or `||`, which the
language reads as a new statement rather than a continued expression.
Compile it alongside `src/parser.c`.

Every `.gos` file in the Gossamer repository that `gos parse` accepts,
and every example in its documentation, parses without ERROR nodes;
`test/corpus/` locks the tree shapes
(`npx tree-sitter test`). The grammar still favors highlighting over
full fidelity with the upstream `gos` parser, so a malformed program
may produce local ERROR nodes that don't impact highlighting elsewhere
in the file.
