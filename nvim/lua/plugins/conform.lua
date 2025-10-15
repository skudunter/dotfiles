return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        asm = { "asmformat" },
				nasm = { "asmformat" },
      },
      formatters = {
        asmformat = {
          command = "/home/daniel/.local/bin/asmformat",
          stdin = true,
        },
      },
    })
     -- Format current buffer with Conform using <leader>fo
		vim.keymap.set("n", "<leader>fo", function()
			require("conform").format({ async = true, lsp_fallback = true })
			vim.notify("Formatted buffer with Conform ✨", vim.log.levels.INFO)
		end, { desc = "Format current buffer" })
end,
}
