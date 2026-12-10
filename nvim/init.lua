vim.g.mapleader = " "

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.scrolloff = 8
vim.o.signcolumn = "yes"
vim.o.cursorline = true
vim.o.number = true
vim.o.relativenumber = true
vim.opt.fillchars = { eob = " " }
vim.o.clipboard = "unnamedplus"
vim.o.showmode = false
vim.o.undofile = true

-- indents
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4

-- python: one level inside brackets, closing bracket under the opening line
vim.g.python_indent = {
    open_paren = "shiftwidth()",
    continue = "shiftwidth()",
    closed_paren_align_last_line = false,
}

-- to switch buffers 
vim.keymap.set("n", "<S-h>", "<Cmd>BufferLineCyclePrev<CR>")
vim.keymap.set("n", "<S-l>", "<Cmd>BufferLineCycleNext<CR>")

-- background theme  
vim.o.background = "dark"
vim.g.everforest_enable_italic = true
vim.g.everforest_background = "hard"
vim.cmd.colorscheme("everforest")

-- treesitter parsing support
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "python", "typescript", "typescriptreact", "cpp", "c", "lua", 
    "markdown" }, 
    callback = function() vim.treesitter.start() end,
})
     
-- plugins that need to be enabled manually 
 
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

require("vim._core.ui2").enable({})
require("bufferline").setup()
require("nvim-autopairs").setup()
