-- local builtin = require('telescope.builtin')
-- vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
-- vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
-- vim.keymap.set('n', '<leader>fb', builtin.buffers, {})
-- vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})
-- vim.keymap.set('n', '<leader>dc', builtin.lsp_document_symbols, {})
-- -- vim.keymap.set('n', '<leader>ts', builtin.treesitter, {})

local builtin = require('telescope.builtin')
local actions = require('telescope.actions')

-- Setup telescope with custom mappings
require('telescope').setup({
  defaults = {
    mappings = {
      i = {
        -- Insert mode: Ctrl+d to delete buffer
        ["<C-d>"] = actions.delete_buffer,
      },
      n = {
        -- Normal mode: dd or Ctrl+d to delete buffer
        ["dd"] = actions.delete_buffer,
        ["<C-d>"] = actions.delete_buffer,
      },
    },
  },
})

-- Your existing keymaps
vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})

vim.keymap.set('n', '<leader>bb', builtin.buffers, {})
vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})
vim.keymap.set('n', '<leader>dc', builtin.lsp_document_symbols, {})
vim.keymap.set('n', '<leader>fr', builtin.lsp_references, {})

-- vim.keymap.set('n', '<leader>ts', builtin.treesitter, {})
