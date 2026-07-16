return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",                    -- update parsers after install/upgrade
    event = { "BufReadPre", "BufNewFile" }, -- only load when a file is opened
    config = function()
      -- New nvim-treesitter (post-rewrite): setup() only accepts install_dir.
      -- Nvim 0.11+ auto-enables highlighting when a parser is available.
      -- Indentation: set indentexpr to the treesitter implementation per buffer.
      require("nvim-treesitter").setup()

      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          local ok = pcall(vim.treesitter.start)  -- activate treesitter for this buffer
          if ok then
            -- use nvim-treesitter's indent module instead of the built-in indenter
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
