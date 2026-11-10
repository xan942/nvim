# nvim

Personal Neovim config, built from scratch — no distribution (LazyVim, AstroNvim, etc.), `lazy.nvim` as the only plugin manager, LSP via Neovim's built-in client + Mason.

## Requirements

- Neovim ≥ 0.11 (uses the native `vim.lsp.config()` API and the rewritten `nvim-treesitter`)
- `git`, `curl`, `unzip`, `tar`/`gzip`: lazy.nvim and Mason downloads
- `make` and a C compiler (`gcc`/`clang`): builds `telescope-fzf-native`
- [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter): `nvim-treesitter` compiles its parsers with it
- `ripgrep` and `fd` for Telescope live grep / find files (Debian/Ubuntu's `fdfind` name is detected automatically)
- `node` + `npm`: Mason installs prettier, eslint_d and the TS/JSON/YAML/Bash/Python language servers through npm
- `python3` with `venv`: Mason installs black, debugpy and yamllint into virtualenvs
- A full JDK (not just a JRE) for Java: `jdtls` needs Java 21+, and `java-debug` needs `javac` to start debug sessions
- A clipboard provider (`wl-clipboard` on Wayland, `xclip`/`xsel` on X11): the config yanks to the system clipboard
- A [Nerd Font](https://www.nerdfonts.com/) for icons (bufferline, neo-tree, lualine, telescope, etc.)

Everything else (plugins, LSP servers, formatters, linters, debuggers) self-installs via `lazy.nvim` and Mason on first launch. The first launch takes a minute or two while Mason works through its install list; check progress with `:Mason`.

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
    ├── matugen.lua            # optional, generated palette (gitignored), see Theming
    └── plugins/               # one file per plugin, auto-loaded by lazy.nvim
```

## Features

- **Completion / LSP**: `blink.cmp`, Mason-managed LSP servers (`clangd`, `jdtls`, others as installed)
- **Formatting / linting**: `conform.nvim`, `nvim-lint`, Mason-managed tools
- **Debugging**: `nvim-dap` + `nvim-dap-ui` + `mason-nvim-dap` (Python, C/C++/Rust via codelldb, Node JavaScript/TypeScript via js-debug), with a full Java debug setup (`nvim-jdtls`) — breakpoints, launch configs, JUnit test running, integrated console with stdin support
- **IDE layout**: `neo-tree.nvim` (file tree sidebar), `edgy.nvim` (panel docking), `bufferline.nvim`, `persistence.nvim` (session save/restore)
- **Navigation**: `telescope.nvim` (+ `fzf-native`, `ui-select`, `frecency` for MRU-ranked file search). `<leader>ff` / `<leader>fg` search the current project: the git root of the current file, or Neovim's working directory outside a repo
- **Editing**: `mini.comment`, `treesitter`, `gitsigns.nvim`, `indentline`
- **Diagnostics**: `trouble.nvim`
- **Colors**: `base16-nvim`, palette taken from `lua/matugen.lua` if present (see Theming), otherwise Neovim's built-in `habamax`

## Java debugging

Java support (`ftplugin/java.lua`, `lua/plugins/jdtls.lua`, `lua/plugins/dap.lua`) needs a full JDK on `PATH` (not a JRE-only install) for `java-debug`'s runtime resolution to succeed. `<F5>` starts a debug session — scans the project for `main` classes each time, falls back to a manual FQCN prompt otherwise. If Mason hasn't finished installing `jdtls`, opening a Java file shows a one-time notice instead of an error. Test running (`<leader>dtc`/`<leader>dtm`) requires a Maven/Gradle-shaped project.

## Theming

`lua/plugins/colorscheme.lua` loads `RRethy/base16-nvim` and applies the palette from `lua/matugen.lua` if that file exists. It's meant to be written by an external palette generator, such as the [Noctalia](https://github.com/noctalia-dev/noctalia-shell) shell's community **Neovim** template or any matugen setup with the same output path. The generator sends Neovim a `SIGUSR1` to reload colors live. The file is gitignored. Without it, the config falls back to `habamax`, so no theming tool is required.

## Portability

Nothing in the config is tied to a username, home directory or desktop: paths come from `vim.fn.stdpath()` or the current project, and theming tools are optional.
