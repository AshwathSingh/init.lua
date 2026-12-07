return {
    require("theprimeagen.lazy.colors"),
    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        opts = {
            options = {
                theme = "terminal",
                globalstatus = true,
                section_separators = { left = "", right = "" },
                component_separators = { left = "·", right = "·" },
                disabled_filetypes = { "NvimTree", "Trouble", "toggleterm" },
            },
            sections = {
                lualine_a = { { "mode", fmt = function(str) return str:sub(1, 1) end } },
                lualine_b = { "branch", "diff", "diagnostics" },
                lualine_c = { { "filename", path = 1, symbols = { modified = "●", readonly = "" } } },
                lualine_x = { "encoding", "fileformat" },
                lualine_y = { "filetype" },
                lualine_z = { "location" },
            },
            extensions = { "trouble", "quickfix", "fugitive" },
        },
    },
    require("theprimeagen.lazy.zenmode"),
    require("theprimeagen.lazy.trouble"),
    require("theprimeagen.lazy.undotree"),
}
