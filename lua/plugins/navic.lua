return {
	"SmiteshP/nvim-navic",
	lazy = false,
	opts = {
		separator = " › ",
		highlight = true,
		depth_limit = 5,
	},
	init = function()
		vim.g.navic_silence = true
	end,
}
