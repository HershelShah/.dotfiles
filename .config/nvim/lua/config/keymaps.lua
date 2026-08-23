-- Keymaps
-- Leader is <Space> (set in config/lazy.lua)
-- Plugin-specific keymaps live in their plugin files:
--   lsp.lua:        gd, gD, grr/gri/grt (defaults + fzf list UI), <leader>D, <leader>rs
--   fzf-lua.lua:    <leader>ff, <leader>fg, <leader>fb, <leader>fh, <leader>fk (keymaps),
--                   <leader>ft (todos), <leader>gb, <leader>gc
--   treesitter:     [f/]f [m/]m [c/]c [i/]i [l/]l motions,
--                   a=/i= a/ia am/im ac/ic af/if al/il text objects,
--                   <leader>na/nm swap next, <leader>pa/pm swap prev
--   flash:          s jump, <C-space> treesitter select, r remote (operator)
--   multicursor:    <C-Up>/<C-Down> add cursor, <leader>c* (next/skip/all)
--   aerial:         <leader>o outline toggle
--   grug-far:       <leader>sr replace, <leader>sw replace word
--   harpoon:        <leader>ja add, <leader>jj menu, <leader>1-4 jump
--   quicker:        <leader>tq toggle editable quickfix
--   oil:            <leader>e / <leader>E / - file explorer
--   nvim-surround:  ys{motion}{char} add, ds delete, cs change, visual S
--   todo-comments:  <leader>ft find TODOs
--   stock:          <M-j>/<M-k> move line/selection (this file)

local map = vim.keymap.set

-- General
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })

-- Delete buffer without closing the window (replaces mini.bufremove)
map("n", "<leader>x", function()
	local cur = vim.api.nvim_get_current_buf()
	vim.cmd("bprevious")
	pcall(vim.cmd, "confirm bdelete " .. cur)
end, { desc = "Delete buffer" })

-- File explorer (<leader>e / <leader>E) is provided by oil.nvim

-- Trim trailing whitespace (replaces mini.trailspace)
map("n", "<leader>tw", function()
	local view = vim.fn.winsaveview()
	vim.cmd([[keeppatterns %s/\s\+$//e]])
	vim.fn.winrestview(view)
end, { desc = "Trim trailing whitespace" })

-- Move lines/selections up and down (replaces mini.move)
map("n", "<M-j>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<M-k>", "<cmd>m .-2<CR>==", { desc = "Move line up" })
map("x", "<M-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("x", "<M-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Better indenting (stay in visual mode)
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Window navigation. Inside herdr (vim-herdr-navigation plugin), hitting a
-- split edge hands focus to the neighbouring herdr pane; herdr forwards the
-- same keys into nvim when it has focus. Plain <C-w> nav outside herdr.
local wincmd_for = { left = "h", down = "j", up = "k", right = "l" }
local function win_nav(dir)
	return function()
		local prev = vim.api.nvim_get_current_win()
		vim.cmd("wincmd " .. wincmd_for[dir])
		if vim.api.nvim_get_current_win() ~= prev then
			return
		end
		local pane = vim.env.HERDR_PANE_ID
		if pane and pane ~= "" then
			local herdr = vim.env.HERDR_BIN_PATH
			if herdr == nil or herdr == "" then
				herdr = "herdr"
			end
			vim.fn.system({ herdr, "pane", "focus", "--direction", dir, "--pane", pane })
		end
	end
end
map("n", "<C-h>", win_nav("left"), { desc = "Go to left window" })
map("n", "<C-j>", win_nav("down"), { desc = "Go to lower window" })
map("n", "<C-k>", win_nav("up"), { desc = "Go to upper window" })
map("n", "<C-l>", win_nav("right"), { desc = "Go to right window" })

-- Same nav from terminal-mode, so <C-hjkl> escapes a terminal pane too
map("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Go to left window" })
map("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Go to lower window" })
map("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Go to upper window" })
map("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Go to right window" })

-- Save with Ctrl-S (previously mini.basics)
map({ "n", "i", "x" }, "<C-s>", "<cmd>w<CR>", { desc = "Save" })

-- Lazygit in a centered floating terminal (closes on quit). gitsigns refreshes
-- afterwards via the autoread/checktime autocmd.
map("n", "<leader>gg", function()
	local buf = vim.api.nvim_create_buf(false, true)
	local width = math.floor(vim.o.columns * 0.9)
	local height = math.floor(vim.o.lines * 0.9)
	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = math.floor((vim.o.lines - height) / 2),
		col = math.floor((vim.o.columns - width) / 2),
		style = "minimal",
		border = "rounded",
		title = " lazygit ",
		title_pos = "center",
	})
	vim.fn.jobstart({ "lazygit" }, {
		term = true,
		on_exit = function()
			vim.schedule(function()
				if vim.api.nvim_win_is_valid(win) then
					vim.api.nvim_win_close(win, true)
				end
				if vim.api.nvim_buf_is_valid(buf) then
					vim.api.nvim_buf_delete(buf, { force = true })
				end
			end)
		end,
	})
	vim.cmd.startinsert()
end, { desc = "Lazygit" })
