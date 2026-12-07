return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local harpoon = require("harpoon")

		harpoon:setup()

		vim.keymap.set("n", "<leader>A", function()
			harpoon:list():prepend()
		end)

		vim.keymap.set("n", "<leader>a", function()
			harpoon:list():add()
		end)

		vim.keymap.set("n", "<C-e>", function()
			harpoon.ui:toggle_quick_menu(harpoon:list(), {
				border = "rounded",
				title = " Harpoon ",
				title_pos = "center",
				height_in_lines = 10,
				ui_width_ratio = 0.7,
			})
			if harpoon.ui.win_id then
				vim.wo.winblend = 0
			end
		end)

		vim.keymap.set("n", "<leader>1", function()
			harpoon:list():select(1)
		end)

		vim.keymap.set("n", "<leader>2", function()
			harpoon:list():select(2)
		end)

		vim.keymap.set("n", "<leader>3", function()
			harpoon:list():select(3)
		end)

		vim.keymap.set("n", "<leader>4", function()
			harpoon:list():select(4)
		end)
	end,
}
