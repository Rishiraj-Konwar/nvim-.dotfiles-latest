return {
	"wnkz/monoglow.nvim",
	lazy = false,
	priority = 1000,
	opts = {},
	config = function()
		require("monoglow").setup({
			-- Change the "glow" color
			on_colors = function(colors)
				colors.glow = "#83A598"
			end,
		})
		vim.api.nvim_create_autocmd("ColorScheme", {
			pattern = "monoglow",
			callback = function()
				vim.api.nvim_set_hl(0, "String", { fg = "#83a598" })
				vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "WinBar", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "WinBarNC", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "Delimiter", { fg = "#83A598" })
				vim.api.nvim_set_hl(0, "Visual", { bg = "#e67e81", fg = "#2E353B", bold = true })
				vim.api.nvim_set_hl(0, "Type", { fg = "#e67e81" })
				vim.api.nvim_set_hl(0, "@type.builtin", { fg = "#e67e81" })
			end,
		})
		vim.cmd([[colorscheme monoglow]])
	end,
}
