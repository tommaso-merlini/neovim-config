-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
    -- Packer can manage itself
    use 'wbthomason/packer.nvim'

    use {
        'nvim-telescope/telescope.nvim', tag = '0.1.5',
        -- or                            , branch = '0.1.x',
        requires = { {'nvim-lua/plenary.nvim'} }
    }

    use { "catppuccin/nvim" }
    use { "craftzdog/solarized-osaka.nvim" }
    use { "ajmwagar/vim-deus"}
    use { "sts10/vim-pink-moon"}
    use { "rose-pine/neovim"}
    use {"jeffkreeftmeijer/vim-dim"}
    use { "morhetz/gruvbox" }
    use {"sainnhe/gruvbox-material"}
    use { "zootedb0t/citruszest.nvim" }
    use { "raphamorim/lucario" }
    use { "sonph/onehalf" }
    -- use { "navarasu/onedark.nvim" }
    use { "joshdick/onedark.vim" }
    use { "sainnhe/sonokai" }
    use { "wincent/base16-nvim" }
    use { "tiagovla/tokyodark.nvim" }
    use { "wojciechkepka/vim-github-dark" }
    use { "ayu-theme/ayu-vim" }
    use { "bluz71/vim-moonfly-colors" }
    use { "projekt0n/github-nvim-theme" }
    use { "mofiqul/vscode.nvim" }
    use { "slugbyte/lackluster.nvim" }
    use { "vim/colorschemes" }
    use { "shatur/neovim-ayu" }
    use { "sphamba/smear-cursor.nvim" }
    use { "declancm/cinnamon.nvim" }
    use {
      'dmtrKovalenko/fff.nvim',
      run = 'cargo build --release'
    }
    use {
      "mikavilpas/yazi.nvim",
      requires = { "nvim-lua/plenary.nvim" },
    }

    use('nvim-treesitter/nvim-treesitter', {run = ':TSUpdate'})
    use('darrikonn/vim-gofmt', { run = ':GoUpdateBinaries' })

    use {
        'VonHeikemen/lsp-zero.nvim',
        branch = 'v3.x',
        requires = {
            --- Uncomment the two plugins below if you want to manage the language servers from neovim
            {'williamboman/mason.nvim'},
            {'williamboman/mason-lspconfig.nvim'},

            -- LSP Support
            {'neovim/nvim-lspconfig'},
            -- Autocompletion
            {'hrsh7th/nvim-cmp'},
            {'hrsh7th/cmp-nvim-lsp'},
            {'L3MON4D3/LuaSnip'},
        }
    }

    use {
        'numToStr/Comment.nvim',
        config = function()
            require('Comment').setup()
        end
    }

    use {"akinsho/toggleterm.nvim", tag = '*', config = function()
        require("toggleterm").setup()
    end}

    -- use {
    --     'nvim-tree/nvim-tree.lua',
    --     requires = {
    --         'nvim-tree/nvim-web-devicons', -- optional
    --     },
    -- }

    use 'm4xshen/autoclose.nvim'

    use 'vrischmann/tree-sitter-templ'

    use {
        'nvim-lualine/lualine.nvim',
        requires = { 'kyazdani42/nvim-web-devicons', opt = true }
    }

    use {
        'folke/todo-comments.nvim',
        requires = { 'nvim-lua/plenary.nvim' }
    }

    use "lukas-reineke/indent-blankline.nvim"

    use "windwp/nvim-ts-autotag"

    --use "RRethy/vim-illuminate"

    use {'akinsho/bufferline.nvim', tag = "*"}

    use { "jose-elias-alvarez/null-ls.nvim" }
    use {
        'rebelot/terminal.nvim',
        config = function()
            require("terminal").setup()
        end
    }

    use('neovim/nvim-lspconfig')
    use('MunifTanjim/prettier.nvim')

    use({'nvim-tree/nvim-web-devicons'})

    use({
        "stevearc/oil.nvim",
        requires = {
            'nvim-tree/nvim-web-devicons', -- optional
        },
    })

    --
    -- -- use {
    -- --     'yetone/avante.nvim',
    -- --     run = "make BUILD_FROM_SOURCE=true",
    -- --     requires = {
    -- --         -- deps
    -- --         {'stevearc/dressing.nvim'},
    -- --         {'nvim-lua/plenary.nvim'},
    -- --         {'MunifTanjim/nui.nvim'},
    -- --
    -- --         -- optional deps
    -- --         {'nvim-tree/nvim-web-devicons'},
    -- --         {'HakonHarnes/img-clip.nvim'},
    -- --         {'zbirenbaum/copilot.lua'}
    -- --     }
    -- -- }
    --
    use {
        'nosduco/remote-sshfs.nvim',
        requires = {
            'nvim-telescope/telescope.nvim',
            'nvim-lua/plenary.nvim'
        }
    }



end)
