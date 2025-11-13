return {
  "iabdelkareem/csharp.nvim",
  dependencies = {
    "williamboman/mason.nvim", -- Required, automatically installs omnisharp
    "mfussenegger/nvim-dap",
    "Tastyep/structlog.nvim",  -- Optional, but highly recommended for debugging
    "Hoffs/omnisharp-extended-lsp.nvim",
  },
  config = function()
    require("mason").setup() -- Mason setup must run before csharp, only if you want to use omnisharp
    require("csharp").setup()
    require("lspconfig").omnisharp.setup {
      cmd = { "dotnet", os.getenv("HOME") .. "/.local/share/nvim/mason/packages/omnisharp/libexec/OmniSharp.dll" }
    }
    -- Special maps for omnisharp definition, etc
    vim.keymap.set("n", "<leader>cd", ":lua require('omnisharp_extended').lsp_definition()<CR>")
    vim.keymap.set("n", "<leader>cD", ":lua require('omnisharp_extended').lsp_type_definition()<CR>")
    vim.keymap.set("n", "<leader>cr", ":lua require('omnisharp_extended').lsp_references()<CR>")
    vim.keymap.set("n", "<leader>ci", ":lua require('omnisharp_extended').lsp_implementation()<CR>")
  end
}
