return {
	"mason-org/mason-lspconfig.nvim",
	opts = {
		ensure_installed = { "js-debug-adapter" }, -- ensure js-debug-adapter is installed
	},
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		-- import mason
		local mason = require("mason")

		-- import mason-lspconfig
		local mason_lspconfig = require("mason-lspconfig")

		local mason_tool_installer = require("mason-tool-installer")

		-- enable mason and configure icons
		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})

		mason_lspconfig.setup({
			-- list of servers for mason to install
			ensure_installed = {
				"astro",
				"bashls",
				"biome",
				"clojure_lsp",
				-- "crystalline",
				"cssls",
				"dockerls",
				-- "elixirls",
				"emmet_language_server",
				"eslint",
				-- "fsautocomplete",
				"gopls",
				"graphql",
				"html",
				"jdtls",
				-- "kotlin_language_server",
				"kotlin_lsp",
				"lua_ls",
				-- "nimls",
				-- "ocamllsp",
				-- "omnisharp",
				-- "prismals",
				-- "pyright",
				"oxfmt",
				"oxlint",
				"rust_analyzer",
				--	"solargraph",
				"sqlls",
				"stylelint_lsp",
				-- "svelte",
				"terraformls",
				-- "tsserver",
				"vtsls",
				"yamlls",
				-- "zls",
			},
			-- auto-install configured servers (with lspconfig)
			automatic_installation = true, -- not the same as ensure_installed
			-- rustaceanvim starts rust-analyzer itself; enabling it here too would attach two clients
			automatic_enable = { exclude = { "rust_analyzer" } },
		})

		mason_tool_installer.setup({
			ensure_installed = {
				-- "ocamlformat",
				"delve",
				"prettier", -- prettier formatter
				"stylua", -- lua formatter
				-- "eslint_d", -- js linter
			},
		})
	end,
}
