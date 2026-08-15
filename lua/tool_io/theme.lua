local M = {}

local function apply(groups)
  for group, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, group, spec)
  end
end

local function set_terminal_colors(palette)
  for index, color in ipairs(palette.terminal) do
    vim.g["terminal_color_" .. (index - 1)] = color
  end
end

local function set_yank_highlight(options)
  local group = vim.api.nvim_create_augroup("ToolIoYankHighlight", { clear = true })

  if options.highlight_yank == false then
    return
  end

  vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    callback = function()
      local highlight_operation = vim.hl and (vim.hl.hl_op or vim.hl.on_yank)
      if not highlight_operation and vim.highlight then
        highlight_operation = vim.highlight.on_yank
      end

      if not highlight_operation then
        return
      end

      highlight_operation({
        higroup = "ToolIoYankHighlight",
        timeout = options.yank_highlight_duration or 200,
      })
    end,
  })
end

function M.load(options, palette)
  options = options or {}

  if vim.g.colors_name then
    vim.cmd("highlight clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.opt.termguicolors = true
  vim.opt.background = palette.mode
  vim.g.colors_name = palette.name

  local normal_background = options.transparent and palette.none or palette.background
  local float_background = options.transparent and palette.none or palette.canvas

  apply({
    Normal = { fg = palette.text, bg = normal_background },
    NormalNC = { fg = palette.text, bg = normal_background },
    NormalFloat = { fg = palette.text, bg = float_background },
    FloatBorder = { fg = palette.blue, bg = float_background },
    FloatTitle = { fg = palette.blue, bg = float_background, bold = true },
    ColorColumn = { bg = palette.surface },
    Cursor = { fg = palette.cursor_foreground, bg = palette.cursor_background },
    CursorColumn = { bg = palette.canvas },
    CursorLine = { bg = palette.canvas },
    CursorLineNr = { fg = palette.blue, bg = palette.canvas, bold = true },
    LineNr = { fg = palette.text_muted },
    SignColumn = { fg = palette.text_muted, bg = normal_background },
    FoldColumn = { fg = palette.text_muted, bg = normal_background },
    Folded = { fg = palette.text_muted, bg = palette.surface_blue },
    EndOfBuffer = { fg = palette.border, bg = normal_background },
    NonText = { fg = palette.border_strong },
    SpecialKey = { fg = palette.text_muted },
    Whitespace = { fg = palette.border_strong },
    Conceal = { fg = palette.text_muted },
    Directory = { fg = palette.blue, bold = true },
    Title = { fg = palette.blue, bold = true },
    Question = { fg = palette.green, bold = true },
    MoreMsg = { fg = palette.green },
    ModeMsg = { fg = palette.text_strong, bold = true },
    WarningMsg = { fg = palette.orange, bold = true },
    ErrorMsg = { fg = palette.red, bold = true },
    Visual = { fg = palette.visual_foreground, bg = palette.visual_background },
    VisualNOS = { fg = palette.visual_foreground, bg = palette.visual_background },
    ToolIoYankHighlight = { fg = palette.ink, bg = palette.yank, bold = true },
    Search = { fg = palette.ink, bg = palette.yellow },
    IncSearch = { fg = palette.ink, bg = palette.magenta },
    CurSearch = { fg = palette.accent_foreground, bg = palette.accent },
    MatchParen = { fg = palette.magenta, bg = palette.surface, bold = true },
    Pmenu = { fg = palette.text, bg = palette.canvas },
    PmenuSel = { fg = palette.accent_foreground, bg = palette.accent, bold = true },
    PmenuSbar = { bg = palette.surface },
    PmenuThumb = { bg = palette.border_strong },
    WildMenu = { fg = palette.accent_foreground, bg = palette.accent },
    StatusLine = { fg = palette.text_strong, bg = palette.surface_blue },
    StatusLineNC = { fg = palette.text_muted, bg = palette.surface },
    WinSeparator = { fg = palette.border_strong },
    VertSplit = { fg = palette.border_strong },
    TabLine = { fg = palette.text_muted, bg = palette.surface },
    TabLineFill = { bg = palette.surface },
    TabLineSel = { fg = palette.blue, bg = palette.background, bold = true },
    QuickFixLine = { fg = palette.blue, bg = palette.surface_blue, bold = true },
    SpellBad = { undercurl = true, sp = palette.red },
    SpellCap = { undercurl = true, sp = palette.blue },
    SpellLocal = { undercurl = true, sp = palette.cyan },
    SpellRare = { undercurl = true, sp = palette.magenta },

    Comment = { fg = palette.text_muted, italic = true },
    Constant = { fg = palette.magenta },
    String = { fg = palette.green },
    Character = { fg = palette.green },
    Number = { fg = palette.magenta },
    Boolean = { fg = palette.red, bold = true },
    Float = { fg = palette.magenta },
    Identifier = { fg = palette.text },
    Function = { fg = palette.blue },
    Statement = { fg = palette.pink, bold = true },
    Conditional = { fg = palette.pink },
    Repeat = { fg = palette.pink },
    Label = { fg = palette.orange },
    Operator = { fg = palette.text_strong },
    Keyword = { fg = palette.pink, bold = true },
    Exception = { fg = palette.red, bold = true },
    PreProc = { fg = palette.orange },
    Include = { fg = palette.blue },
    Define = { fg = palette.pink },
    Macro = { fg = palette.orange },
    PreCondit = { fg = palette.orange },
    Type = { fg = palette.blue },
    StorageClass = { fg = palette.pink },
    Structure = { fg = palette.blue },
    Typedef = { fg = palette.blue },
    Special = { fg = palette.magenta },
    SpecialChar = { fg = palette.red },
    Tag = { fg = palette.blue },
    Delimiter = { fg = palette.text_strong },
    SpecialComment = { fg = palette.text_muted, bold = true },
    Debug = { fg = palette.orange },
    Underlined = { fg = palette.blue, underline = true },
    Ignore = { fg = palette.text_muted },
    Error = { fg = palette.ink, bg = palette.danger },
    Todo = { fg = palette.ink, bg = palette.yellow, bold = true },

    DiagnosticError = { fg = palette.red },
    DiagnosticWarn = { fg = palette.orange },
    DiagnosticInfo = { fg = palette.blue },
    DiagnosticHint = { fg = palette.green },
    DiagnosticOk = { fg = palette.green },
    DiagnosticUnderlineError = { undercurl = true, sp = palette.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = palette.orange },
    DiagnosticUnderlineInfo = { undercurl = true, sp = palette.blue },
    DiagnosticUnderlineHint = { undercurl = true, sp = palette.green },
    LspReferenceText = { bg = palette.surface_blue },
    LspReferenceRead = { bg = palette.surface_blue },
    LspReferenceWrite = { bg = palette.surface_blue, bold = true },
    LspSignatureActiveParameter = { fg = palette.blue, bg = palette.surface_blue, bold = true },

    DiffAdd = { fg = palette.green, bg = palette.diff_add_background },
    DiffChange = { fg = palette.blue, bg = palette.surface_blue },
    DiffDelete = { fg = palette.ink, bg = palette.danger },
    DiffText = { fg = palette.text_strong, bg = palette.diff_text_background, bold = true },
    Added = { fg = palette.green },
    Changed = { fg = palette.blue },
    Removed = { fg = palette.red },
    GitSignsAdd = { fg = palette.green },
    GitSignsChange = { fg = palette.blue },
    GitSignsDelete = { fg = palette.red },

    ["@variable"] = { fg = palette.text },
    ["@variable.builtin"] = { fg = palette.magenta },
    ["@variable.parameter"] = { fg = palette.text_strong, italic = true },
    ["@variable.member"] = { fg = palette.text },
    ["@constant"] = { fg = palette.magenta },
    ["@constant.builtin"] = { fg = palette.red },
    ["@module"] = { fg = palette.blue },
    ["@label"] = { fg = palette.orange },
    ["@string"] = { fg = palette.green },
    ["@string.escape"] = { fg = palette.red },
    ["@string.special"] = { fg = palette.magenta },
    ["@character"] = { fg = palette.green },
    ["@boolean"] = { fg = palette.red, bold = true },
    ["@number"] = { fg = palette.magenta },
    ["@type"] = { fg = palette.blue },
    ["@type.builtin"] = { fg = palette.blue, italic = true },
    ["@attribute"] = { fg = palette.orange },
    ["@property"] = { fg = palette.text },
    ["@function"] = { fg = palette.blue },
    ["@function.builtin"] = { fg = palette.blue, italic = true },
    ["@function.call"] = { fg = palette.blue },
    ["@function.method"] = { fg = palette.blue },
    ["@constructor"] = { fg = palette.magenta },
    ["@operator"] = { fg = palette.text_strong },
    ["@keyword"] = { fg = palette.pink, bold = true },
    ["@keyword.function"] = { fg = palette.pink },
    ["@keyword.return"] = { fg = palette.pink, bold = true },
    ["@keyword.import"] = { fg = palette.blue },
    ["@punctuation.delimiter"] = { fg = palette.text_strong },
    ["@punctuation.bracket"] = { fg = palette.text_strong },
    ["@punctuation.special"] = { fg = palette.magenta },
    ["@comment"] = { link = "Comment" },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.error"] = { fg = palette.ink, bg = palette.danger, bold = true },
    ["@comment.warning"] = { fg = palette.ink, bg = palette.yellow, bold = true },
    ["@markup.heading"] = { fg = palette.blue, bold = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.link"] = { fg = palette.blue, underline = true },
    ["@markup.raw"] = { fg = palette.green },
    ["@tag"] = { fg = palette.blue },
    ["@tag.attribute"] = { fg = palette.orange },
    ["@tag.delimiter"] = { fg = palette.text_strong },

    TelescopeNormal = { fg = palette.text, bg = palette.canvas },
    TelescopeBorder = { fg = palette.blue, bg = palette.canvas },
    TelescopePromptNormal = { fg = palette.text, bg = palette.surface_blue },
    TelescopePromptBorder = { fg = palette.blue, bg = palette.surface_blue },
    TelescopePromptTitle = { fg = palette.accent_foreground, bg = palette.accent, bold = true },
    TelescopePreviewTitle = { fg = palette.ink, bg = palette.green, bold = true },
    TelescopeResultsTitle = { fg = palette.ink, bg = palette.magenta, bold = true },
    TelescopeSelection = { fg = palette.blue, bg = palette.surface_blue, bold = true },
    TelescopeMatching = { fg = palette.magenta, bold = true },

    CmpItemAbbr = { fg = palette.text },
    CmpItemAbbrDeprecated = { fg = palette.text_muted, strikethrough = true },
    CmpItemAbbrMatch = { fg = palette.blue, bold = true },
    CmpItemKind = { fg = palette.magenta },
    CmpItemMenu = { fg = palette.text_muted },
    BlinkCmpLabel = { fg = palette.text },
    BlinkCmpLabelMatch = { fg = palette.blue, bold = true },
    BlinkCmpKind = { fg = palette.magenta },
    BlinkCmpMenu = { fg = palette.text, bg = palette.canvas },
    BlinkCmpMenuBorder = { fg = palette.blue, bg = palette.canvas },

    NeoTreeNormal = { fg = palette.text, bg = palette.canvas },
    NeoTreeNormalNC = { fg = palette.text, bg = palette.canvas },
    NeoTreeDirectoryName = { fg = palette.blue },
    NeoTreeDirectoryIcon = { fg = palette.blue },
    NeoTreeRootName = { fg = palette.blue, bold = true },
    NeoTreeFileNameOpened = { fg = palette.magenta, bold = true },
    NeoTreeGitAdded = { fg = palette.green },
    NeoTreeGitModified = { fg = palette.blue },
    NeoTreeGitDeleted = { fg = palette.red },
    NeoTreeIndentMarker = { fg = palette.border_strong },

    WhichKey = { fg = palette.blue },
    WhichKeyGroup = { fg = palette.magenta },
    WhichKeyDesc = { fg = palette.text },
    WhichKeySeparator = { fg = palette.text_muted },
    WhichKeyFloat = { bg = palette.canvas },
    LazyNormal = { fg = palette.text, bg = palette.canvas },
    LazyButton = { fg = palette.text, bg = palette.surface },
    LazyButtonActive = { fg = palette.accent_foreground, bg = palette.accent, bold = true },
    MasonNormal = { fg = palette.text, bg = palette.canvas },
  })

  if options.terminal_colors ~= false then
    set_terminal_colors(palette)
  end

  set_yank_highlight(options)
end

return M
