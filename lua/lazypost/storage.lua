local config = require("lazypost.config")
local M = {}

function M.save(name, content)
	local path = config.options.storage_path .. "/" .. name .. ".json"
	local fp = io.open(path, "w")
	fp:write(content)
	fp:close()
end

function M.load(name)
	local path = config.options.storage_path .. "/" .. name .. ".json"
	local fp = io.open(path, "r")
	if not fp then
		return nil
	end
	local data = fp:read("*a")
	fp:close()
	return data
end

return M
