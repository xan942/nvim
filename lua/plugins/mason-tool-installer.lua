return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = { "BufReadPre", "BufNewFile" }, -- same trigger as mason-lspconfig, so it's installing alongside LSP servers
    config = function()
      require("mason-tool-installer").setup({
        ensure_installed = {
          -- formatters (Phase 2)
          "stylua",
          "shfmt",
          "black",
          "prettier",
          "google-java-format",
          -- linters (Phase 3)
          "ruff",
          "shellcheck",
          "eslint_d",
          "yamllint",
          -- debuggers (Phase 7)
          "codelldb",
          "debugpy",
          -- Java debug/test bundles (Phase 9)
          "java-debug-adapter",
          "java-test",
        },
      })
      -- run explicitly instead of relying on the plugin's own VimEnter autocmd,
      -- which fires too late when this plugin is itself lazy-loaded on
      -- BufReadPre/BufNewFile (VimEnter has already happened by the time lazy.nvim
      -- gets around to sourcing this plugin's files, so its one-shot install
      -- hook silently never runs)
      require("mason-tool-installer").run_on_start()
    end,
  },
}
