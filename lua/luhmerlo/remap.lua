vim.g.mapleader = " "
vim.keymap.set("n", "<leader>bf", vim.cmd.Ex)

-- vim.cmd[[highlight Function guifg=NONE guibg=NONE gui=NONE ctermfg=NONE ctermbg=NONE cterm=NONE]]

vim.keymap.set("n", "<leader>y", "\"+y")
vim.keymap.set("v", "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+Y")

vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<S-c>", "<nop>")
vim.keymap.set("x", "<S-c>", "<nop>")

vim.keymap.set("x", "c", "<nop>")

vim.keymap.set("n", "<leader>r", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

--eneble terminal only in normal mode
function toggle_and_enter_terminal()
    vim.cmd('ToggleTerm')
    vim.cmd('startinsert')
end
vim.api.nvim_set_keymap('n', '<C-t>', '<cmd>lua toggle_and_enter_terminal()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', '<C-t>', '<cmd>lua toggle_and_enter_terminal()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('t', '<C-t>', '<C-\\><C-n>:ToggleTerm<CR>', {noremap = true, silent = true})


vim.api.nvim_set_keymap('n', '<C-s>', ':w<CR>', { noremap = true, silent = true })

-- vim.api.nvim_set_keymap('n', '<C-z>', 'u', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('i', '<C-z>', 'u', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('v', '<C-z>', 'u', { noremap = true, silent = true })
vim.keymap.set({'n','i','v','c','t'}, '<C-z>', '<Nop>', { noremap = true })

--jump code blocks in visual and normal mode
vim.api.nvim_set_keymap('x', 'K', '{', { noremap = true, silent = true })
vim.api.nvim_set_keymap('x', 'J', '}', { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', '<C-b>', ':Neotree toggle<CR>', {noremap = true, silent = true})

vim.keymap.set("n", "K", "{zz")
vim.keymap.set("n", "J", "}zz")

--move selected line / block of text in visual mode
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv")

local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

-- Move to previous/next
map('n', '<C-h>', '<Cmd>bp<CR>', opts)
map('n', '<C-l>', '<Cmd>bn<CR>', opts)
map('n', '<C-j>', '<Cmd>bp<CR><Cmd>bd #<CR>', opts)

vim.keymap.set('n', '<leader>o', function() require('oil').toggle_float('.') end, opts)

--go debug
-- local M = {}
-- M.dap = {
--     plugin = true,
--     n = {
--         ["<leader>dus"] = {
--             function()
--                 local widgets = require("dap.ui.widgets")
--                 local sidebar = widgets.sidebar(widgets.scopes)
--                 sidebar.open()
--             end,
--             "Open DAP sidebar"
--         },
--         ["<leader>b"] = {
--             "<cmd> DapToggleBreakpoint <CR>",
--             "Added breakpoint",
--         }
--     }
-- }
--
--
