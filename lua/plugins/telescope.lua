M = {
  'nvim-telescope/telescope.nvim',
  tag = '0.1.8',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-telescope/telescope-fzf-native.nvim'
  },
  config = function()
    require('telescope').setup({
      pickers = {
        find_files = {
          mappings = {
            i = {
              ["<C-s>"] = "select_horizontal",
              ["<C-k>"] = "move_selection_previous",
              ["<C-j>"] = "move_selection_next",
            }
          }
        }
      }
    })
    require('telescope').load_extension('fzf')
    local builtin = require('telescope.builtin')
    -- vim.keymap.set('n', '\\', builtin.live_grep, { desc = 'Telescope live grep' })
    -- vim.keymap.set('n', '\\', ":Ag<CR>", { desc = 'Silver Searcher text search' })
    vim.keymap.set('n', ';', builtin.find_files, { desc = 'Telescope find files' })
  end
}

return M
