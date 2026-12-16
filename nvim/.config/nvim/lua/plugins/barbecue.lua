return {
	"utilyre/barbecue.nvim",
	event = { "BufRead", "BufWinEnter", "BufNewFile" },
	dependencies = {
		"SmiteshP/nvim-navic",
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		exclude_filetypes = { "gitcommit" },
		show_modified = true,
		-- Neovim 0.13 removed BufModifiedSet; handle updates ourselves.
		create_autocmd = false,
		symbols = {
			modified = "●",
			ellipsis = "…",
			separator = "",
		},
	},
	config = function(_, opts)
		require("barbecue").setup(opts)

		local utils = require("barbecue.utils")
		local ui = require("barbecue.ui")
		local config = require("barbecue.config")

		local events = {
			utils.since_nvim(0, 9) and "WinResized" or "WinScrolled",
			"BufWinEnter",
			"CursorMoved",
			"InsertLeave",
		}

		local group = vim.api.nvim_create_augroup("barbecue.updater", { clear = true })
		vim.api.nvim_create_autocmd(events, {
			desc = "Updater",
			group = group,
			callback = function()
				ui.update()
			end,
		})

		if config.user.show_basename and config.user.show_modified then
			vim.api.nvim_create_autocmd("OptionSet", {
				desc = "Updater (modified)",
				group = group,
				pattern = "modified",
				callback = function()
					ui.update()
				end,
			})
		end
	end,
}
