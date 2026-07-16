return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },  -- file type icons (needs Nerd Font)
    event = "VeryLazy",
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto",              -- inherit colors from active colorscheme
          globalstatus = true,         -- single statusline across all splits
          component_separators = "|",
          section_separators = "",
        },
      })
    end,
  },
}
