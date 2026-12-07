return {
    "f-person/git-blame.nvim",
    -- load the plugin at startup
    event = "VeryLazy",
    -- Because of the keys part, you will be lazy loading this plugin.
    -- The plugin will only load once one of the keys is used.
    -- If you want to load the plugin at startup, add something like event = "VeryLazy",
    -- or lazy = false. One of both options will work.
    opts = {
        -- your configuration comes here
        -- for example
        enabled = true,  -- if you want to enable the plugin
        -- Keep blame information compact and focused on who changed the line
        -- and when it was changed.
        message_template = "  │ <author> · <date>",
        date_format = "%r",
        virtual_text_column = 80,
        highlight_group = "Comment",
        message_when_not_committed = "  │ uncommitted changes",
    },
    config = function(_, opts)
        require("gitblame").setup(opts)
    end

}
