return {
  "nvim-tree/nvim-tree.lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons", -- pretty icons
  },

  config = function()
    -- Main setup
    require("nvim-tree").setup({
      view = {
        width = 30,
      },

      renderer = {
        icons = {
          show = {
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
        },
      },

      git = {
        enable = true,
        ignore = false,
      },
    })

    -- ✅ Auto-open tree when Neovim starts
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        require("nvim-tree.api").tree.open()
      end,
    })
  end,
}

