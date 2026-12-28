return {
	{

		"mrcjkb/rustaceanvim",
		version = "^9",
		lazy = false,
		ft = { "rust" },
	},
	{
		"saecki/crates.nvim",
		ft = { "toml", "rust" },
		tag = "stable",
		config = function()
			require("crates").setup()
		end,
	},
}
