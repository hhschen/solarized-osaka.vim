vim9script
# Author:       hhschen(H2)
# Name:         solarized-osaka.vim
# Description:  Solarized Osaka (dark) colorscheme written in vim9script
# Based:        craftzdog/solarized-osaka.nvim
# Requires:     Vim 9.0+（Neovim doesn't support Vim9 script）
#
# Use：
#   Copy ~/.vim/colors or $XDG_CONFIG_HOME/vim/colors
#   Add vimrc：
#       syntax on
#       colorscheme solarized-osaka
#
# Options:
#   g:osaka_mode = 'truecolor'
#   g:osaka_mode = '256'
#   g:osaka_mode = '16'
#   g:osaka_transparent = 1
#   g:osaka_italic = 0

highlight clear
if exists('g:syntax_on')
  syntax reset
endif
set background=dark
g:colors_name = 'solarized-osaka'

# ---------------------------------------------------------------------------
# Color Mode
# ---------------------------------------------------------------------------
var mode: string
if exists('g:osaka_mode')
  mode = g:osaka_mode
elseif has('gui_running') || (has('termguicolors') && &termguicolors)
  mode = 'truecolor'
elseif $COLORTERM =~? 'truecolor\|24bit'
  mode = 'truecolor'
elseif str2nr(&t_Co) >= 256 || $TERM =~? '256'
  mode = '256'
else
  mode = '16'
endif

if mode ==# 'truecolor' && has('termguicolors') && !has('gui_running')
  &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  set termguicolors
endif

# Apple Terminal 不支援 SGR 58（底線顏色），會把 ESC[58;2;r;g;bm 拆開誤讀成
# dim + 背景色（例如 red #dc312e → 46 = 青色背景）。清掉 t_8u 就不會送出。
if $TERM_PROGRAM ==# 'Apple_Terminal' && !has('gui_running')
  &t_8u = ''
endif

# ---------------------------------------------------------------------------
# Palatte：[GUI hex, 256 , ANSI 16 ]
# ---------------------------------------------------------------------------
const p: dict<list<any>> = {
  base04:     ['#00141a', 233,  0],
  base03:     ['#002d38', 235,  8],
  base02:     ['#073541', 236,  0],
  base01:     ['#586e74', 242, 10],
  base00:     ['#647a82',  66, 11],
  base0:      ['#9fabad', 248, 12],
  base1:      ['#adb8b8', 249, 14],
  base2:      ['#ede7d4', 254,  7],
  base3:      ['#fdf6e2', 230, 15],
  yellow:     ['#b28600', 136,  3],
  yellow700:  ['#664d00',  94, 10],
  yellow900:  ['#332700', 235,  0],
  orange:     ['#ca4c16', 166,  9],
  orange950:  ['#3c1403',  52,  0],
  red100:     ['#ff9b99', 210, 15],
  red:        ['#dc312e', 124,  1],
  red900:     ['#57100f',  52,  0],
  red950:     ['#380605',  52,  0],
  magenta:    ['#d33682', 125,  5],
  magenta900: ['#541232',  89,  0],
  violet:     ['#6d72c5',  61, 13],
  violet900:  ['#25285b',  60,  0],
  blue:       ['#278bd3',  32,  4],
  blue700:    ['#1b6498',  24,  4],
  blue900:    ['#103956',  24,  0],
  cyan:       ['#2aa298',  37,  6],
  cyan800:    ['#154f51',  23,  0],
  cyan900:    ['#103a3c',  23,  0],
  green:      ['#859900', 100,  2],
  green700:   ['#586600',  58,  2],
  green900:   ['#2c3300',  58,  0],
  none:       ['NONE', 'NONE', 'NONE'],
}

const cidx: number = mode ==# '16' ? 2 : 1
const bgc: string = get(g:, 'osaka_transparent', 0) ? 'none' : 'base04'
const it: string = get(g:, 'osaka_italic', 1) ? 'italic' : 'NONE'

# Hi(group, fg, bg, [attibute, underline])
def Hi(group: string, fg: string, bg: string, attr: string, sp: string = '')
  var cmd = $'highlight {group} guifg={p[fg][0]} guibg={p[bg][0]}'
    .. $' ctermfg={p[fg][cidx]} ctermbg={p[bg][cidx]}'
    .. $' gui={attr} cterm={attr->substitute('undercurl', 'underline', 'g')}'
  if sp != ''
    cmd ..= $' guisp={p[sp][0]}'
  endif
  execute cmd
enddef

