return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
    config = function()
      vim.keymap.set("n", "<leader>n", ":Neotree toggle left<CR>", {})
      -- Setup Neo-tree
      require("neo-tree").setup({
        window = {
          mappings = {
            ["<C-CR>"] = "open_vsplit",   -- Ctrl+Enter → open file in vertical split
            ["<C-Return>"] = "open_vsplit", -- fallback keycode (some terminals)
          },
        },
      })
    end
  },
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup()

      vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", {})
      vim.keymap.set("n", "<leader>gt", ":Gitsigns toggle_current_line_blame<CR>", {})
    end
  },
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    opts = function()
      return {
        indent = {
          char = "│",
          tab_char = "│"
        },
        scope = { show_start = false, show_end = false },
        exclude = {
					filetypes = {
						"dashboard",
						"help",
						"lazy",
						"mason",
						"neo-tree",
					},
				},
      }
    end,
    main = "ibl",
  }
}
