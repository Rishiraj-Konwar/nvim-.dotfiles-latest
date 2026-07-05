return {
	"kcmnd/miasma.nvim-transparent",
	lazy = false,
	priority = 1000,
	config = function()
		vim.g.miasma_transparent = 1
		vim.cmd("colorscheme miasma")

		vim.api.nvim_set_hl(0, "String", { fg = "#A1BC98" })
		vim.api.nvim_set_hl(0, "Delimiter", { fg = "#F3E4C9" })
		vim.api.nvim_set_hl(0, "Number", { fg = "#BF7D47" })
		vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { fg = "#8DC07C" })
		vim.api.nvim_set_hl(0, "SnacksDashboardIcon", { fg = "#8DC07C" })
	end,
}
