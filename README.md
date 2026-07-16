# nvim

Personal Neovim config, built from scratch — no distribution (LazyVim, AstroNvim, etc.), `lazy.nvim` as the only plugin manager, LSP via Neovim's built-in client + Mason.

## Requirements

- Neovim ≥ 0.11
- A [Nerd Font](https://www.nerdfonts.com/) for icons (bufferline, neo-tree, lualine, telescope, etc.)
- `ripgrep` and `fd` for Telescope's live grep / find files
- `git`
- A full JDK (not just a JRE) for Java debugging — `nvim-jdtls`/`java-debug` need `javac`, not just a runtime

Everything else — plugins, LSP servers, formatters, linters, debuggers — self-installs via `lazy.nvim` and Mason on first launch.

## Structure

```
~/.config/nvim/
├── init.lua                  # entry point
├── ftplugin/                 # per-filetype settings (top-level, sibling of lua/ — required by Neovim's autoload mechanism)
│   └── java.lua               # jdtls startup + dap config
└── lua/
    ├── config/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   ├── autocmds.lua
    │   └── lazy.lua
    └── plugins/               # one file per plugin, auto-loaded by lazy.nvim
```

## Features

- **Completion / LSP**: `blink.cmp`, Mason-managed LSP servers (`clangd`, `jdtls`, others as installed)
- **Formatting / linting**: `conform.nvim`, `nvim-lint`, Mason-managed tools
- **Debugging**: `nvim-dap` + `nvim-dap-ui` + `mason-nvim-dap`, with a full Java debug setup (`nvim-jdtls`) — breakpoints, launch configs, JUnit test running, integrated console with stdin support
- **IDE layout**: `neo-tree.nvim` (file tree sidebar), `edgy.nvim` (panel docking), `bufferline.nvim`, `persistence.nvim` (session save/restore)
- **Navigation**: `telescope.nvim` (+ `fzf-native`, `ui-select`, `frecency` for MRU-ranked file search)
- **Editing**: `mini.comment`, `treesitter`, `gitsigns.nvim`, `indentline`
- **Diagnostics**: `trouble.nvim`

## Java debugging

Java support (`ftplugin/java.lua`, `lua/plugins/jdtls.lua`, `lua/plugins/dap.lua`) needs a full JDK on `PATH` (not a JRE-only install) for `java-debug`'s runtime resolution to succeed. `<F5>` starts a debug session — auto-detects `main` classes where possible, falls back to a manual FQCN prompt otherwise. Test running (`<leader>dtc`/`<leader>dtm`) requires a Maven/Gradle-shaped project.

## Portability

All paths resolve via `vim.fn.expand("~")` rather than being hardcoded, so the config works under any username once cloned.
