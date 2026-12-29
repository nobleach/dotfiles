return {
	"anomalyco/blood",
	lazy = false,
	config = function(plugin)
		-- Prepend, so these queries win over the ones arborist copies from the parser repo.
		vim.opt.rtp:prepend(plugin.dir .. "/editors/nvim")
		vim.cmd("runtime! ftdetect/blood.lua")
	end,
}
