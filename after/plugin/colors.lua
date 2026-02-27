function ColorMyPencils(color)
    -- color = color or "onedark" --sonokai
    -- color = color or "vscode" --sonokai
    -- color = color or "moonfly" --sonokai
    -- color = color or "citruszest" --sonokai
    -- color = color or "sonokai" --sonokai
    color = color or "gruvbox" --sonokai
    -- color = color or "elflord" --sonokai
    -- color = color or "rose-pine" --sonokai
    -- color = color or "lackluster-mint" --sonokai
    -- color = color or "koehler"
    -- color = color or "habamax"
    -- color = color or "ayu" --sonokai
    -- color = color or "habamax"
    -- color = color or "retrobox"

    -- vim.g.gruvbox_contrast_dark = 'soft'
    vim.cmd.colorscheme(color)

    -- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    -- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "Visual", { reverse = true })
end

ColorMyPencils()

-- function ColorMyPencils(color)
--     vim.opt.termguicolors = false   -- stay in 16-colour land
--     vim.cmd 'highlight clear'       -- delete ALL gui/cterm colour overrides
--     vim.o.background = 'dark'
-- end
--
-- ColorMyPencils()
