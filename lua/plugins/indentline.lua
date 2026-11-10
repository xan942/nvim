return {
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      indent = { char = "│" }, -- guide color comes from the colorscheme's IblIndent group
      scope = { enabled = false }, -- mini.indentscope handles the active-scope line
    },
  },
}
