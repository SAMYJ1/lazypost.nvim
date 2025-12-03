local M = {}

M.options = {
	storage_path = vim.fn.stdpath("config") .. "/lazypost",
	float_height = 0.9,
	float_width = 0.9,
}

function M.setup(opts)
	M.options = vim.tbl_deep_extend("force", M.options, opts or {})
	vim.fn.mkdir(M.options.storage_path, "p")
end

return M
