return {
	"adotew/diffr.nvim",
	keys = {
		{
			"<leader>gv",
			function()
				require("diffr").toggle({ mode = "uncommitted" })
			end,
			desc = "[G]it Diff [V]iew (uncommitted)",
		},
		{
			"<leader>gV",
			function()
				require("diffr").open({ mode = "branch", ref = "main" })
			end,
			desc = "[G]it Diff [V]iew since main",
		},
	},
	cmd = "Diffr",
	opts = { ... },
}
