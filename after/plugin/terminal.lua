require("toggleterm").setup{
    size = 10,
    direction = 'horizontal',
    dir = 'git_dir',
    on_create = function()
        pcall(function() vim.cmd':PinBuftype' end)
    end
}
