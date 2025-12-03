local M = {}

function M.setup(opts)
	require("lazypost.config").setup(opts)
	require("lazypost.keymaps").setup()
end

function M.toggle()
	require("lazypost.ui").toggle()
end

return M
