local config = require("lazypost.config")
local state = require("lazypost.state")
local utils = require("lazypost.utils")

local M = {}

local function create_float()
	local width = math.floor(vim.o.columns * config.options.float_width)
	local height = math.floor(vim.o.lines * config.options.float_height)
	local col = math.floor((vim.o.columns - width) / 2)
	local row = math.floor((vim.o.lines - height) / 2)

	-- 上半窗
	state.buf_main = vim.api.nvim_create_buf(false, false)
	state.win_main = vim.api.nvim_open_win(state.buf_main, true, {
		relative = "editor",
		width = width,
		height = math.floor(height * 0.55),
		row = row,
		col = col,
		border = "rounded",
	})

	-- 下半窗
	state.buf_result = vim.api.nvim_create_buf(false, false)
	state.win_result = vim.api.nvim_open_win(state.buf_result, false, {
		relative = "editor",
		width = width,
		height = math.floor(height * 0.45),
		row = row + math.floor(height * 0.55),
		col = col,
		border = "rounded",
	})

	vim.api.nvim_buf_set_option(state.buf_main, "filetype", "json")
	vim.api.nvim_buf_set_option(state.buf_result, "filetype", "json")
	vim.api.nvim_buf_set_option(state.buf_result, "modifiable", false)
end

function M.toggle()
	if state.visible then
		vim.api.nvim_win_close(state.win_main, true)
		vim.api.nvim_win_close(state.win_result, true)
		state.visible = false
		return
	end

	create_float()
	state.visible = true
end

function M.render_result(text)
	vim.api.nvim_buf_set_option(state.buf_result, "modifiable", true)
	vim.api.nvim_buf_set_lines(state.buf_result, 0, -1, false, vim.split(text, "\n"))
	vim.api.nvim_buf_set_option(state.buf_result, "modifiable", false)
end

return M
