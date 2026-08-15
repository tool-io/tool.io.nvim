local M = {}

local palettes = {
  dark = "tool_io.palette_dark",
  light = "tool_io.palette",
}

M.options = {
  highlight_yank = true,
  terminal_colors = true,
  transparent = false,
  yank_highlight_duration = 200,
}

function M.setup(options)
  M.options = vim.tbl_deep_extend("force", M.options, options or {})
end

function M.load(variant)
  variant = variant or "light"

  local palette_module = palettes[variant]
  if not palette_module then
    error(string.format("unknown tool.io colorscheme variant: %s", variant))
  end

  require("tool_io.theme").load(M.options, require(palette_module))
end

return M
