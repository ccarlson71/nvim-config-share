M = {
  "junegunn/fzf.vim",
  lazy = false,
  dependencies = {
    { "junegunn/fzf", lazy = false, build = ":call fzf#install()" }
  },
  keys = {
    { "\\",        "<CMD>Ag<CR>",      mode = { "n", "v" } },
    -- { ";",         "<CMD>Files<CR>",   mode = { "n", "v" } },
    -- Install and use `fd` to respect .gitignore
    -- export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix'
    { "<leader>b", "<CMD>Buffers<CR>", mode = { "n", "v" } },
  },
  config = function()
    vim.g['fzf_action'] = {
      ['ctrl-s'] = 'split',
      ['ctrl-v'] = 'vsplit',
      ['ctrl-t'] = 'tab split',
      ['ctrl-q'] = 'fill_quickfix',
    }
  end,
}

return M
