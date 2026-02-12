return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master", -- Stay on stable branch
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local configs = require("nvim-treesitter.configs")
    configs.setup({
      -- Adding 'query' here is the final piece of the puzzle
      ensure_installed = { "lua", "vim", "python", "vimdoc", "query" }, 
      highlight = { 
        enable = true,
      },
      indent = { enable = true },
    })
  end,
}
