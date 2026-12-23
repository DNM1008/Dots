-- Claude writes each session to <config>/projects/<cwd, non-alphanumerics as ->/<id>.jsonl
local function newest_session()
	local root = vim.env.CLAUDE_CONFIG_DIR or vim.fn.expand("~/.claude")
	local dir = root .. "/projects/" .. vim.fn.getcwd():gsub("[^%w]", "-")
	local newest, mtime = nil, -1
	for _, f in ipairs(vim.fn.glob(dir .. "/*.jsonl", false, true)) do
		local t = vim.fn.getftime(f)
		if t > mtime then
			newest, mtime = vim.fn.fnamemodify(f, ":t:r"), t
		end
	end
	return newest
end

local prev_session

-- The plugin keeps one terminal and ignores args while it's alive, so stop it
-- (through the plugin, so its state stays consistent) before starting with new args.
local function restart(args)
	local term = require("claudecode.terminal")
	if term.get_active_terminal_bufnr() then
		prev_session = newest_session()
		term.close()
	end
	term.open({}, args)
end

local function swap_session()
	if not prev_session then
		vim.notify("No previous Claude session", vim.log.levels.WARN)
		return
	end
	restart("--resume " .. prev_session)
end

return {
	"coder/claudecode.nvim",
	dependencies = { "folke/snacks.nvim" },
	config = function()
		require("claudecode").setup({
			-- nvim's :terminal clears COLORTERM, so Claude falls back to 256 colours
			env = { COLORTERM = "truecolor" },
		})

		vim.api.nvim_create_autocmd("TermOpen", {
			pattern = "*claude*",
			callback = function(ev)
				local buf = ev.buf
				local opts = { buffer = buf, silent = true }

				-- Snacks' default: <Esc> goes to Claude, <Esc><Esc> (within 200ms) enters
				-- normal mode. <C-S-c>/<C-S-v> never reach nvim: kitty uses them for copy/paste.

				local function send_clipboard()
					local clip = vim.fn.getreg("+")
					local chan = vim.b[buf].terminal_job_id
					if chan and clip ~= "" then
						vim.api.nvim_chan_send(chan, clip)
					end
				end

				-- ZZ in normal mode: end the session (default ZZ would try to :x the terminal)
				vim.keymap.set("n", "ZZ", "<cmd>ClaudeCodeClose<cr>", opts)

				-- p in normal mode: send clipboard to terminal (instead of pasting into buffer)
				vim.keymap.set("n", "p", function()
					send_clipboard()
					vim.cmd("startinsert")
				end, opts)
			end,
		})
	end,
	keys = {
		{ "<leader>a", nil, desc = "Claude Code" },
		{ "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
		{ "<leader>an", function() restart() end, desc = "New Claude chat" },
		{ "<leader>ap", swap_session, desc = "Swap to previous Claude chat" },
		{ "<leader>aq", "<cmd>ClaudeCodeClose<cr>", desc = "Close Claude chat" },
		{ "<leader>ZZ", "<cmd>ClaudeCodeClose<cr>", desc = "Close Claude chat" },
		{ "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
		{ "<leader>ar", function() restart("--resume") end, desc = "Resume Claude (pick session)" },
		{ "<leader>aC", function() restart("--continue") end, desc = "Continue last Claude session" },
		{ "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
		{ "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
		{ "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
		{
			"<leader>as",
			"<cmd>ClaudeCodeTreeAdd<cr>",
			desc = "Add file",
			ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
		},
		-- Diff management
		{ "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
		{ "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
	},
}
