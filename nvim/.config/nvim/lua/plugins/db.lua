return {
	{
		"tpope/vim-dadbod",
		cmd = "DB",
		lazy = true,
	},
	{
		"pbogut/vim-dadbod-ssh",
		lazy = true,
	},
	{
		"kristijanhusak/vim-dadbod-ui",
		cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
		dependencies = {
			{ "tpope/vim-dadbod", lazy = true },
			{ "pbogut/vim-dadbod-ssh", lazy = true },
		},
		init = function()
			vim.g.db_ui_save_location = vim.fn.expand("~/work/kufu-ai/iyuuya-private/exam/saved")
		end,
	},
}
