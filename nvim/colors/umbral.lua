-- Umbral: a dark colorscheme with a violet-black base, an orange accent and
-- green for status. Install it as ~/.config/nvim/colors/umbral.lua and enable
-- it with:  vim.cmd.colorscheme('umbral')
--
-- It needs no plugins. Treesitter capture names are the ones from Neovim 0.10,
-- with a few legacy aliases at the end of the syntax section for 0.9.

vim.cmd('highlight clear')
if vim.fn.exists('syntax_on') == 1 then vim.cmd('syntax reset') end
vim.o.termguicolors = true
vim.o.background = 'dark'
vim.g.colors_name = 'umbral'

local c = {
  -- The core palette, the same one used by the bar, tmux and the terminal
  bg      = '#16141d',
  bg_alt  = '#1f1c2a',
  border  = '#2e2a3d',
  fg      = '#d9d4e3',
  dim     = '#857f99',
  orange  = '#f0a35e',
  green   = '#9ccf7e',
  violet  = '#9a7ee0',
  red     = '#e8707a',

  -- Extra colours that syntax highlighting and the terminal need
  blue         = '#7e8fe0',
  teal         = '#6cc7b8',
  orange_light = '#f5bd85',
  green_light  = '#b3de98',
  violet_light = '#b79cf0',
  red_light    = '#f08a93',
  blue_light   = '#9aa8ee',
  teal_light   = '#8fdccf',

  -- Neutrals
  overlay  = '#4a4560', -- float borders, scrollbar thumb
  gutter   = '#5f5975', -- line numbers
  faint    = '#3a3550', -- whitespace and other barely visible marks
  guide    = '#262234', -- indent guides
  operator = '#b8b2c8',
  punct    = '#a39db8',
  property = '#c4bde0',
  param    = '#e8c9a0',

  -- Dark tints for backgrounds
  diff_add    = '#233025',
  diff_del    = '#35232b',
  diff_change = '#272a3f',
  diff_text   = '#363256',
  search      = '#4d3b29',
  err_bg      = '#2b1f27',
  warn_bg     = '#2c2420',
  info_bg     = '#1f2230',
  hint_bg     = '#1c2829',
}

