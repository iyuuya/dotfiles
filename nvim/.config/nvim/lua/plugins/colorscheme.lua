--------------------------------------------------------------------------------
--- colorscheme
--------------------------------------------------------------------------------
return {
	-- {
	-- 	"f-person/auto-dark-mode.nvim",
	-- 	opts = {
	-- 	},
	-- },
	{
		"brenoprata10/nvim-highlight-colors",
		lazy = true,
		event = { "BufReadPost", "BufNewFile" },
		opts = {},
	},
	{
		"catppuccin/nvim",
		priority = 1000,
		name = "catppuccin",
		config = function()
			require("catppuccin").setup({
				transparent_background = true,
				auto_integrations = false,
				integrations = {
					aerial = true,
					dadbod_ui = true,
					fidget = true,
					gitsigns = true,
					lsp_trouble = true,
					mason = true,
					mini = true,
					neotree = true,
					notify = true,
					nvimtree = true,
					octo = true,
					render_markdown = true,
					snacks = true,
					telescope = true,
					treesitter_context = true,
					which_key = true,
					window_picker = true,
				},
			})
			vim.cmd.colorscheme "catppuccin"
		end,
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = true,
		-- priority = 1000,
	},
	{
		"ellisonleao/gruvbox.nvim",
		lazy = true,
		-- priority = 1000,
		-- opts = {
		-- 	terminal_colors = true, -- add neovim terminal colors
		-- 	undercurl = true,
		-- 	underline = true,
		-- 	bold = true,
		-- 	italic = {
		-- 		strings = true,
		-- 		emphasis = true,
		-- 		comments = true,
		-- 		operators = false,
		-- 		folds = true,
		-- 	},
		-- 	strikethrough = true,
		-- 	invert_selection = true,
		-- 	invert_signs = true,
		-- 	invert_tabline = true,
		-- 	inverse = true, -- invert background for search, diffs, statuslines and errors
		-- 	contrast = "hard", -- can be "hard", "soft" or empty string
		-- 	palette_overrides = {},
		-- 	overrides = {},
		-- 	dim_inactive = false,
		-- 	transparent_mode = true,
		-- },
	},
	{
		"neanias/everforest-nvim",
		lazy = true,
		version = false,
		-- priority = 1000,
		-- config = function()
		-- 	local ef = require("everforest")
		-- 	if os.getenv("LIGHTMODE") == "1" then
		-- 		vim.o.background = "light"
		-- 	end
		-- 	ef.setup({
		-- 		background = "hard", -- hard, medium, soft
		-- 		transparent_background_level = 3, -- 0, 1, 2, 3
		-- 		italics = true,
		-- 		disable_italic_comments = false,
		-- 		ui_contrast = "low", -- high, low, none
		-- 		sign_column_background = "dark", -- none, dark, light
		-- 		lualine_bold = true,
		-- 	})
		-- 	ef.load()
		-- 	require("lualine").setup({
		-- 		options = {
		-- 			theme = "everforest",
		-- 		},
		-- 	})
		-- end,
	},
}
