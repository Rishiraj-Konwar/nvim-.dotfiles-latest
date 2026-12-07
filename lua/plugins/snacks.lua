return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = function()
		return {
			dashboard = {
				enabled = true,
				sections = {
					{ section = "header", padding = 1 },
          { text = "hazz4rdガキ", align = "center", padding = 1 },
					{
						text = {
							{ "  ", hl = "SnacksDashboardIcon" },
							{ "f    ", hl = "SnacksDashboardDesc" },
							{ "  ", hl = "SnacksDashboardIcon" },
							{ "e    ", hl = "SnacksDashboardDesc" },
							{ "󰒲  ", hl = "SnacksDashboardIcon" },
							{ "l    ", hl = "SnacksDashboardDesc" },
							{ "  ", hl = "SnacksDashboardIcon" },
							{ "q    ", hl = "SnacksDashboardDesc" },
						},
						align = "center",
					},
					{ key = "f", action = ":Telescope find_files", hidden = true },
					{ key = "e", action = ":Yazi", hidden = true },
					{ key = "l", action = ":Lazy", hidden = true },
					{ key = "q", action = ":qa", hidden = true },
				},
			},
			indent = {
				enabled = true,
				animate = {
					enabled = true,
					style = "out",
					duration = 28,
				},
				scope = {
					enabled = true,
					char = "│",
				},
			},
		}
	end,
	config = function(_, opts)
		require("snacks").setup(opts)
	end,
}
