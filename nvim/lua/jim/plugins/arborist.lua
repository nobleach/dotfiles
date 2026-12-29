return {
	"arborist-ts/arborist.nvim",
	config = function()
		require("arborist").setup({
			update_cadence = "daily",
			overrides = {
				blood = { url = "https://github.com/anomalyco/tree-sitter-blood" },
			},
			disable = {
				-- That repo's indents.scm is for Zed. Arborist copies it anyway, and would
				-- use it in place of the indentexpr that the blood plugin sets.
				indent = { "blood" },
			},
		})
	end,
}