# ---------------------------------------------------------------------------
# Interface
# ---------------------------------------------------------------------------
Hi('Normal',         'base0',   bgc,         'NONE')
Hi('NormalNC',       'base00',  bgc,         'NONE')
Hi('NormalFloat',    'base0',   bgc,         'NONE')
Hi('FloatBorder',    'yellow700', bgc,       'NONE')
Hi('Cursor',         'base03',  'base0',      'NONE')
Hi('lCursor',        'base03',  'base00',     'NONE')
Hi('CursorIM',       'base03',  'base0',      'NONE')
Hi('CursorLine',     'none',    'base03',     'NONE')
Hi('CursorColumn',   'none',    'base02',     'NONE')
Hi('ColorColumn',    'none',    'base02',     'NONE')
Hi('LineNr',         'yellow700', bgc,       'NONE')
Hi('CursorLineNr',   'orange',  'none',       'NONE')
Hi('SignColumn',     'base0',   'none',       'NONE')
Hi('FoldColumn',     'base0',   'none',       'NONE')
Hi('Folded',         'base0',   'base02',     'bold')
Hi('VertSplit',      'base00',  'none',       'NONE')
Hi('WinSeparator',   'base02',  'none',       'bold')
Hi('StatusLine',     'base1',   'base03',     'NONE')
Hi('StatusLineNC',   'base0',   'base04',     'NONE')
Hi('StatusLineTerm',   'base1', 'base03',     'NONE')
Hi('StatusLineTermNC', 'base0', 'base04',     'NONE')
Hi('TabLine',        'base0',   'base02',     'NONE')
Hi('TabLineFill',    'base0',   'base02',     'NONE')
Hi('TabLineSel',     'yellow',  bgc,         'NONE')
Hi('Pmenu',          'base0',   'base02',     'NONE')
Hi('PmenuSel',       'base2',   'base01',     'NONE')
Hi('PmenuSbar',      'none',    'base02',     'NONE')
Hi('PmenuThumb',     'none',    'base0',      'NONE')
Hi('WildMenu',       'base02',  'base2',      'NONE')
Hi('Visual',         'none',    'base02',     'NONE')
Hi('VisualNOS',      'none',    'base03',     'reverse')
Hi('Search',         'base04',  'yellow',     'NONE')
Hi('IncSearch',      'base2',   'orange',     'NONE')
Hi('CurSearch',      'base2',   'orange',     'NONE')
Hi('Substitute',     'base04',  'red',        'NONE')
Hi('MatchParen',     'red100',  'red',        'bold')
Hi('QuickFixLine',   'none',    'blue700',    'bold')
Hi('NonText',        'base00',  'none',       'bold')
Hi('EndOfBuffer',    'base01',  'none',       'NONE')
Hi('SpecialKey',     'base00',  'none',       'NONE')
Hi('Whitespace',     'base01',  'none',       'NONE')
Hi('Conceal',        'blue',    'none',       'NONE')
Hi('Directory',      'blue',    'none',       'NONE')
Hi('Title',          'orange',  'none',       'bold')
Hi('ErrorMsg',       'base04',  'red',        'NONE')
Hi('WarningMsg',     'orange',  'none',       'bold')
Hi('ModeMsg',        'blue',    'none',       'NONE')
Hi('MoreMsg',        'blue',    'none',       'NONE')
Hi('MsgArea',        'base01',  'none',       'NONE')
Hi('Question',       'cyan',    'none',       'bold')

# Diff
Hi('DiffAdd',        'none',    'cyan900',    'NONE')
Hi('DiffChange',     'none',    'orange950',  'NONE')
Hi('DiffDelete',     'red',     'red950',     'NONE')
Hi('DiffText',       'none',    'cyan800',    'bold')
Hi('diffAdded',      'green',   'none',       'NONE')
Hi('diffRemoved',    'red',     'none',       'NONE')
Hi('diffChanged',    'yellow',  'none',       'NONE')
Hi('diffOldFile',    'violet',  'none',       'NONE')
Hi('diffNewFile',    'orange',  'none',       'NONE')
Hi('diffFile',       'blue',    'none',       'NONE')
Hi('diffLine',       'base01',  'none',       'NONE')
Hi('diffIndexLine',  'magenta', 'none',       'NONE')

# Spell
Hi('SpellBad',       'none',    'none',       'undercurl', 'red')
Hi('SpellCap',       'none',    'none',       'undercurl', 'violet')
Hi('SpellLocal',     'none',    'none',       'undercurl', 'cyan')
Hi('SpellRare',      'none',    'none',       'undercurl', 'yellow')

