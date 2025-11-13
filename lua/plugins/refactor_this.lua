return {
  {
    "nvim-treesitter/nvim-treesitter-context",
    lazy = false
  },
  {
    "folke/lsp-colors.nvim",
    lazy = false
  },
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    config = function()
      require("gruvbox").setup({
        contrast = "hard",
        dim_inactive = true,
      })
      vim.o.background = "dark"
    end
  },
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
  },
  {
    "folke/tokyonight.nvim",
    priority = 1000,
  },
  {
    "sainnhe/gruvbox-material",
    priority = 1000,
    config = function()
      vim.opt.termguicolors = true
      vim.g.gruvbox_material_background = 'hard'
    end
  },
  { "nvim-tree/nvim-web-devicons" },
  {
    "nvim-tree/nvim-tree.lua",
    lazy = false,
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("nvim-tree").setup {}
    end,
    keys = {
      {
        "<leader>fe", "<CMD>NvimTreeToggle<CR>", desc = "File Tree Toggle",
      },
    },
  },
  {
    'antosha417/nvim-lsp-file-operations',
    lazy = false,
    dependencies = {
      { "nvim-lua/plenary.nvim" },
      { "nvim-tree/nvim-tree.lua" },
    },
    config = function()
      require("lsp-file-operations").setup()
    end
  },
  -- { "nvim-neo-tree/neo-tree.nvim",
  --   lazy = false,
  --   dependencies = {
  --     "nvim-lua/plenary.nvim",
  --     "nvim-tree/nvim-web-devicons",
  --     "MunifTanjim/nui.nvim"
  --   },
  --   keys = {
  --     {
  --       "<leader>fe", "<CMD>Neotree toggle<CR>", desc = "Explorer NeoTree",
  --     },
  --   },
  -- },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = { "python", "markdown", "typescript" },
        highlight = { enable = true },
        autotag = {
          enable = true,
          filetypes = { "tsx", "typescript", "typescriptreact" },
          enable_close = false,
          enable_close_on_slash = true,
        }
      }
    end
  },
  {
    "folke/which-key.nvim",
    config = true
  },
  {
    "alexghergh/nvim-tmux-navigation",
    config = function()
      local nvim_tmux_nav = require('nvim-tmux-navigation')
      nvim_tmux_nav.setup {
        disable_when_zoomed = true
      }
      vim.keymap.set('n', "<C-h>", nvim_tmux_nav.NvimTmuxNavigateLeft)
      vim.keymap.set('n', "<C-j>", nvim_tmux_nav.NvimTmuxNavigateDown)
      vim.keymap.set('n', "<C-k>", nvim_tmux_nav.NvimTmuxNavigateUp)
      vim.keymap.set('n', "<C-l>", nvim_tmux_nav.NvimTmuxNavigateRight)
      vim.keymap.set('n', "<C-\\>", nvim_tmux_nav.NvimTmuxNavigateLastActive)
      vim.keymap.set('n', "<C-Space>", nvim_tmux_nav.NvimTmuxNavigateNext)
    end
  },
  -- {
  --   "christoomey/vim-tmux-navigator",
  --   config = function()
  --     vim.g.tmux_navigator_disable_when_zoomed = 1
  --   end
  -- },
  -- {
  --   "rosstang/dimit.nvim",
  --   lazy = false,
  --   config = function()
  --     require("dimit").setup()
  --   end,
  -- },
  {
    "blueyed/vim-diminactive",
    -- dependencies = { "tmux-plugins/vim-tmux-focus-events" },
    lazy = false,
    config = function()
      -- vim.g.diminactive_use_syntax = 1
    end,
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    lazy = false,
    config = function()
      vim.g['indent_blankline_char'] = '┆'
      -- vim.g['indent_blankline_show_first_indent_level'] = false
      vim.cmd [[highlight IndentBlanklineChar guifg=NonText]]
    end

  },
  {
    "psf/black",
    ft = "python"
  },
  {
    "brentyi/isort.vim",
    ft = "python",
    config = function()
      vim.g['isort_vim_options'] = "--profile black"
    end
  },
  { "tpope/vim-fugitive",         lazy = false, dependencies = { "tpope/vim-rhubarb" } },
  {
    "lervag/wiki.vim",
    lazy = false,
    config = function()
      vim.g.wiki_root = "~/wiki"
      vim.keymap.set("n", "<leader>wv", ":vnew<CR><plug>(wiki-index)", { remap = true })
      vim.keymap.set("n", "<leader>ws", ":new<CR><plug>(wiki-index)", { remap = true })
    end
  },
  {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "Trouble",
    opts = {},
    keys = {
      {
        "<leader>xx",
        "<cmd>Trouble diagnostics toggle<cr>",
        desc = "Document Diagnostics (Trouble)"
      }
    }
  },
  {
    "echasnovski/mini.indentscope",
    version = false, -- wait till new 0.7.0 release to put it back on semver
    event = "BufReadPre",
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "help",
          "alpha",
          "dashboard",
          "neo-tree",
          "Trouble",
          "lazy",
          "mason"
        },
        callback = function()
          vim.b.miniindentscope_disable = true
        end,
      })
      require("mini.indentscope").setup({
        -- symbol = "▏",
        -- symbol = "│",
        symbol = "┆",
        options = { try_as_border = true },
      })
    end,
  },
  {
    "rrethy/vim-illuminate",
    lazy = false,
  },
  {
    'lewis6991/gitsigns.nvim',
    lazy = false,
    config = function()
      require('gitsigns').setup {
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Actions
          map('n', '<leader>hs', gs.stage_hunk)
          map('n', '<leader>hr', gs.reset_hunk)
          map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line('.'), vim.fn.line('v') } end)
          map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line('.'), vim.fn.line('v') } end)
          map('n', '<leader>hS', gs.stage_buffer)
          map('n', '<leader>hu', gs.undo_stage_hunk)
          map('n', '<leader>hR', gs.reset_buffer)
          map('n', '<leader>hp', gs.preview_hunk)
          map('n', '<leader>hb', function() gs.blame_line { full = true } end)
          map('n', '<leader>tb', gs.toggle_current_line_blame)
          map('n', '<leader>hd', gs.diffthis)
          map('n', '<leader>hD', function() gs.diffthis('~') end)
          map('n', '<leader>td', gs.toggle_deleted)

          -- Text object
          map({ 'o', 'x' }, 'ih', ':<C-U>Gitsigns select_hunk<CR>')
        end
      }
    end,
  },
  -- { 'windwp/nvim-ts-autotag',
  --   dependencies = "nvim-treesitter/nvim-treesitter",
  --   lazy = false,
  --   config = function()
  --     require('nvim-ts-autotag').setup(
  --       {
  --         filetypes = { "tsx", "typescript", "typescriptreact" },
  --
  --       }
  --     )
  --   end
  -- },
  {
    'iamcco/markdown-preview.nvim',
    ft = "markdown",
    keys = {
      {
        "gm", "<Plug>MarkdownPreviewToggle", desc = "Markdown preview",
      },
    },
    build = function() vim.fn["mkdp#util#install"]() end,
  },
  {
    'karb94/neoscroll.nvim',
    lazy = false,
    config = true
  },
}
