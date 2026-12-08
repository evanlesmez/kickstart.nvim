---@module 'lazy'
---@type LazySpec
return {
  'mfussenegger/nvim-lint',
  event = { 'BufReadPre', 'BufNewFile' },
  config = function()
    local lint = require 'lint'
    lint.linters_by_ft = {}
    if vim.fn.executable './vendor/bin/phpcs' == 1 then lint.linters_by_ft.php = { 'phpcs' } end

    local lint_augroup = vim.api.nvim_create_augroup('user-lint', { clear = true })
    vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost' }, {
      group = lint_augroup,
      callback = function()
        -- Skip non-modifiable buffers such as LSP hover popups.
        if vim.bo.modifiable then lint.try_lint() end
      end,
    })
  end,
}
