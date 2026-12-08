return {
	--------------------------------------------------------------------------------
	--- core
	--------------------------------------------------------------------------------
	{ "nvim-lua/plenary.nvim", lazy = true },
	{ "folke/snacks.nvim", event = "VeryLazy", opts = {} },
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		opts = {
			lsp = {
				-- override markdown rendering so that **cmp** and other plugins use **Treesitter**
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
				},
			},
			-- you can enable a preset for easier configuration
			presets = {
				bottom_search = true, -- use a classic bottom cmdline for search
				command_palette = true, -- position the cmdline and popupmenu together
				long_message_to_split = true, -- long messages will be sent to a split
				inc_rename = false, -- enables an input dialog for inc-rename.nvim
				lsp_doc_border = true, -- add a border to hover docs and signature help
			},
		},
	},
	--------------------------------------------------------------------------------
	--- which-key
	--------------------------------------------------------------------------------
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
	},
	--------------------------------------------------------------------------------
	--- Language specific
	--------------------------------------------------------------------------------
	{
		"tpope/vim-rails",
		event = "VeryLazy",
	},
	{
		"folke/lazydev.nvim",
		ft = "lua",
		dependencies = {
			{
				"DrKJeff16/wezterm-types",
				lazy = true,
				version = false, -- Get the latest version
			},
		},
		opts = {
			library = {
				-- Other library configs...
				{ path = "wezterm-types", mods = { "wezterm" } },
			},
		},
	},
	{
		"Mythos-404/xmake.nvim",
		cmd = "Xmake",
		event = { "BufReadPre xmake.lua", "BufNewFile xmake.lua" },
		opts = {},
	},
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = function()
			vim.fn["mkdp#util#install"]()
		end,
	},
	{
		"epwalsh/obsidian.nvim",
		ft = "markdown",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			workspaces = {
				{
					name = "vault",
					path = "~/.local/src/forgejo.iyws.local/iyuuya/vault",
				},
			},
			ui = { enable = false },
		},
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown", "codecompanion" },
		cmd = "RenderMarkdown",
		dependencies = { "nvim-tree/nvim-web-devicons", "nvim-mini/mini.nvim", "epwalsh/obsidian.nvim" },
		-- "nvim-treesitter/nvim-treesitter", 
		opts = {
			completions = { lsp = { enabled = true } },
		},
	},
	{
		"kchmck/vim-coffee-script",
		ft = { "coffee", "eco", "cake", "cjsx", "litcoffee" },
	},
	{
		"folke/zen-mode.nvim",
		opts = {},
		keys = {
			{ "<leader>z", "<cmd>ZenMode<cr>", desc = "Zen Mode" },
		},
	},
}
