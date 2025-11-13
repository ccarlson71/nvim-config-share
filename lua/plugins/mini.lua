return {
  "echasnovski/mini.nvim",
  lazy = false,
  config = function()
    require('mini.comment').setup()
    -- require('mini.completion').setup()
    require('mini.pairs').setup()
    require('mini.surround').setup()
    -- Surround-related keymaps
    vim.keymap.set("v", "s(", "sa)", { remap = true, desc = "Surround in parentheses" })
    vim.keymap.set("v", "s\"", "sa\"", { remap = true, desc = "Surround in double quotes" })

    require('mini.bracketed').setup()
    require('mini.statusline').setup({ content =
    { active = function()
      local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
      local git           = MiniStatusline.section_git({ trunc_width = 75 })
      local diagnostics   = MiniStatusline.section_diagnostics({ trunc_width = 75 })
      local filename      = MiniStatusline.section_filename({ trunc_width = 140 })
      local fileinfo      = MiniStatusline.section_fileinfo({ trunc_width = 120 })
      local location      = MiniStatusline.section_location({ trunc_width = 75 })

      return MiniStatusline.combine_groups({
        { hl = mode_hl, strings = { mode } },
        -- { hl = 'MiniStatuslineDevinfo', strings = { git, diagnostics } },
        { hl = 'MiniStatuslineDevinfo', strings = { diagnostics } },
        '%<', -- Mark general truncate point
        { hl = 'MiniStatuslineFilename', strings = { filename } },
        '%=', -- End left alignment
        { hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
        { hl = mode_hl, strings = { location } },
      })
    end,
      inactive = function()
        local filename = MiniStatusline.section_filename({ trunc_width = 140 })
        return MiniStatusline.combine_groups({
          { hl = 'MiniStatuslineFilename', strings = { filename } },
        })
      end,
      use_icons = true,
      set_vim_settings = true,
    } })
    require('mini.sessions').setup()

    local header_content
    local conf_directory = os.getenv("XDG_CONFIG_HOME") or "~/.config"
    local header_file = io.open(conf_directory .. "/nvim/header.txt", "r")
    if header_file then
      header_content = header_file:read("*all")
      header_file:close()
    else
      header_content = nil
    end
    require('mini.starter').setup({
      header = header_content
    })

    require('mini.files').setup()
    vim.keymap.set("n", "<Leader>fE", "<CMD>lua MiniFiles.open()<CR>", { desc = "Open MiniFiles" })


    -- Setup keymappings for mini.completion
    --
    -- Tab navigation in popup
    -- vim.api.nvim_set_keymap(
    --   'i',
    --   '<Tab>',
    --   [[pumvisible() ? "\<C-n>" : "\<Tab>"]],
    --   { noremap = true, expr = true }
    -- )
    -- vim.api.nvim_set_keymap(
    --   'i',
    --   '<S-Tab>',
    --   [[pumvisible() ? "\<C-p>" : "\<S-Tab>"]],
    --   { noremap = true, expr = true }
    -- )
    --
    -- Sane CR handling
    -- local keys = {
    --   ['cr']        = vim.api.nvim_replace_termcodes('<CR>', true, true, true),
    --   ['ctrl-y']    = vim.api.nvim_replace_termcodes('<C-y>', true, true, true),
    --   ['ctrl-y_cr'] = vim.api.nvim_replace_termcodes('<C-y><CR>', true, true, true),
    -- }
    -- _G.cr_action = function()
    --   if vim.fn.pumvisible() ~= 0 then
    --     -- If popup is visible, confirm selected item or add new line otherwise
    --     local item_selected = vim.fn.complete_info()['selected'] ~= -1
    --     return item_selected and keys['ctrl-y'] or keys['ctrl-y_cr']
    --   else
    --     -- If popup is not visible, use plain `<CR>`. You might want to customize
    --     -- according to other plugins. For example, to use 'mini.pairs', replace
    --     -- next line with `return require('mini.pairs').cr()`
    --     -- return keys['cr']
    --     return require('mini.pairs').cr()
    --   end
    -- end
    -- vim.api.nvim_set_keymap('i', '<CR>', 'v:lua._G.cr_action()', { noremap = true, expr = true })
  end
}
