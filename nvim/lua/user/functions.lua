-- HELP
-- Go to tag
vim.api.nvim_create_autocmd('FileType', {
  pattern = {'help'},
  callback = function(opts)
    vim.keymap.set('n', '<Enter>', '<C-]>')
    vim.keymap.set('n', '<BS>', '<C-t>')
  end,
})


-- AUTOCOMPLETE
vim.api.nvim_create_autocmd('InsertCharPre', {
  callback = function(opts)
    if vim.fn.pumvisible() == 0 then
      local key = vim.api.nvim_replace_termcodes('<C-n>', true, false, true)
      vim.api.nvim_feedkeys(key, 'n', false)
    end
  end,
})

-- GIT GREP
vim.keymap.set('n', '<leader>g', function()
  local cword = vim.fn.expand('<cword>')
  local cmd =  'git grep -I -n '.. vim.fn.shellescape(cword)
  local result = vim.fn.system(cmd)

  if vim.v.shell_error ~= 0 then
    print("No matches found (or not a git repo)")
    return
  end

  vim.fn.setloclist(0, {}, 'r', {
    title = "git grep: "..cword,
    lines = vim.split(result, '\n', { trimempty = true }),

  })
  vim.cmd('lopen')
  vim.cmd('/'.. cword)
end,
{ desc = "Git grep current word into location list" }
)

-- GIT LS-FILES
vim.api.nvim_create_user_command('OpenFile', function(opts)
  -- Build pattern like: '*foo*bar'
  local pattern = "*"
  for arg in opts.args:gmatch("%S+") do
    pattern = pattern .. arg .. "*"
  end

  local cmd = 'git ls-files '.. vim.fn.shellescape(pattern)
  local result = vim.fn.system(cmd)

  if vim.v.shell_error ~= 0 then
    print("No files found (or not a git repo)")
    return
  end

  vim.fn.setloclist(0, {}, 'r', {
    title = 'git ls-files: ' .. opts.args,
    lines = vim.split(result, '\n', { trimempty = true }),
    efm = '%f'
  })
  
  vim.cmd('lopen')
  vim.cmd('ll 1')

end,
{nargs = '+'}
)

vim.keymap.set('n', '<leader>o', ':OpenFile')


