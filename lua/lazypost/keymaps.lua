local request = require("lazypost.request")

local M = {}

function M.setup()
	vim.keymap.set("n", "<leader>a", function()
		require("lazypost").toggle()
	end, { desc = "Toggle API Debugger" })

	vim.keymap.set("n", "<leader>ar", request.run, { desc = "Run API Request" })
	vim.keymap.set("n", "<leader>ac", request.export_curl, { desc = "Copy as curl" })
end

return M
