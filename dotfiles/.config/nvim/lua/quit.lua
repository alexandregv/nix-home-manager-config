-- Quit when only netrw, terminals, aerial or quickfix windows remain
local function is_real(win)
  -- Skip floating windows (ui2 cmd/msg/dialog/pager, LSP popups, ...)
  if vim.api.nvim_win_get_config(win).relative ~= "" then return false end
  local bo = vim.bo[vim.api.nvim_win_get_buf(win)]
  return bo.buftype ~= "terminal" and not vim.tbl_contains({ "netrw", "aerial", "qf" }, bo.filetype)
end

vim.api.nvim_create_autocmd("WinEnter", {
  group = vim.api.nvim_create_augroup("auto_quit", { clear = true }),
  callback = function()
    if vim.iter(vim.api.nvim_list_wins()):any(is_real) then return end
    vim.schedule(function() vim.cmd("confirm qa") end)
  end,
})
