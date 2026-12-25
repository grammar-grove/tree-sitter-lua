# tree-sitter-lua

[![CI](https://github.com/grammar-grove/tree-sitter-lua/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-lua/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Lua, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [tree-sitter-grammars/tree-sitter-lua](https://github.com/tree-sitter-grammars/tree-sitter-lua). Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Dialects

Lua 5.1 to 5.5 and LuaJIT 2.1. From LuaJIT's syntax extensions the grammar covers the number suffixes and the
operators: `! && || != ??`, `?:`, `?.`, compound assignment and `~>>`. `continue`, `const`, short function expressions
and underscores in number literals are not covered. Standard Lua parses as before.

## Known limitations

- A quoted string is allowed to span lines.
- Many long brackets that are never closed (thousands of `--[==[` or `[[` openers) parse in quadratic time.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
