-- Neovim 0.13's Lua zip plugin (group nvim.zip) also claims Word files and
-- leaves the buffer read-only; nvim-docx only detaches the legacy "zip" group.
for _, ext in ipairs({ "docx", "docm", "dotx", "dotm" }) do
	pcall(vim.api.nvim_clear_autocmds, { group = "nvim.zip", event = "BufReadCmd", pattern = "*." .. ext })
end
