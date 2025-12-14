local function ssh_status()
    local connections = require("remote-sshfs.connections")
    
    -- Always return something to see if the function is being called
    if connections.is_connected then
        if connections.current_connection then
            return "🔗 Connected to: " .. vim.inspect(connections.current_connection)
        else
            return "🔗 Connected but no current_connection"
        end
    else
        return "Not connected"
    end
end

require('lualine').setup {
    options = {
        icons_enabled = true,
        theme = 'auto', -- prev: auto
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        disabled_filetypes = {
            statusline = {},
            winbar = {},
        },
        symbols = {
           modified = ' ●',      -- Text to show when the buffer is modified
           alternate_file = '', -- Text to show to identify the alternate file
           directory =  '',     -- Text to show when the buffer is a directory
        },
        max_length = vim.o.columns,
        ignore_focus = {},
        always_divide_middle = true,
        globalstatus = false,
        refresh = {
            statusline = 1000,
            tabline = 10,
            winbar = 1000,
        },
        -- height = 300,
    },
    -- sections = {
    --     lualine_a = {'mode'},
    --     lualine_b = {'branch', 'diff', 'diagnostics'},
    --     lualine_c = {},
    --     -- lualine_x = {'datetime'},
    --     lualine_x = {}, --prev: ssh_status
    --     -- lualine_y = {'progress'},
    --     lualine_y = {},
    --     lualine_z = {}
    -- }, 
    sections = {}, 
    inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {'filename'},
        lualine_x = {'location'},
        lualine_y = {},
        lualine_z = {}
    },
    tabline = {
        lualine_a = {'buffers'}, --prev: {'filename'}
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {}
    },
    winbar = {},
    inactive_winbar = {},
    extensions = {}
}

-- WARNING: this removes the bar at the bottom
vim.o.laststatus = 0
