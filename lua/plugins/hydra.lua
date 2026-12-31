return {
  {
    "robertmon-dev/hydra.nvim",
    dir = vim.fn.expand("~/Documents/Git/projects/automee/hydra.nvim"),
    cmd = "Hydra",
    event = "VeryLazy",
    opts = { cmd = vim.fn.expand("~/.cargo/bin/hydra") },
    keys = {
      { "<leader>Hh", "<cmd>Hydra<cr>", desc = "Sessions" },
      { "<leader>Ha", "<cmd>Hydra attach<cr>", desc = "Attach" },
      { "<leader>Hs", ":Hydra send<cr>", mode = { "n", "x" }, desc = "Send" },
      { "<leader>HS", ":Hydra! send<cr>", mode = { "n", "x" }, desc = "Send (queue)" },
      { "<leader>Hn", "<cmd>Hydra new<cr>", desc = "New session" },
      { "<leader>Hd", "<cmd>Hydra diff<cr>", desc = "Diff to quickfix" },
      { "<leader>Hy", "<cmd>Hydra answer y<cr>", desc = "Allow" },
      { "<leader>Hr", "<cmd>Hydra answer n<cr>", desc = "Reject" },
    },
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = { spec = { { "<leader>H", group = "hydra" } } },
  },
  {
    "nvim-lualine/lualine.nvim",
    optional = true,
    opts = function(_, opts)
      table.insert(opts.sections.lualine_x, 1, {
        function()
          return require("hydra").statusline()
        end,
        cond = function()
          return package.loaded["hydra"] ~= nil and require("hydra").statusline_cond()
        end,
      })
    end,
  },
}
