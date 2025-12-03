local ui = require("lazypost.ui")
local config = require("lazypost.config")

local M = {}

function M.run()
	local lines = vim.api.nvim_buf_get_lines(require("lazypost.state").buf_main, 0, -1, false)
	local json = table.concat(lines, "\n")
	local ok, body = pcall(vim.json.decode, json)
	if not ok then
		ui.render_result("Invalid JSON in request window")
		return
	end

	local method = body.method or "GET"
	local url = body.url or ""
	local headers = body.headers or {}
	local data = body.body or nil

	local curl = { "curl", "-i", "-X", method }

	for k, v in pairs(headers) do
		table.insert(curl, "-H")
		table.insert(curl, k .. ": " .. v)
	end

	if data then
		table.insert(curl, "-d")
		table.insert(curl, vim.json.encode(data))
	end

	table.insert(curl, url)

	local handle = io.popen(table.concat(curl, " "))
	local result = handle:read("*a")
	handle:close()

	ui.render_result(result)
end

function M.export_curl()
	local state = require("lazypost.state")
	local lines = vim.api.nvim_buf_get_lines(state.buf_main, 0, -1, false)
	local json = table.concat(lines, "\n")
	local req = vim.json.decode(json)

	local curl = { "curl -i -X " .. (req.method or "GET") }

	for k, v in pairs(req.headers or {}) do
		table.insert(curl, string.format("-H '%s: %s'", k, v))
	end

	if req.body then
		table.insert(curl, "-d '" .. vim.json.encode(req.body) .. "'")
	end

	table.insert(curl, "'" .. req.url .. "'")

	vim.fn.setreg("+", table.concat(curl, " "))
	ui.render_result("Copied curl to clipboard")
end

return M
