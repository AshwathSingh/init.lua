return {
    "nvim-telescope/telescope.nvim",

    tag = "0.1.5",

    dependencies = {
        "nvim-lua/plenary.nvim"
    },

    config = function()
        require("telescope").setup({
            defaults = {
                winblend = 0,
                borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                layout_strategy = "flex",
                layout_config = {
                    horizontal = { preview_width = 0.55 },
                    vertical = { mirror = true },
                },
            },
        })

        for _, group in ipairs({
            "TelescopeNormal",
            "TelescopePromptNormal",
            "TelescopeResultsNormal",
            "TelescopePreviewNormal",
        }) do
            vim.api.nvim_set_hl(0, group, { bg = "none" })
        end
        vim.api.nvim_set_hl(0, "TelescopeBorder", { ctermfg = 8 })
        vim.api.nvim_set_hl(0, "TelescopePromptBorder", { ctermfg = 3, cterm = { bold = true } })

        local builtin = require("telescope.builtin")
        vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
        vim.keymap.set('n', '<C-p>', builtin.git_files, {})
        vim.keymap.set('n', '<leader>pws', function()
            local word = vim.fn.expand("<cword>")
            builtin.grep_string({ search = word })
        end)
        vim.keymap.set('n', '<leader>pWs', function()
            local word = vim.fn.expand("<cWORD>")
            builtin.grep_string({ search = word })
        end)
        vim.keymap.set('n', '<leader>ps', function()
            builtin.grep_string({ search = vim.fn.input("Grep > ") })
        end)
        vim.keymap.set('n', '<leader>vh', builtin.help_tags, {})
    end
}
