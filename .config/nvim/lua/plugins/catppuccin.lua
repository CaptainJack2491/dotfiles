return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  config = function()
    require("catppuccin").setup({
      flavour = "mocha",
      transparent_background = true,
      term_colors = true,
      color_overrides = {
        mocha = {
          base = "#05070c",
          mantle = "#080c14",
          crust = "#030508",
          surface0 = "#0d121d",
          surface1 = "#172033",
          surface2 = "#23304a",
          text = "#e6edf7",
          subtext1 = "#c0caf5",
          subtext0 = "#8a9bb8",
          sky = "#7dcfff",
          blue = "#7aa2f7",
          mauve = "#bb9af7",
          green = "#73daca",
          yellow = "#e0af68",
          red = "#f7768e",
        },
      },
      integrations = {
        cmp = true,
        treesitter = true,
        telescope = { enabled = true },
        mason = true,
        which_key = true,
        harpoon = true,
        neotree = true,
      },
    })
    vim.cmd.colorscheme("catppuccin")
  end,
}
