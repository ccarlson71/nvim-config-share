return {
  "nvim-pack/nvim-spectre",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = true,
  keys = {
    { "<leader>S", "<CMD>lua require('spectre').toggle()<CR>", mode = { "n" }, desc = "Toggle Spectre" }
  }
}
