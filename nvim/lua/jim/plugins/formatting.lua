return {
	"stevearc/conform.nvim",
	lazy = true,
	event = { "BufReadPre", "BufNewFile" }, -- to disable, comment this out
	config = function()
		local conform = require("conform")

		local function oxfmt_biome_or_prettier(bufnr)
			-- oxfmt resolves its config by walking upward from the file, so do the same
			-- https://oxc.rs/docs/guide/usage/formatter/config.html
			local has_oxfmt = vim.fs.root(bufnr, {
				".oxfmtrc.json",
				".oxfmtrc.jsonc",
				"oxfmt.config.ts",
				"oxfmt.config.mts",
			})
			if has_oxfmt then
				return { "oxfmt" }
			end
			local has_biome_lsp = vim.lsp.get_clients({
				bufnr = bufnr,
				name = "biome",
			})[1]
			if has_biome_lsp then
				return { "biome", "biome-organize-imports" }
			end
			local has_prettier = vim.fs.find({
				-- https://prettier.io/docs/en/configuration.html
				".prettierrc",
				".prettierrc.json",
				".prettierrc.yml",
				".prettierrc.yaml",
				".prettierrc.json5",
				".prettierrc.js",
				".prettierrc.cjs",
				".prettierrc.toml",
				"prettier.config.js",
				"prettier.config.cjs",
			}, { upward = false })[1] -- currently the config HAS to exist in the same directory if we search upward for monorepos, we'll be in trouble
			if has_prettier then
				return { "prettier" }
			end
			return { "biome" }
		end

		conform.setup({
			formatters_by_ft = {
				javascript = oxfmt_biome_or_prettier,
				typescript = oxfmt_biome_or_prettier,
				javascriptreact = oxfmt_biome_or_prettier,
				typescriptreact = oxfmt_biome_or_prettier,
				json = { "biome" },
				jsonc = { "biome" },
				svelte = { "prettier" },
				css = { "biome" },
				html = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				graphql = { "prettier" },
				lua = { "stylua" },
				python = { "isort", "black" },
			},
			format_on_save = function(bufnr)
				local ignore_ft = { http = true }
				if ignore_ft[vim.bo[bufnr].filetype] then
					return
				end
				return { lsp_fallback = true, async = false, timeout_ms = 1000 }
			end,
		})

		vim.keymap.set({ "n", "v" }, "<leader>xf", function()
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range (in visual mode)" })

		vim.keymap.set({ "n", "v" }, "\\f", function()
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range (in visual mode)" })
	end,
}
