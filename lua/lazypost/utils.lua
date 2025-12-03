local M = {}

function M.notify(msg)
	vim.notify("[API Debug] " .. msg)
end

return M
