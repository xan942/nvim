return {
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local rainbow = {
        "IblRainbow1", "IblRainbow2", "IblRainbow3",
        "IblRainbow4", "IblRainbow5", "IblRainbow6",
      }

      local hooks = require("ibl.hooks")
      hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
        -- Dim guide rails — hue hints preserved but barely visible.
        -- Visual weight is low so mini.indentscope's active-scope line reads as the focus.
        vim.api.nvim_set_hl(0, "IblRainbow1", { fg = "#3d2525" }) -- dim red
        vim.api.nvim_set_hl(0, "IblRainbow2", { fg = "#3d3020" }) -- dim orange
        vim.api.nvim_set_hl(0, "IblRainbow3", { fg = "#3d3820" }) -- dim yellow
        vim.api.nvim_set_hl(0, "IblRainbow4", { fg = "#253820" }) -- dim green
        vim.api.nvim_set_hl(0, "IblRainbow5", { fg = "#25303d" }) -- dim blue
        vim.api.nvim_set_hl(0, "IblRainbow6", { fg = "#35253d" }) -- dim purple
      end)

      require("ibl").setup({
        indent = {
          char = "│",
          highlight = rainbow,
        },
        scope = { enabled = false },  -- mini.indentscope handles the active-scope line
      })
    end,
  },
}
