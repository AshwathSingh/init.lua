-- Use ANSI slots 0-15 so the host terminal owns the actual RGB colors.
-- No explicit Normal colors: inherit the terminal foreground and background.
vim.opt.termguicolors = false
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.g.colors_name = "terminal"

local function hi(group, attrs)
    vim.api.nvim_set_hl(0, group, attrs)
end

for _, group in ipairs({
    "Normal", "NormalNC", "NormalFloat", "SignColumn", "FoldColumn",
    "EndOfBuffer", "StatusLine", "StatusLineNC", "MsgArea",
    "TelescopeNormal", "TelescopePromptNormal", "TelescopeResultsNormal",
    "TelescopePreviewNormal",
}) do
    hi(group, {})
end

local colors = {
    Comment = 8, LineNr = 8, NonText = 8, Whitespace = 8,
    WinSeparator = 8, FloatBorder = 8, TelescopeBorder = 8,
    Constant = 5, String = 2, Character = 2, Number = 5, Boolean = 5,
    Identifier = 6, Function = 4, Statement = 5, PreProc = 3,
    Type = 3, Special = 6, Title = 4, Directory = 4,
    DiagnosticError = 1, DiagnosticWarn = 3, DiagnosticInfo = 4,
    DiagnosticHint = 6, DiagnosticOk = 2,
    Added = 2, Changed = 3, Removed = 1,
    DiffAdd = 2, DiffChange = 3, DiffDelete = 1,
    ErrorMsg = 1, WarningMsg = 3, MoreMsg = 2, Question = 2,
}
for group, color in pairs(colors) do
    hi(group, { ctermfg = color })
end
for _, group in ipairs({ "CursorLineNr", "FloatTitle", "TelescopePromptBorder" }) do
    hi(group, { ctermfg = 3, cterm = { bold = true } })
end
for _, group in ipairs({ "Visual", "Search", "IncSearch", "CurSearch", "PmenuSel", "TabLineSel", "DiffText" }) do
    hi(group, { cterm = { reverse = true } })
end
hi("Pmenu", { link = "NormalFloat" })
hi("PmenuSbar", { link = "NormalFloat" })
hi("PmenuThumb", { cterm = { reverse = true } })
hi("TabLine", { link = "LineNr" })
hi("TabLineFill", { link = "Normal" })
hi("Underlined", { ctermfg = 4, cterm = { underline = true } })
hi("Error", { ctermfg = 1, cterm = { reverse = true } })
hi("Todo", { ctermfg = 3, cterm = { bold = true } })

-- Keep picker selection visible without reversing the whole row's background.
hi("TelescopeSelection", { cterm = { bold = true } })
hi("TelescopeSelectionCaret", { ctermfg = 4, cterm = { bold = true } })
hi("TelescopeMatching", { ctermfg = 6, cterm = { bold = true } })
