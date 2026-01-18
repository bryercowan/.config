return {
  {
    "jeryldev/pyworks.nvim",
    dependencies = {
      {
        "GCBallesteros/jupytext.nvim",
        config = false, -- Let pyworks handle jupytext configuration
      },
      "benlubas/molten-nvim",
      "3rd/image.nvim",
    },
    config = function()
      require("pyworks").setup({
        python = {
          use_uv = true, -- Use uv for faster package installation
        },
        image_backend = "kitty", -- or "ueberzug" for other terminals
      })
    end,
    lazy = false,
    priority = 100,
  },
}

