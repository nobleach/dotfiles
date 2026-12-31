local layouts = { "default", "ivy", "vertical", "dropdown", "telescope" }
local layout_idx = 1

local function preferred_layout()
	return layouts[layout_idx]
end

local function cycle_layouts(picker)
	layout_idx = (layout_idx % #layouts) + 1
	picker:set_layout(layouts[layout_idx])
end

return {
	"folke/snacks.nvim",
	priority = 1000,
	---@type snacks.Config
	opts = {
		indent = {
			priority = 1,
			enabled = false, -- enable indent guides
			char = "│",
			only_scope = false, -- only show indent guides of the scope
			only_current = false, -- only show indent guides in the current window
			hl = "SnacksIndent",
		},
		explorer = {
			enabled = false,
		},
		input = {},
		---@type snacks.picker.Config
		picker = {
			enabled = true,
			ui_select = true,
			actions = {
				cycle_layouts = cycle_layouts,
			},
			layout = {
				preset = function()
					return preferred_layout()
				end,
			},
			sources = {
				explorer = {
					win = {
						list = {
							keys = {
								["<C-t>"] = { "tab", mode = { "n", "i" } },
							},
						},
					},
				},
			},
			win = {
				input = {
					keys = {
						["<C-t>"] = { "tab", mode = { "n", "i" } },
						["<C-q>"] = { "qflist", mode = { "n", "i" } },
						["<C-e>"] = { "cycle_layouts", mode = { "i", "n" } },
					},
				},
			},
		},
	},
	keys = {
		{
			"<leader>f",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>8",
			function()
				Snacks.picker.grep_word()
			end,
			desc = "Grep",
		},
		{
			"<C-p>",
			function()
				Snacks.picker.git_files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>gb",
			function()
				Snacks.picker.git_branches()
			end,
			desc = "LSP Symbols",
		},
		{
			",S",
			function()
				Snacks.picker.lsp_symbols()
			end,
			desc = "LSP Symbols",
		},
		{
			",D",
			function()
				Snacks.picker.diagnostics_buffer()
			end,
			desc = "Buffer Diagnostics",
		},
		{
			",j",
			function()
				Snacks.picker.jumps()
			end,
			desc = "Jumps",
		},
		{
			"<leader>2",
			function()
				Snacks.picker.keymaps()
			end,
			desc = "Keymaps",
		},
		{
			"<leader>sl",
			function()
				Snacks.picker.loclist()
			end,
			desc = "Location List",
		},
		{
			"<leader>sm",
			function()
				Snacks.picker.marks()
			end,
			desc = "Marks",
		},
		{
			"<leader>bp",
			function()
				Snacks.git.blame_line(opts)
			end,
			desc = "Marks",
		},
		{
			",c",
			function()
				Snacks.picker.colorschemes()
			end,
			desc = "Colorschemes",
		},
		{
			"<leader>3",
			function()
				Snacks.picker.highlights()
			end,
			desc = "Colorschemes",
		},
	},
	init = function()
		require("snacks")
	end,
}
