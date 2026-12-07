-- Keep the existing helper, but let the terminal palette drive the default.
function ColorMyPencils(color)
    vim.cmd.colorscheme(color or "terminal")
end

ColorMyPencils()

-- The terminal colorscheme ships with this config and needs no theme plugins.
return {}
