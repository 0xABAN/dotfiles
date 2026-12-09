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

-- background theme  
vim.o.background = "dark"
vim.g.everforest_enable_italic = true
vim.g.everforest_background = "hard"
vim.cmd.colorscheme("everforest")


