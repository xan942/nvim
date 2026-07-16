return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufWritePost", "BufReadPost", "InsertLeave" },  -- re-lint on save, on open, and after leaving insert mode
    keys = {
      {
        "<leader>cL",
        function()
          require("lint").try_lint()
        end,
        desc = "Lint buffer",
      },
    },
    config = function()
      require("lint").linters_by_ft = {
        python = { "ruff" },              -- lint only — Black (Phase 2) stays the formatter
        sh = { "shellcheck" },
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        yaml = { "yamllint" },
      }

      local lint_group = vim.api.nvim_create_augroup("nvim_lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        group = lint_group,
        callback = function()
          require("lint").try_lint()
        end,
      })
    end,
  },
}
