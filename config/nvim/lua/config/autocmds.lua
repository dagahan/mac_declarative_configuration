-- Autocmds are automatically loaded on the VeryLazy event.
-- Defaults: https://www.lazyvim.org/configuration/general#auto-commands

-- LazyVim reloads a file changed elsewhere only when Neovim gets focus. This does it
-- while you watch from another app, and never touches a buffer with unsaved edits.
local reload_interval_ms = 500
vim.uv.new_timer():start(reload_interval_ms, reload_interval_ms, vim.schedule_wrap(function()
  if vim.fn.mode() ~= "n" or vim.fn.getcmdwintype() ~= "" then return end
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].buftype == "" and not vim.bo[buf].modified then
      vim.cmd("silent! checktime " .. buf)
    end
  end
end))
