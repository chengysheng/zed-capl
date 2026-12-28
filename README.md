# CAPL support for Zed

A [Zed](https://zed.dev) extension providing [CAPL](https://www.vector.com) (Communication Access Programming Language, used by Vector CANoe / CANalyzer) language support for `.can` and `.cin` files.

## Features

- Tree-sitter syntax highlighting (keywords, types, functions, event headers, `@sysvar` / `$signal` / `this` references, comments, literals)
- Code outline: event handlers (`on message ...`, `on timer ...`), `testcase` / `testfunction`, functions, structs, enums, global variables
- Bracket matching and auto-closing
- Auto-indentation (`{ }` blocks, `case` labels, parentheses)
- Block comment toggle (default `Ctrl+/` uses `// `, block comments use `/* */`)
- Text objects for functions, structs/enums and comments
- Snippets for common CAPL constructs (`inc`, `var`, `onmsg`, `ontimer`, `onsysvar`, `ondiag`, `onstart`, `tc`, `func`, `if`, `for`, `while`, `switch`, `struct`, `enum`)
- **Go to definition** (`F12`, or `Ctrl+Click` on a name) for CAPL functions, `testcase` / `testfunction` names, variables, function parameters and enumeration members, backed by the companion [`capl-lsp`](https://github.com/chengysheng/capl-lsp) language server. It resolves definitions in the current file (including local scopes and parameters), in files pulled in via `#include`, and then anywhere in the workspace (`.can`/`.cin`, UTF-8 or GBK).

The grammar lives in a separate repository: [`tree-sitter-capl`](https://github.com/chengysheng/tree-sitter-capl) (referenced from `extension.toml`). The language server lives in [`capl-lsp`](https://github.com/chengysheng/capl-lsp).

## Installation

### From the Zed extension registry

Install **CAPL** from the Zed extensions page (`zed: extensions`). The extension
automatically downloads the matching `capl-lsp` binary from the
[`capl-lsp` releases](https://github.com/chengysheng/capl-lsp/releases).

If a `capl-lsp` binary is already on `PATH`, the extension uses it instead of
downloading one. Prebuilt language server binaries are currently published for
Windows x86_64; on other platforms build `capl-lsp` from source
(`cargo build --release`) and put it on `PATH`.

### As a dev extension

1. Open the command palette (`Ctrl+Shift+P`) and run `zed: extensions`.
2. Click **Install Dev Extension** and select this directory (`zed-capl`). Zed compiles `src/lib.rs` to `wasm32-wasip2` and the grammar to wasm on install.
3. Open any `.can` or `.cin` file. The language indicator should show **CAPL**; put the cursor on a name and press `F12` to jump to its definition.

For local grammar development, `extension.toml` can point `[grammars.capl] repository`
at a `file://` URL; after committing grammar changes run
`./scripts/sync-grammar-rev.sh` so `rev` matches the grammar repository HEAD,
then reinstall/reload the dev extension.

## Releasing

1. In `tree-sitter-capl`, push the grammar commit and run `./scripts/sync-grammar-rev.sh` here.
2. In `capl-lsp`, run `scripts/sync-grammar.sh` (vendored parser), bump the version, push, and create a GitHub release with assets named `capl-lsp-<os>-<arch>[.exe]` (e.g. `capl-lsp-windows-x86_64.exe`).
3. Bump `version` in `extension.toml` and `Cargo.toml`, push `zed-capl`, and update the `extensions/capl` submodule in the `zed-industries/extensions` registry repository (`extensions.toml` entry version must match).

## Development

```sh
# grammar changes (in ../tree-sitter-capl)
tree-sitter generate
tree-sitter test
node scripts/parse-local.mjs "<dir-with-can-and-cin-files>"

# point extension.toml at the new grammar commit
./scripts/sync-grammar-rev.sh
```

Query files live in `languages/capl/*.scm` and can be checked against the grammar with `tree-sitter query <file.scm> <source.can>` from the `tree-sitter-capl` directory.

## Limitations

- The language server (`capl-lsp`) currently only implements go to definition for functions, `testcase` / `testfunction` names, variables, parameters and enumeration members; there is no completion, diagnostics, hover or find-references yet.
- Standard CAPL keywords are matched case-sensitively; a few common case variants (`Void`, `mstimer`, `DiagRequest`/`DiagResponse` with qualifiers) are accepted explicitly. Event names after `on` are matched generically, so any casing works there.
- CAPL files saved in legacy encodings (for example GBK, marked with `/*@!Encoding:936*/`) are not decoded by the extension. If Chinese comments look garbled, reopen the file in Zed with **Reopen with Encoding** and pick GBK/GB18030. (The language server does decode GBK files it reads from disk.)

## License

MIT
