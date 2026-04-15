local function enable_transparency()
	local groups = {
		"Normal",
		"NormalNC",
		"SignColumn",
		"VertSplit",
		"StatusLine",
		"LineNr",
		"EndOfBuffer",
	}
	for _, group in ipairs(groups) do
		vim.api.nvim_set_hl(0, group, { bg = "none" })
	end
end
return {
	{
		"folke/tokyonight.nvim",
		name = "tokyonight",
		priority = 1000,
		config = function()
			require("tokyonight").setup({
				style = "night",
				transparent = false,
			})
			vim.cmd.colorscheme("tokyonight")
			enable_transparency()
		end,
	},
}
