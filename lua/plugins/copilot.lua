M = {
  "zbirenbaum/copilot.lua",
  lazy = false,
  -- event = "InsertEnter",
  ft = { "python", "typescript", "typescriptreact" },
  cmd = "Copilot",
  config = function()
    require('copilot').setup({
      panel = {
        enabled = true,
        auto_refresh = false,
        keymap = {
          jump_prev = "[[",
          jump_next = "]]",
          accept = "<CR>",
          refresh = "gr",
          open = "<M-CR>"
        },
        layout = {
          position = "bottom", -- | top | left | right
          ratio = 0.4
        },
      },
      suggestion = {
        enabled = true,
        auto_trigger = false,
        debounce = 75,
        keymap = {
          -- accept = "<M-l>",
          accept = false,
          accept_word = false,
          accept_line = false,
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      filetypes = {
        yaml = false,
        markdown = false,
        help = false,
        gitcommit = false,
        gitrebase = false,
        hgcommit = false,
        svn = false,
        cvs = false,
        python = true,
        javascript = true,
        typescript = true,
        ["."] = false,
      }
    })

    -- Alt-L starts the suggestion process, and accepts the current option
    -- Alt-] and Alt-[ cycle through suggestions
    local suggestion = require("copilot.suggestion")
    vim.keymap.set("i", "<M-l>", function()
      if suggestion.is_visible() then
        suggestion.accept()
      else
        suggestion.next()
      end
    end, { desc = "[copilot] accept or next suggestion" })
  end
}

return M

-- return {}
