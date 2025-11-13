return {
  "williamboman/mason.nvim",
  cmd = "Mason",
  keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
  config = function()
    require("mason").setup({
      ensure_installed = {
        "black@22.12.0",
        "diagnostic-languageserver",
        "eslint-lsp",
        "isort@5.13.2",
        "jedi-language-server",
        "prettierd",
        -- "basedpyright",
      },
    })
    -- require('lspconfig').basedpyright.setup {
    --   settings = {
    --     basedpyright = {
    --       disableLanguageServices = true
    --     }
    --   }
    -- }
  end
}