local groups = {
  ---------------------------------------------------------------------------
  -- Editor
  ---------------------------------------------------------------------------
  Normal       = { fg = c.fg, bg = c.bg },
  NormalNC     = { fg = c.fg, bg = c.bg },
  NormalFloat  = { fg = c.fg, bg = c.bg_alt },
  FloatBorder  = { fg = c.overlay, bg = c.bg_alt },
  FloatTitle   = { fg = c.orange, bg = c.bg_alt, bold = true },

  Cursor       = { fg = c.bg, bg = c.orange },
  lCursor      = { link = 'Cursor' },
  CursorIM     = { link = 'Cursor' },
  TermCursor   = { link = 'Cursor' },
  CursorLine   = { bg = c.bg_alt },
  CursorColumn = { bg = c.bg_alt },
  ColorColumn  = { bg = c.bg_alt },

  LineNr       = { fg = c.gutter },
  CursorLineNr = { fg = c.orange, bold = true },
  SignColumn   = { fg = c.gutter, bg = c.bg },
  FoldColumn   = { fg = c.gutter, bg = c.bg },
  Folded       = { fg = c.dim, bg = c.bg_alt },

  EndOfBuffer  = { fg = c.bg },
  NonText      = { fg = c.faint },
  Whitespace   = { fg = c.faint },
  SpecialKey   = { fg = c.faint },
  Conceal      = { fg = c.dim },

  Visual       = { bg = c.border },
  VisualNOS    = { bg = c.border },
  Search       = { fg = c.fg, bg = c.search },
  IncSearch    = { fg = c.bg, bg = c.orange },
  CurSearch    = { fg = c.bg, bg = c.orange },
  Substitute   = { fg = c.bg, bg = c.red },
  MatchParen   = { fg = c.orange, bg = c.border, bold = true },
  QuickFixLine = { bg = c.border },

  WinSeparator = { fg = c.border },
  VertSplit    = { link = 'WinSeparator' },
  StatusLine   = { fg = c.fg, bg = c.bg_alt },
  StatusLineNC = { fg = c.dim, bg = c.bg_alt },
  WinBar       = { fg = c.fg, bg = c.bg },
  WinBarNC     = { fg = c.dim, bg = c.bg },

  TabLine      = { fg = c.dim, bg = c.bg_alt },
  TabLineFill  = { bg = c.bg },
  TabLineSel   = { fg = c.bg, bg = c.orange, bold = true },

  Pmenu        = { fg = c.fg, bg = c.bg_alt },
  PmenuSel     = { fg = c.fg, bg = c.border, bold = true },
  PmenuSbar    = { bg = c.border },
  PmenuThumb   = { bg = c.overlay },
  WildMenu     = { link = 'PmenuSel' },

  Title        = { fg = c.orange, bold = true },
  Directory    = { fg = c.blue },
  ErrorMsg     = { fg = c.red, bold = true },
  WarningMsg   = { fg = c.orange },
  ModeMsg      = { fg = c.fg, bold = true },
  MoreMsg      = { fg = c.green },
  Question     = { fg = c.green },

  SpellBad     = { sp = c.red, undercurl = true },
  SpellCap     = { sp = c.orange, undercurl = true },
  SpellLocal   = { sp = c.blue, undercurl = true },
  SpellRare    = { sp = c.violet, undercurl = true },

  DiffAdd      = { bg = c.diff_add },
  DiffChange   = { bg = c.diff_change },
  DiffDelete   = { fg = c.red, bg = c.diff_del },
  DiffText     = { bg = c.diff_text, bold = true },
  Added        = { fg = c.green },
  Changed      = { fg = c.blue },
  Removed      = { fg = c.red },

  ---------------------------------------------------------------------------
  -- Classic syntax groups
  ---------------------------------------------------------------------------
  Comment        = { fg = c.dim, italic = true },
  Constant       = { fg = c.teal },
  String         = { fg = c.green },
  Character      = { fg = c.green },
  Number         = { fg = c.teal },
  Boolean        = { fg = c.teal },
  Float          = { fg = c.teal },
  Identifier     = { fg = c.fg },
  Function       = { fg = c.orange },
  Statement      = { fg = c.violet },
  Conditional    = { fg = c.violet },
  Repeat         = { fg = c.violet },
  Label          = { fg = c.violet },
  Operator       = { fg = c.operator },
  Keyword        = { fg = c.violet },
  Exception      = { fg = c.violet },
  PreProc        = { fg = c.violet_light },
  Include        = { link = 'PreProc' },
  Define         = { link = 'PreProc' },
  Macro          = { link = 'PreProc' },
  PreCondit      = { link = 'PreProc' },
  Type           = { fg = c.blue },
  StorageClass   = { fg = c.violet },
  Structure      = { fg = c.blue },
  Typedef        = { fg = c.blue },
  Special        = { fg = c.orange_light },
  SpecialChar    = { fg = c.orange_light },
  Tag            = { fg = c.violet },
  Delimiter      = { fg = c.punct },
  SpecialComment = { fg = c.dim, bold = true },
  Debug          = { fg = c.red },
  Underlined     = { fg = c.blue, underline = true },
  Ignore         = { fg = c.faint },
  Error          = { fg = c.red },
  Todo           = { fg = c.bg, bg = c.orange, bold = true },

  ---------------------------------------------------------------------------
  -- Treesitter (Neovim 0.10 names)
  ---------------------------------------------------------------------------
  ['@variable']                 = { fg = c.fg },
  ['@variable.builtin']         = { fg = c.violet_light, italic = true },
  ['@variable.parameter']       = { fg = c.param },
  ['@variable.member']          = { fg = c.property },
  ['@constant']                 = { link = 'Constant' },
  ['@constant.builtin']         = { fg = c.teal, italic = true },
  ['@module']                   = { fg = c.operator },
  ['@label']                    = { link = 'Label' },

  ['@string']                   = { link = 'String' },
  ['@string.escape']            = { fg = c.orange_light },
  ['@string.regexp']            = { fg = c.orange_light },
  ['@string.special']           = { fg = c.orange_light },
  ['@character']                = { link = 'Character' },
  ['@number']                   = { link = 'Number' },
  ['@boolean']                  = { link = 'Boolean' },
  ['@number.float']             = { link = 'Float' },

  ['@type']                     = { link = 'Type' },
  ['@type.builtin']             = { fg = c.blue, italic = true },
  ['@type.definition']          = { link = 'Typedef' },
  ['@attribute']                = { fg = c.orange_light },
  ['@property']                 = { fg = c.property },

  ['@function']                 = { link = 'Function' },
  ['@function.call']            = { link = 'Function' },
  ['@function.builtin']         = { fg = c.orange_light },
  ['@function.macro']           = { link = 'Macro' },
  ['@function.method']          = { link = 'Function' },
  ['@function.method.call']     = { link = 'Function' },
  ['@constructor']              = { fg = c.blue },

  ['@keyword']                  = { link = 'Keyword' },
  ['@keyword.function']         = { fg = c.violet },
  ['@keyword.return']           = { fg = c.violet, italic = true },
  ['@keyword.operator']         = { fg = c.violet },
  ['@keyword.import']           = { link = 'Include' },
  ['@keyword.conditional']      = { link = 'Conditional' },
  ['@keyword.repeat']           = { link = 'Repeat' },
  ['@keyword.exception']        = { link = 'Exception' },
  ['@keyword.directive']        = { link = 'PreProc' },
  ['@keyword.directive.define'] = { link = 'Define' },

  ['@operator']                 = { link = 'Operator' },
  ['@punctuation']              = { link = 'Delimiter' },
  ['@punctuation.delimiter']    = { link = 'Delimiter' },
  ['@punctuation.bracket']      = { link = 'Delimiter' },
  ['@punctuation.special']      = { fg = c.orange_light },

  ['@comment']                  = { link = 'Comment' },
  ['@comment.todo']             = { link = 'Todo' },
  ['@comment.note']             = { fg = c.bg, bg = c.blue, bold = true },
  ['@comment.warning']          = { fg = c.bg, bg = c.orange, bold = true },
  ['@comment.error']            = { fg = c.bg, bg = c.red, bold = true },

  ['@tag']                      = { fg = c.violet },
  ['@tag.attribute']            = { fg = c.blue },
  ['@tag.delimiter']            = { link = 'Delimiter' },

  ['@markup.heading']           = { fg = c.orange, bold = true },
  ['@markup.strong']            = { bold = true },
  ['@markup.italic']            = { italic = true },
  ['@markup.strikethrough']     = { strikethrough = true },
  ['@markup.underline']         = { underline = true },
  ['@markup.link']              = { fg = c.blue },
  ['@markup.link.url']          = { fg = c.blue, underline = true },
  ['@markup.raw']               = { fg = c.green },
  ['@markup.list']              = { fg = c.violet },
  ['@diff.plus']                = { link = 'Added' },
  ['@diff.minus']               = { link = 'Removed' },
  ['@diff.delta']               = { link = 'Changed' },

  -- Aliases for Neovim 0.9
  ['@field']                    = { link = '@variable.member' },
  ['@parameter']                = { link = '@variable.parameter' },
  ['@namespace']                = { link = '@module' },
  ['@method']                   = { link = 'Function' },
  ['@method.call']              = { link = 'Function' },
  ['@text.uri']                 = { fg = c.blue, underline = true },
  ['@text.literal']             = { fg = c.green },
  ['@text.title']               = { fg = c.orange, bold = true },
  ['@text.todo']                = { link = 'Todo' },

  ---------------------------------------------------------------------------
  -- Diagnostics and LSP
  ---------------------------------------------------------------------------
  DiagnosticError = { fg = c.red },
  DiagnosticWarn  = { fg = c.orange },
  DiagnosticInfo  = { fg = c.blue },
  DiagnosticHint  = { fg = c.teal },
  DiagnosticOk    = { fg = c.green },

  DiagnosticSignError = { fg = c.red },
  DiagnosticSignWarn  = { fg = c.orange },
  DiagnosticSignInfo  = { fg = c.blue },
  DiagnosticSignHint  = { fg = c.teal },

  DiagnosticVirtualTextError = { fg = c.red, bg = c.err_bg },
  DiagnosticVirtualTextWarn  = { fg = c.orange, bg = c.warn_bg },
  DiagnosticVirtualTextInfo  = { fg = c.blue, bg = c.info_bg },
  DiagnosticVirtualTextHint  = { fg = c.teal, bg = c.hint_bg },

  DiagnosticUnderlineError = { sp = c.red, undercurl = true },
  DiagnosticUnderlineWarn  = { sp = c.orange, undercurl = true },
  DiagnosticUnderlineInfo  = { sp = c.blue, undercurl = true },
  DiagnosticUnderlineHint  = { sp = c.teal, undercurl = true },
  DiagnosticDeprecated     = { sp = c.dim, strikethrough = true },

  LspReferenceText  = { bg = c.border },
  LspReferenceRead  = { bg = c.border },
  LspReferenceWrite = { bg = c.border, underline = true },
  LspInlayHint      = { fg = c.dim, bg = c.bg_alt },
  LspCodeLens       = { fg = c.dim },
  LspSignatureActiveParameter = { fg = c.orange, bold = true },

  ---------------------------------------------------------------------------
  -- Plugins that are common enough to be worth covering
  ---------------------------------------------------------------------------
  GitSignsAdd    = { fg = c.green },
  GitSignsChange = { fg = c.blue },
  GitSignsDelete = { fg = c.red },

  TelescopeNormal         = { fg = c.fg, bg = c.bg_alt },
  TelescopeBorder         = { fg = c.overlay, bg = c.bg_alt },
  TelescopePromptNormal   = { fg = c.fg, bg = c.border },
  TelescopePromptBorder   = { fg = c.border, bg = c.border },
  TelescopePromptPrefix   = { fg = c.orange },
  TelescopePromptTitle    = { fg = c.bg, bg = c.orange, bold = true },
  TelescopePreviewTitle   = { fg = c.bg, bg = c.green, bold = true },
  TelescopeResultsTitle   = { fg = c.bg_alt, bg = c.bg_alt },
  TelescopeSelection      = { fg = c.fg, bg = c.border },
  TelescopeSelectionCaret = { fg = c.orange, bg = c.border },
  TelescopeMatching       = { fg = c.orange, bold = true },

  CmpItemAbbr           = { fg = c.fg },
  CmpItemAbbrMatch      = { fg = c.orange, bold = true },
  CmpItemAbbrMatchFuzzy = { fg = c.orange, bold = true },
  CmpItemAbbrDeprecated = { fg = c.dim, strikethrough = true },
  CmpItemKind           = { fg = c.violet },
  CmpItemMenu           = { fg = c.dim },

  IblIndent = { fg = c.guide },
  IblScope  = { fg = c.overlay },
}

for name, spec in pairs(groups) do
  vim.api.nvim_set_hl(0, name, spec)
end

-- Colours for :terminal buffers, the same ones used in the Alacritty config
vim.g.terminal_color_0  = c.bg_alt
vim.g.terminal_color_1  = c.red
vim.g.terminal_color_2  = c.green
vim.g.terminal_color_3  = c.orange
vim.g.terminal_color_4  = c.blue
vim.g.terminal_color_5  = c.violet
vim.g.terminal_color_6  = c.teal
vim.g.terminal_color_7  = c.fg
vim.g.terminal_color_8  = c.overlay
vim.g.terminal_color_9  = c.red_light
vim.g.terminal_color_10 = c.green_light
vim.g.terminal_color_11 = c.orange_light
vim.g.terminal_color_12 = c.blue_light
vim.g.terminal_color_13 = c.violet_light
vim.g.terminal_color_14 = c.teal_light
vim.g.terminal_color_15 = '#efeaf7'
