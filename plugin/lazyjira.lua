vim.api.nvim_create_user_command("JiraTUI", function()
	local buf = vim.api.nvim_create_buf(false, true)
	local width = math.floor(vim.o.columns * 0.8)
	local height = math.floor(vim.o.lines * 0.8)
	local opts = {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((vim.o.columns - width) / 2),
		row = math.floor((vim.o.lines - height) / 2),
		style = "minimal",
		border = "rounded",
	}
	local win = vim.api.nvim_open_win(buf, true, opts)
	vim.fn.termopen("cd ~/dev/dannyoka/jira-tui && uv run main.py", { detach = false })
	vim.cmd("startinsert")
	vim.api.nvim_create_autocmd("TermClose", {
		buffer = buf,
		callback = function()
			vim.api.nvim_win_close(win, true)
		end,
	})
	vim.keymap.set("n", "<leader>lj", ":JiraTUI<CR>")
end, {})
