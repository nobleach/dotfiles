return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local group = vim.api.nvim_create_augroup("jim_freemarker_treesitter", { clear = true })

		vim.filetype.add({
			extension = {
				ftl = "freemarker",
				ftlh = "freemarker",
			},
		})

		-- main reloads the built-in parser table, then fires User TSUpdate.
		-- Custom parsers added any earlier are wiped, so register here.
		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = "TSUpdate",
			callback = function()
				require("nvim-treesitter.parsers").freemarker = {
					install_info = {
						url = "https://github.com/trislu/tree-sitter-freemarker",
						-- 0.1.0. Default branch is master, and this parser is ABI 15.
						revision = "388c9bb250c200df1db2087fa122e213585d9f0b",
						queries = "queries",
					},
				}
			end,
		})

		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = "freemarker",
			callback = function(args)
				if pcall(vim.treesitter.language.add, "freemarker") then
					vim.treesitter.start(args.buf, "freemarker")
				end
			end,
		})

		local installed = require("nvim-treesitter").get_installed("parsers")
		if not vim.tbl_contains(installed, "freemarker") then
			require("nvim-treesitter").install({ "freemarker" })
		end
	end,
}
