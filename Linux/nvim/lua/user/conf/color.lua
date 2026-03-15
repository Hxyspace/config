local color = {}

function color.config()
    local highlights = {
        Normal = { bg = "NONE", ctermbg = "NONE" },
        MatchParen = { ctermbg = 240, ctermfg = 200, bg = "#9b9b9b" },
        ColorColumn = { bg = "#3c3836" },

        SignColumn = { bg = "NONE" },
        CursorLineSign = { bg = "NONE" },
        DiagnosticSignHint = { bg = "NONE" },
        DiagnosticSignInfo = { bg = "NONE" },
        DiagnosticSignWarn = { bg = "NONE" },
        DiagnosticSignError = { bg = "NONE" },
        GitSignsAdd = { bg = "NONE" },
        GitSignsChange = { bg = "NONE" },
        GitSignsDelete = { bg = "NONE" },

        WinSeparator = { bg = "NONE" },
        VertSplit = { link = "WinSeparator" },
        TabLineFill = { bg = "NONE" },
        CursorLine = { bg = "NONE" },
        WinBar = { bg = "NONE" },
    }

    for group, opts in pairs(highlights) do
        vim.api.nvim_set_hl(0, group, opts)
    end

    vim.g.terminal_ansi_colors = {'#000000', '#ff5555', '#50fa7b', '#f1fa8c', '#bd93f9', '#ff79c6', '#8be9fd', '#bbbbbb', '#44475a', '#ff5555', '#50fa7b', '#f1fa8c', '#bd93f9', '#ff79c6', '#8be9fd', '#ffffff'}
end

function color.gruvbox_setup()
    local overrides = {}
    local hiBgNoneOverrides = {}
    local treesitterOverrides = {
        ["@markup.link.url"] = { link = "Underlined" },
        ["@module"] = { link = "Include" },
        ["@function.method"] = { link = "Function" },
        ["@function"] = { link = "Function" },
        ["@type"] = { link = "Type" },
        ["@variable.member"] = { link = "Identifier" },
        ["@constructor"] = { link = "Special" },
        ["@string"] = { link = "String" },
        ["@number"] = { link = "Number" },
        ["@boolean"] = { link = "Boolean" },
        ["@constant"] = { link = "Constant" },
        ["@operator"] = { link = "Operator" },
        ["@variable.parameter"] = { link = "Identifier" },
    }
    local hiBgNoneItems = {
        "Normal", "SignColumn", "CursorLineSign", "VertSplit", "WinSeparator",
        "GruvboxRedSign", "GruvboxYellowSign", "GruvboxBlueSign",
        "GruvboxAquaSign", "GruvboxGreenSign", "GruvboxOrangeSign",
        "TabLineFill", "CursorLine"
    }
    for _, item in pairs(hiBgNoneItems) do
        hiBgNoneOverrides[item] = {
           bg = "NONE"
        }
    end

    overrides = {
        GitSignsChange = { fg = "#fb4934" },
        WinBar = { fg = "#df8e1d", bg = "NONE" },
        ColorColumn = { bg = "#3c3836" },
    }

    overrides = vim.tbl_extend("force", treesitterOverrides, overrides)
    overrides = vim.tbl_extend("force", hiBgNoneOverrides, overrides)

    require("gruvbox").setup({
        overrides = overrides
    })

end

function color.catppuccin_setup()
--    vim.g.catppuccin_flavour = "latte"
    require("catppuccin").setup({
        compile = {
            enabled = true,
            path = vim.fn.stdpath "cache" .. "/catppuccin",
        },
        integration = {
            navic = true
        },
        highlight_overrides = {
            latte = {
                ColorColumn = { guibg = "#e6e9ef" },
                ["@markup.link.url"] = { link = "Underlined" },
                ["@module"] = { link = "Include" },
                ["@function.method"] = { link = "Function" },
                ["@function"] = { link = "Function" },
                ["@type"] = { link = "Type" },
                ["@variable.member"] = { link = "Identifier" },
                ["@constructor"] = { link = "Special" },
                ["@string"] = { link = "String" },
                ["@number"] = { link = "Number" },
                ["@boolean"] = { link = "Boolean" },
                ["@constant"] = { link = "Constant" },
                ["@operator"] = { link = "Operator" },
                ["@variable.parameter"] = { link = "Identifier" },
            }
        },
    })
end

function color.lualine_theme_airlineish()
    local airlineish = {
        normal = {
            a = {fg = '#ffffff', bg = '#5f00af', gui = 'bold'},
            b = {fg = '#ffffff', bg = '#875fd7'},
            c = {fg = '#83a598', bg = '#3c3836'}
        },
        insert = {
            a = {fg = '#ffffff', bg = '#005fff', gui = 'bold'},
            b = {fg = '#ffffff', bg = '#00afff'},
            c = {fg = '#bdae93', bg = '#504945'}
        },
        visual = {
            a = {fg = '#121212', bg = '#ff5f00', gui = 'bold'},
            b = {fg = '#121212', bg = '#ffaf00'},
            c = {fg = '#ffffff', bg = '#AF875F'}
        },
        replace = {
            a = {fg = '#ffffff', bg ='#ff0000' , gui = 'bold'},
            b = {fg = '#ffffff', bg = '#ff5f5f'},
            c = {fg = '#ffffff', bg = '#8787AF'}
        },
        command = {
            a = {fg = '#00005f', bg = '#00d700', gui = 'bold'},
            b = {fg = '#ffffff', bg = '#444444'},
            c = {fg = '#9cffd3', bg = '#202020'}
        },
        inactive = {
            a = {fg = '#626262', bg = '#303030', gui = 'bold'},
            b = {fg = '#626262', bg = '#303030'},
            c = {fg = '#626262', bg = '#303030'}
        }
    }
    return airlineish
end

return color
