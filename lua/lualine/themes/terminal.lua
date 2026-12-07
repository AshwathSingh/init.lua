-- Keep every section on the terminal's default foreground/background.
-- Mode accents use ANSI palette indices, which follow terminal theme changes.
local theme = {}
for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal", "inactive" }) do
    theme[mode] = {
        a = { fg = "None", bg = "None", gui = "bold" },
        b = { fg = "None", bg = "None" },
        c = { fg = "None", bg = "None" },
    }
end
for mode, color in pairs({ normal = 4, insert = 2, visual = 5, replace = 1, command = 3, terminal = 6 }) do
    theme[mode].a.fg = color
end
return theme
