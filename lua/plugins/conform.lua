return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },        -- lazy-load right before the first save
    cmd = "ConformInfo",              -- also loadable via :ConformInfo to inspect resolved formatters
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_fallback = true })
        end,
        mode = "",                     -- normal + visual mode
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        sh = { "shfmt" },
        python = { "black" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        java = { "google-java-format" }, -- primary; falls back to jdtls's own formatter (see ftplugin/java.lua) if the binary isn't on PATH
      },
      formatters = {
        ["google-java-format"] = {
          prepend_args = { "--aosp" }, -- 4-space indent instead of the 2-space Google default, to match the rest of this config
        },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,          -- if no formatter listed above for this filetype (or it's unavailable, e.g. google-java-format not installed), fall back to the LSP server's own formatting (bashls/jsonls/yamlls/pyright/jdtls)
      },
    },
  },
}
