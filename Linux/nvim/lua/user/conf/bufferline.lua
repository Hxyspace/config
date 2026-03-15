local lazy = require("bufferline.lazy")
local bufferline = lazy.require("bufferline")

local M = {}
local conf = {}

local function highlight(fill_bg)
    local highlights = {}
    local highlightItems = {
        "fill", "background", "buffer", "tab", "close_button", "diagnostic",
        "info", "info_diagnostic", "warning", "warning_diagnostic", "error",
        "error_diagnostic", "modified", "duplicate", "separator", "pick",
        "numbers", "hint", "hint_diagnostic"
        --, "tab_separator"
    }

    local highlightSelectItems = {
         "tab_selected", "hint_visible", "hint_selected", "offset_separator",
         "info_visible", "info_selected", "pick_visible", "pick_selected",
         "error_visible", "error_selected", "buffer_visible",
         "buffer_selected", "numbers_visible", "numbers_selected",
         "warning_visible", "warning_selected", "modified_visible",
         "modified_selected", "indicator_visible", "indicator_selected",
         "duplicate_visible", "duplicate_selected",  "diagnostic_selected",
         "separator_visible", "diagnostic_visible", "tab_separator_selected",
         "separator_selected", "close_button_visible", "close_button_selected",
         "hint_diagnostic_visible", "hint_diagnostic_selected",
         "info_diagnostic_visible", "info_diagnostic_selected",
         "error_diagnostic_visible", "error_diagnostic_selected",
         "warning_diagnostic_visible", "warning_diagnostic_selected",
    }
    for _, item in pairs(highlightItems) do
        highlights[item] = {
            bg = fill_bg
        }
    end
    for _, item in pairs(highlightSelectItems) do
        highlights[item] = {
            bg = "NONE"
        }
    end


    return highlights
end

local function apply()
    bufferline.setup({
        options = conf.options,
        highlights = conf.highlights,
    })
end

M.set_highlight = function(mode)
    local mode2color = {
        dark = '#3c3836',
        light = '#dce0e8'
    }
    conf.highlights = highlight(mode2color[mode])
    apply()
end

M.setup = function()
    conf.options = {
        -- 使用 nvim 内置lsp
        diagnostics = "nvim_lsp",
        -- 左侧让出 nvim-tree 的位置
        offsets = {{
            filetype = "NvimTree",
            text = "Project",
            highlight = "Directory",
            text_align = "center"
        }},
        show_close_icon = false,
        show_buffer_close_icons = false
    }
    conf.highlights = highlight('#3c3836')
    apply()
end

return M