# ---------------------------------------------------------------------------
# Parser
# ---------------------------------------------------------------------------
Hi('Comment',        'base01',  'none',       it)
Hi('Constant',       'cyan',    'none',       'NONE')
Hi('String',         'cyan',    'none',       'NONE')
Hi('Character',      'cyan',    'none',       'NONE')
Hi('Number',         'cyan',    'none',       'NONE')
Hi('Boolean',        'cyan',    'none',       'NONE')
Hi('Float',          'cyan',    'none',       'NONE')
Hi('Identifier',     'blue',    'none',       'NONE')
Hi('Function',       'blue',    'none',       'NONE')
Hi('Statement',      'green',   'none',       'NONE')
Hi('Conditional',    'green',   'none',       'NONE')
Hi('Repeat',         'green',   'none',       'NONE')
Hi('Label',          'green',   'none',       'NONE')
Hi('Operator',       'green',   'none',       'NONE')
Hi('Keyword',        'green',   'none',       it)
Hi('Exception',      'green',   'none',       'NONE')
Hi('PreProc',        'red',     'none',       'NONE')
Hi('Include',        'red',     'none',       'NONE')
Hi('Define',         'red',     'none',       'NONE')
Hi('Macro',          'red',     'none',       'NONE')
Hi('PreCondit',      'red',     'none',       'NONE')
Hi('Type',           'yellow',  'none',       'NONE')
Hi('StorageClass',   'yellow',  'none',       'NONE')
Hi('Structure',      'yellow',  'none',       'NONE')
Hi('Typedef',        'yellow',  'none',       'NONE')
Hi('Special',        'orange',  'none',       'NONE')
Hi('SpecialChar',    'orange',  'none',       'NONE')
Hi('Tag',            'orange',  'none',       'NONE')
Hi('Delimiter',      'orange',  'none',       'NONE')
Hi('SpecialComment', 'orange',  'none',       'NONE')
Hi('Debug',          'orange',  'none',       'NONE')
Hi('Underlined',     'violet',  'none',       'underline')
Hi('Ignore',         'none',    'none',       'NONE')
Hi('Error',          'red',     'none',       'bold')
Hi('Todo',           'violet',  'none',       'bold')

# ---------------------------------------------------------------------------
# Plugins
# ---------------------------------------------------------------------------
# yegappan/lsp：預設 virtual text 連到 SpellBad（undercurl + guisp），改成純前景色
Hi('LspDiagVirtualTextError',   'red',    'none', it)
Hi('LspDiagVirtualTextWarning', 'yellow', 'none', it)
Hi('LspDiagVirtualTextInfo',    'blue',   'none', it)
Hi('LspDiagVirtualTextHint',    'cyan',   'none', it)
Hi('LspDiagInlineError',        'none',   'none', 'undercurl', 'red')
Hi('LspDiagInlineWarning',      'none',   'none', 'undercurl', 'yellow')
Hi('LspDiagInlineInfo',         'none',   'none', 'undercurl', 'blue')
Hi('LspDiagInlineHint',         'none',   'none', 'undercurl', 'cyan')
Hi('LspDiagSignErrorText',      'red',    'none', 'bold')
Hi('LspDiagSignWarningText',    'yellow', 'none', 'bold')
Hi('LspDiagSignInfoText',       'blue',   'none', 'bold')
Hi('LspDiagSignHintText',       'cyan',   'none', 'bold')
highlight! link LspDiagLine NONE

# ---------------------------------------------------------------------------
# Enhance some language
# ---------------------------------------------------------------------------
# Markdown
Hi('markdownH1',               'magenta', 'none',     'bold')
Hi('markdownH2',               'violet',  'none',     'bold')
Hi('markdownH3',               'blue',    'none',     'bold')
Hi('markdownHeadingDelimiter', 'orange',  'none',     'bold')
Hi('markdownCode',             'yellow',  'green900', 'NONE')
Hi('markdownCodeBlock',        'yellow',  'green900', 'NONE')
Hi('markdownCodeDelimiter',    'orange',  'none',     'bold')
Hi('markdownLinkText',         'blue',    'none',     'underline')
Hi('markdownUrl',              'violet',  'none',     'underline')
Hi('htmlH1',                   'magenta', 'none',     'bold')
Hi('htmlH2',                   'blue',    'none',     'bold')
# LaTeX
Hi('texStatement',  'green',  'none', 'NONE')
Hi('texCmd',        'green',  'none', 'NONE')
Hi('texMathZone',   'cyan',   'none', 'NONE')
Hi('texMathDelim',  'orange', 'none', 'NONE')
Hi('texSection',    'orange', 'none', 'bold')
# Python
Hi('pythonBuiltin',   'orange', 'none', 'NONE')
Hi('pythonDecorator', 'red',    'none', 'NONE')
Hi('pythonFunction',  'blue',   'none', 'NONE')
# Vim
Hi('vimCommand',   'green', 'none', 'NONE')
Hi('vimFunction',  'blue',  'none', 'NONE')
# Git commit
Hi('gitcommitSummary',  'base1', 'none', 'bold')
Hi('gitcommitOverflow', 'red',   'none', 'NONE')

# :terminal  ANSI
if mode ==# 'truecolor'
  g:terminal_ansi_colors = ['base02', 'red', 'green', 'yellow', 'blue', 'magenta', 'cyan', 'base2',
    'base03', 'orange', 'base01', 'base00', 'base0', 'violet', 'base1', 'base3']
    ->mapnew((_, v) => p[v][0])
endif
