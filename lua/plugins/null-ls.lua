K = {
  -- "jose-elias-alvarez/null-ls.nvim",
  "nvimtools/none-ls.nvim",
  lazy = false,
  dependencies = { "VonHeikemen/lsp-zero.nvim", "nvimtools/none-ls-extras.nvim" },
  config = function()
    local lsp = require("lsp-zero")
    local null_ls = require("null-ls")
    local null_opts = lsp.build_options("null-ls", {})
    null_ls.setup({
      -- debug = true,
      on_attach = function(client, bufnr)
        null_opts.on_attach(client, bufnr)
      end,
      sources = {
        null_ls.builtins.formatting.black,
        null_ls.builtins.formatting.isort.with({
          extra_args = { "--profile", "black" }
        }),
        null_ls.builtins.formatting.prettierd.with({ disabled_filetypes = { "yaml" } }),
        -- null_ls.builtins.formatting.eslint_d,
        -- null_ls.builtins.code_actions.eslint_d,
        -- null_ls.builtins.diagnostics.eslint_d,
        -- null_ls.diagnostics.flake8.with({
        --   extra_args = { "--max-line-length", "150" },
        -- }),
        require("none-ls.diagnostics.ruff").with({ extra_args = { "--max-line-length", "150" } })
        -- null_ls.builtins.diagnostics.pylint,
      },
    })
  end
}

return K
