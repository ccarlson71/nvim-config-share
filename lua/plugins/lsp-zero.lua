return {
  "VonHeikemen/lsp-zero.nvim",
  lazy = false,
  dependencies = {
    "neovim/nvim-lspconfig",
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    { "lukas-reineke/lsp-format.nvim", config = true },
    { 'hrsh7th/nvim-cmp' },
    { 'hrsh7th/cmp-nvim-lsp' },
    { 'hrsh7th/cmp-buffer' },
    { 'hrsh7th/cmp-path' },
    -- Extras?
    { 'saadparwaiz1/cmp_luasnip' }, -- Optional
    { 'hrsh7th/cmp-nvim-lua' },     -- Optional

    -- Snippets
    { 'L3MON4D3/LuaSnip' },             -- Required
    { 'rafamadriz/friendly-snippets' }, -- Optional
    -- End extras
  },
  config = function()
    local lsp = require("lsp-zero").preset({
      name = 'minimal',
      set_lsp_keymaps = true,
      manage_nvim_cmp = true,
      suggest_lsp_servers = true
    })
    lsp.nvim_workspace()
    lsp.set_preferences({
      set_lsp_keymaps = { omit = { '<C-k>' } } -- Interferes with tmux navigator
    })

    lsp.setup_nvim_cmp({
      preselect = 'none',
      completion = {
        completeopt = 'menu,menuone,noinsert,noselect'
      },
      formatting = {
        format = function(entry, vim_item)
          vim_item.menu = entry.source.name
          return vim_item
        end,
      },
      sources = {
        { name = 'path' },
        { name = 'nvim_lsp' },
        { name = 'buffer',  keyword_length = 3 },
        { name = 'luasnip', keyword_length = 2 },
        -- { name = 'copilot' },
      }
    })

    lsp.on_attach(function(client, bufnr)
      local opts = { buffer = bufnr }
      local bind = vim.keymap.set

      -- Open definition in split
      vim.keymap.set("n", "<leader>gv", ":vsplit<CR>:lua vim.lsp.buf.definition()<CR>zt",
        { desc = 'Open definition in vertical split' })
      vim.keymap.set("n", "<leader>gs", ":split<CR>:lua vim.lsp.buf.definition()<CR>zt",
        { desc = 'Open definition in horizontal split' })

      vim.keymap.set("n", "gD", ":lua vim.lsp.buf.definition()<CR>", { desc = 'Go to definition' })

      -- Force reformat
      vim.keymap.set("n", "<leader>ff", ":lua vim.lsp.buf.format()<CR>", { desc = "Reformat" })

      -- Others
      vim.keymap.set("n", "<leader>ca", ":lua vim.lsp.buf.code_action()<CR>", { desc = "Code actions" })
      vim.keymap.set("v", "<leader>ca", ":lua vim.lsp.buf.code_action()<CR>", { desc = "Code actions" })
      -- vim.keymap.set("n", "]d", ":lua vim.diagnostic.goto_next()<CR>", { desc = "Next diagnostic" })
      -- vim.keymap.set("n", "[d", ":lua vim.diagnostic.goto_prev()<CR>", { desc = "Prev diagnostic" })
      vim.keymap.set("n", "gl", ":lua vim.diagnostic.open_float()<CR>", { desc = "Line diagnostics" })
    end)

    lsp.setup()
    vim.diagnostic.config { virtual_text = false }

    -- Setup LSP result deduplication
    require('utils.lsp-dedupe').setup()

    -- Autoformat on save
    local augroup = vim.api.nvim_create_augroup("AutoFormat", { clear = true })
    vim.api.nvim_create_autocmd(
      "BufWritePre",
      { command = "lua vim.lsp.buf.format()", group = augroup }
    )
  end
}
