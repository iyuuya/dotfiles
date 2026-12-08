--------------------------------------------------------------------------------
--- treesitter
--------------------------------------------------------------------------------
return {
	-- {
	-- 	"nvim-treesitter/nvim-treesitter",
	-- 	branch = "master",
	-- 	lazy = false,
	-- 	build = ":TSUpdate",
	-- 	config = function()
	-- 		require("nvim-treesitter.configs").setup({
	-- 			highlight = { enable = true },
	-- 			indent = { enable = true },
	-- 		})
	-- 	end,
	-- },
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
}
