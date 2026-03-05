return {
  {
    "andweeb/presence.nvim",
    lazy = false,
    config = function()
      require("presence").setup({
        client_id = "793271441293967371",
        auto_update = true,
        neovim_image_text = "Neovim",
        main_image = "neovim",
        enable_line_number = true,
        show_time = true,
        buttons = true,
        file_assets = {
          ["rust"] = {
            asset = "rust",
          },
          ["typescript"] = {
            asset = "typescript",
          },
          ["python"] = {
            asset = "python",
          },
          ["javascript"] = {
            asset = "javascript",
          },
          ["lua"] = {
            asset = "lua",
          },
          ["go"] = {
            asset = "go",
          },
        },
      })
    end,
  },
}
