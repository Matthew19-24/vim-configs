vim.g.mapleader = " "
vim.keymap.set("n", "<leader>t", function()
  local api = require("nvim-tree.api")
  if vim.bo.filetype == "NvimTree" then
    vim.cmd("wincmd p")
    return
  end
  if not api.tree.is_visible() then
    api.tree.open()
  else
    api.tree.focus()
  end
end, { desc = "Switch between file and NvimTree" })

vim.keymap.set("n", "<leader>ct", "<cmd>NvimTreeToggle<CR>",
  { desc = "Toggle tree open/close" })

vim.api.nvim_create_autocmd("QuitPre", {
  callback = function()
    local api = require("nvim-tree.api")

    -- If quitting would exit Neovim, open tree instead
    if vim.fn.winnr("$") == 1 then
      api.tree.open()
    end
  end,
})

