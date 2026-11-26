# tree-sitter-ethos

Tree-sitter grammar and editor highlighting support for authored Ethos
`.ethos` files.

The grammar reads Ethos as ethos-zero does: a protos structure whose meaning
comes from position. It names the structural forms and leaves the meaning to
position, so the sweet form, the canonical form, every root, and the `Type`
root the skills write all parse.

- `headed`: a symbol, optional angle constraints, a separator (`.`, `!` or
  `:`), and a body; `a.b.c` chains to the right
- `white_bracketed`: the enclosure of a vector type, `⟦ Lock ⟧`. Ethos itself checks that it contains exactly one type.
- `rooted`: a reference starting at an explicit source, `:protos:Error`.
- `applied`: a symbol with angle constraints and no separator, `Option<Lock>`
- `braced`, `bracketed`, `angled`: `{ }`, `[ ]`, `< >`
- `string` in guillemets and `meaning` in balanced parentheses, both opaque
- `symbol`, and a `comment` from `;` to the end of the line

## Local Checks

```sh
nix build
nix flake check
```

The flake builds `tree-sitter-ethos.wasm` through a Nix-native WASI toolchain.
It does not use tree-sitter's downloaded upstream wasi-sdk. The check path
regenerates the parser, runs tree-sitter corpus/highlight tests, parses every
fixture and self-description of the pinned ethos-zero and `test/fixtures`,
byte-compiles the Emacs mode, and checks that
the WASM artifact is a WebAssembly module.

```sh
nix build .#default
ls -l result/tree-sitter-ethos.wasm
```

## Editor Support

- `queries/highlights.scm`, `queries/locals.scm`, and `queries/folds.scm` are
  the canonical tree-sitter query files.
- `editors/emacs/ethos-ts-mode.el` provides an Emacs 29+ tree-sitter major
  mode: the root, import paths, capabilities, declaration heads, intrinsics
  and constants each take their own face.
- `editors/vscodium/` contains a VSCodium language-registration extension and
  `tree-sitter-vscode` settings for semantic-token highlighting.
