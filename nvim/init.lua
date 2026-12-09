-- miscellaneous useful things
vim.o.number = true 
vim.o.ignorecase = true
vim.o.scrolloff = 8
vim.o.signcolumn = "yes"
vim.o.cursorline = true
vim.o.relativenumber = true
vim.opt.fillchars = { eob = " " }
vim.o.clipboard = "unnamedplus"

-- indents
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4

vim.g.mapleader = " "

-- background theme  
vim.o.background = "dark"
vim.g.everforest_enable_italic = true
vim.g.everforest_background = "hard"
vim.cmd.colorscheme("everforest")

-- remap "jk" to "esc"
require("better_escape").setup {
    timeout = 150,
    default_mappings = false,
    mappings = {
        i = {
            j = {
                k = "<Esc>"
            },
            J = {
                K = "<Esc>"
            }
        }
    }
}

require('lualine').setup {
    options = {
        theme = "everforest"
    },
    sections = {
        lualine_a = {'mode'},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        lualine_x = {'filetype'},
        lualine_y = {'progress'},
        lualine_z = {},
    }
}

