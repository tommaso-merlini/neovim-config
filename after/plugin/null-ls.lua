local null_ls = require("null-ls")
local autogroups = vim.api.nvim_create_augroup("LspFormatting", {})

null_ls.setup({
    sources = {
        null_ls.builtins.formatting.gofumpt,
        null_ls.builtins.formatting.goimports_reviser,
        null_ls.builtins.formatting.golines,
        null_ls.builtins.formatting.google_java_format
    },
    on_attach = function(client, bufnr)
        if client.supports_method("textDocument/formatting") then
            -- vim.cmd("autocmd BufWritePre <buffer> lua vim.lsp.buf.formatting_sync()")
            vim.api.nvim_clear_autocmds({
                group = autogroup,
                buffer = bufnr,
            })
            vim.api.nvim_create_autocmd("BufWritePre", {
                group = autogroup,
                buffer = bufnr,
                callback = function()
                    vim.lsp.buf.format({ bufnr = bufnr })
                end,
            })
        end
    end,
})



-- local null_ls = require("null-ls")
--
-- -- Define the augroup for formatting.
-- -- `clear = true` ensures that if this file is re-sourced (e.g., Neovim restart),
-- -- any old autocmds in this group are removed before new ones are added.
-- local formatting_augroup = vim.api.nvim_create_augroup("NullLsFormatOnSave", { clear = true })
--
-- null_ls.setup({
--     sources = {
--         -- Your existing Go formatters
--         null_ls.builtins.formatting.gofumpt,
--         null_ls.builtins.formatting.goimports_reviser,
--         null_ls.builtins.formatting.golines,
--
--         -- Add the Google Java Formatter
--         null_ls.builtins.formatting.google_java_format,
--     },
--     on_attach = function(client, bufnr)
--         -- Check if the LSP client (in this case, null-ls for this buffer)
--         -- supports formatting.
--         if client.supports_method("textDocument/formatting") then
--             -- Clear any pre-existing autocmds for this buffer in our group
--             -- to prevent duplicates if on_attach is called multiple times.
--             vim.api.nvim_clear_autocmds({
--                 group = formatting_augroup,
--                 buffer = bufnr,
--             })
--             -- Create an autocmd that will run formatting before the buffer is written.
--             vim.api.nvim_create_autocmd("BufWritePre", {
--                 group = formatting_augroup, -- Use the defined augroup
--                 buffer = bufnr,          -- Apply only to the current buffer
--                 callback = function()
--                     -- vim.lsp.buf.format() is the modern way to format.
--                     -- It's asynchronous by default. A timeout is good practice.
--                     vim.lsp.buf.format({ bufnr = bufnr, timeout_ms = 5000 })
--
--                     -- For very old null-ls or Neovim versions, you might have seen:
--                     -- vim.lsp.buf.formatting_sync(nil, 5000) -- 5000ms timeout
--                     -- But vim.lsp.buf.format is preferred.
--                 end,
--             })
--         end
--     end,
-- })
--
-- -- Optional: A small note on null-ls vs none-ls
-- -- If you are setting this up fresh or updating, consider migrating to "none-ls.nvim"
-- -- as "null-ls.nvim" is archived and "none-ls.nvim" is its active successor.
-- -- The configuration is very similar. You would just change:
-- -- local null_ls = require("null-ls") to local none_ls = require("none-ls")
-- -- and ensure you have "nvimtools/none-ls.nvim" installed instead of "jay-babu/null-ls.nvim".
