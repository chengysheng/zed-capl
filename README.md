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

The grammar lives in a separate repository: [`tree-sitter-capl`](../tree-sitter-capl) (referenced from `extension.toml`).

## Installation

### As a dev extension (current setup)

1. Open the command palette (`Ctrl+Shift+P`) and run `zed: extensions`.
2. Click **Install Dev Extension** and select this directory (`zed-capl`).
3. Open any `.can` or `.cin` file. The language indicator should show **CAPL**.

If `extension.toml` points to the grammar through a `file://` URL, keep the `tree-sitter-capl` directory at the referenced path. After pulling or committing grammar changes, run `./scripts/sync-grammar-rev.sh` so `rev` matches the grammar repository HEAD, then reinstall/reload the dev extension.

### Publishing to the Zed extension registry (not done yet)

1. Push `tree-sitter-capl` to a public GitHub repository (keep `src/parser.c` committed).
2. Push this repository to a public GitHub repository.
3. In `extension.toml`, change `[grammars.capl] repository` to the GitHub URL (HTTPS) and keep `rev` at the grammar commit SHA.
4. Fork `zed-industries/extensions`, add this repository as a submodule under `extensions/capl`, add an entry for `capl` to `extensions.toml` (version must match `extension.toml`), run `pnpm sort-extensions`, and open a pull request.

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

- No language server: completion, go-to-definition, diagnostics and hover docs are not provided (yet).
- Standard CAPL keywords are matched case-sensitively; a few common case variants (`Void`, `mstimer`, `DiagRequest`/`DiagResponse` with qualifiers) are accepted explicitly. Event names after `on` are matched generically, so any casing works there.
- CAPL files saved in legacy encodings (for example GBK, marked with `/*@!Encoding:936*/`) are not decoded by the extension. If Chinese comments look garbled, reopen the file in Zed with **Reopen with Encoding** and pick GBK/GB18030.

## License

MIT
