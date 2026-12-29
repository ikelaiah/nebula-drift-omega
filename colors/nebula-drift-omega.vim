" ============================================================
"  nebula-drift-omega.vim — Nebula Drift: Omega
"  A Cosmic Vim Colour Scheme
"  by Iwan Kelaiah & Claude, in the spirit of C.S. Lewis & Dr. Seuss
" ============================================================
"
"  Installation:
"    Plugin manager (vim-plug):
"         Plug 'ikelaiah/nebula-drift-omega'
"    Manual:
"         Copy this file to ~/.vim/colors/ (or ~\vimfiles\colors\ on Windows)
"    Then add to your .vimrc:
"         set termguicolors
"         colorscheme nebula-drift-omega
"
"  Supports: SQL, Python, JS, TS, PHP, HTML, CSS, SCSS/SASS, Lua,
"            C, C++, Java, Rust, Go, Bash/Shell, PowerShell,
"            YAML, JSON, INI, LISP, Scheme, Racket,
"            Markdown, Pascal/Delphi, Vimscript
" ============================================================

let s:light = get(g:, 'nebula_drift_omega_style', 'dark') ==# 'light'
let &background = s:light ? 'light' : 'dark'
highlight clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "nebula-drift-omega"

" ============================================================
"  HIGHLIGHT HELPERS
" ============================================================

function! s:hi(group, fg, bg, attr) abort
  if a:attr ==# 'undercurl'
    execute 'highlight ' . a:group . ' guifg=NONE guibg=NONE guisp=' . a:fg
          \ . ' gui=undercurl cterm=underline'
  else
    execute 'highlight ' . a:group . ' guifg=' . a:fg . ' guibg=' . a:bg
          \ . ' gui=' . a:attr . ' cterm=' . a:attr
  endif
endfunction

function! s:clear_heuristics() abort
  if !exists('b:nebula_heuristics')
    return
  endif
  unlet b:nebula_heuristics
  for group in ['Call', 'Var', 'Symbol', 'KeywordGuard']
    execute 'silent! syntax clear NebulaHeuristic' . group
  endfor
endfunction

function! s:stop_heuristics() abort
  autocmd! nebula_drift_omega_heuristics
  " Clear visible buffers now. Hidden buffers are cleaned on their next entry.
  for win in getwininfo()
    if getbufvar(win.bufnr, 'nebula_heuristics', 0)
      call win_execute(win.winid, 'call ' . expand('<SID>') . 'clear_heuristics()')
    endif
  endfor
  for buf in getbufinfo({'bufloaded': 1})
    if getbufvar(buf.bufnr, 'nebula_heuristics', 0)
      execute 'autocmd nebula_drift_omega_heuristics BufEnter <buffer=' . buf.bufnr
            \ . '> ++once call ' . expand('<SID>') . 'clear_heuristics()'
    endif
  endfor
endfunction

function! s:apply_nebula_heuristics() abort
  call s:clear_heuristics()
  if !get(g:, 'nebula_drift_omega_heuristic_syntax', 0)
        \ || index(['c', 'cpp', 'java', 'javascript', 'typescript'], &l:syntax) < 0
    return
  endif
  let b:nebula_heuristics = 1

  " Symbols: make punctuation visible even when language syntax is sparse.
  syntax match NebulaHeuristicSymbol display /[(){}\[\],.;]/

  " Variables: common assignment/initialization targets.
  syntax match NebulaHeuristicVar display /\<\h\w*\>\ze\s*\%([+\-*/%&|^]\)\?=[=>]\@!/

  " Function calls: generic and member-style invocations.
  syntax match NebulaHeuristicCall display /\%(\.\|->\|::\)\s*\zs\h\w*\ze\s*(/
  syntax match NebulaHeuristicCall display /\<\h\w*\>\ze\s*(/

  " Guard control-flow keywords from call-style matching.
  syntax keyword NebulaHeuristicKeywordGuard if else for while switch case return sizeof catch try throw do new delete
endfunction

" ============================================================
"  PALETTES
" ============================================================

if s:light
  " The Stellar Dawn
  let s:selection = "#416f80"
  let s:bg0     = "#fff8eb"
  let s:bg1     = "#f5eddf"
  let s:bg2     = "#eee4d2"
  let s:bg3     = "#d6e3df"
  let s:bg4     = "#c1d6d1"
  let s:bgMenu = "#c7dfdb"
  let s:bg5     = "#adc7c2"
  let s:fg0     = "#152b30"
  let s:fg1     = "#394b49"
  let s:fg2     = "#6e6253"
  let s:fg3     = "#887b68"
  let s:amber0  = "#854510"
  let s:amber1  = "#864d00"
  let s:jade0   = "#216344"
  let s:jade1   = "#006454"
  let s:teal0   = "#245e78"
  let s:teal1   = "#006477"
  let s:sienna0 = "#964224"
  let s:sienna1 = "#963a13"
  let s:var0    = "#2e5078"
  let s:olive0  = "#56631a"
  let s:olive1  = "#596000"
  let s:rose0   = "#aa343a"
  let s:rose1   = "#a52632"
  let s:gold0   = "#865200"
else
  " The Omega Void
  let s:selection = "#416f80"
  let s:bg0     = "#0c1a1e"
  let s:bg1     = "#112228"
  let s:bg2     = "#162c32"
  let s:bg3     = "#1c3640"
  let s:bg4     = "#244048"
  let s:bgMenu = "#244048"
  let s:bg5     = "#2c4c58"

  let s:fg0     = "#eedcb8"
  let s:fg1     = "#c8b898"
  let s:fg2     = "#958875"
  let s:fg3     = "#786f61"

  let s:amber0  = "#d48820"
  let s:amber1  = "#e8a838"
  let s:jade0   = "#5aaa88"
  let s:jade1   = "#48977d"
  let s:teal0   = "#4898a8"
  let s:teal1   = "#6ab8c8"
  let s:sienna0 = "#ca7040"
  let s:sienna1 = "#d07848"
  let s:var0    = "#a8c8e0"  " blue-white starlight — variables & identifiers
  let s:olive0  = "#82934b"
  let s:olive1  = "#909858"
  let s:rose0   = "#d37161"
  let s:rose1   = "#e07868"
  let s:gold0   = "#c89840"

endif

" Increase contrast without changing the default palettes or popup surfaces.
if get(g:, 'nebula_drift_omega_high_contrast', 0)
  let s:bg0      = s:light ? '#ffffff' : '#050e11'
  let s:fg0      = s:light ? '#071b20' : '#fff8e6'
  let s:fg1      = s:light ? '#203637' : '#e5d4b3'
  let s:fg2      = s:light ? '#524738' : '#b9ab94'
  let s:fg3      = s:light ? '#675b48' : '#968c7d'
  let s:amber0   = s:light ? '#6e3200' : '#f3ab4c'
  let s:amber1   = s:light ? '#693900' : '#ffd06b'
  let s:jade0    = s:light ? '#154b33' : '#80d6a9'
  let s:jade1    = s:light ? '#004b40' : '#68c9ac'
  let s:teal0    = s:light ? '#134666' : '#7fc2d2'
  let s:teal1    = s:light ? '#004e5e' : '#96dfef'
  let s:sienna0  = s:light ? '#792c14' : '#f3966d'
  let s:sienna1  = s:light ? '#742707' : '#f5a676'
  let s:var0     = s:light ? '#17395b' : '#c5dffb'
  let s:olive0   = s:light ? '#424b11' : '#bbc972'
  let s:olive1   = s:light ? '#464b00' : '#c6d685'
  let s:rose0    = s:light ? '#871d28' : '#ff9382'
  let s:rose1    = s:light ? '#831621' : '#ffaa98'
  let s:gold0    = s:light ? '#683d00' : '#ffce6d'
endif

  " Keep explicit popup, selection and cursor backgrounds for readability.
  let s:canvas = get(g:, 'nebula_drift_omega_transparent', 0) ? 'NONE' : s:bg0

  " ── Editor Chrome ──────────────────────────────────────────
  call s:hi("Normal",        s:fg0,     s:canvas,    "NONE")
  call s:hi("NormalFloat",   s:fg0,     s:bg2,    "NONE")
  call s:hi("NormalNC",      s:fg1,     s:canvas,    "NONE")
  call s:hi("CursorLine",    "NONE",    s:bg1,    "NONE")
  call s:hi("CursorColumn",  "NONE",    s:bg1,    "NONE")
  call s:hi("CursorLineNr",  s:amber1,  s:bg1,    "bold")
  call s:hi("LineNr",        s:fg3,     "NONE",   "NONE")
  call s:hi("SignColumn",    s:fg3,     s:canvas,    "NONE")
  call s:hi("ColorColumn",   "NONE",    s:bg2,    "NONE")
  call s:hi("FoldColumn",    s:fg3,     s:canvas,    "NONE")
  call s:hi("Folded",        s:fg1,     s:bg2,    "italic")
  call s:hi("VertSplit",     s:bg4,     "NONE",   "NONE")
  call s:hi("WinSeparator",  s:bg4,     "NONE",   "NONE")
  call s:hi("EndOfBuffer",   s:bg3,     "NONE",   "NONE")
  call s:hi("Conceal",       s:fg3,     "NONE",   "NONE")

  " ── Selection & Search ─────────────────────────────────────
  call s:hi("Visual",        "#fff8eb", s:selection,    "NONE")
  call s:hi("VisualNOS",     "#fff8eb", s:selection,    "NONE")
  call s:hi("Search",        s:bg0,     s:amber1, "bold")
  call s:hi("IncSearch",     s:bg0,     s:teal1,  "bold")
  call s:hi("CurSearch",     s:bg0,     s:rose1,  "bold")
  call s:hi("Substitute",    s:bg0,     s:rose0,  "bold")
  call s:hi("MatchParen",    s:amber1,  s:bg4,    "bold")

  " ── Status Bar & UI ────────────────────────────────────────
  call s:hi("StatusLine",    s:fg0,     s:bg3,    "NONE")
  call s:hi("StatusLineNC",  s:fg1,     s:bg2,    "NONE")
  call s:hi("TabLine",       s:fg1,     s:bg2,    "NONE")
  call s:hi("TabLineFill",   "NONE",    s:bg1,    "NONE")
  call s:hi("TabLineSel",    s:fg0,     s:canvas,    "bold")
  call s:hi("WildMenu",      s:bg0,     s:amber0, "bold")
  call s:hi("Pmenu",         s:fg1,     s:bg2,    "NONE")
  call s:hi("PmenuSel",      s:fg0,     s:bgMenu,    "bold")
  call s:hi("PmenuSbar",     "NONE",    s:bg3,    "NONE")
  call s:hi("PmenuThumb",    "NONE",    s:fg3,    "NONE")

  " ── Messages ───────────────────────────────────────────────
  call s:hi("ModeMsg",       s:jade0,   "NONE",   "bold")
  call s:hi("MoreMsg",       s:jade0,   "NONE",   "bold")
  call s:hi("Question",      s:teal1,   "NONE",   "bold")
  call s:hi("ErrorMsg",      s:rose1,   "NONE",   "bold")
  call s:hi("WarningMsg",    s:gold0,   "NONE",   "bold")
  call s:hi("Directory",     s:teal0,   "NONE",   "bold")
  call s:hi("Title",         s:amber1,  "NONE",   "bold")

  " ── Spelling ───────────────────────────────────────────────
  call s:hi("SpellBad",      s:rose1,   "NONE",   "undercurl")
  call s:hi("SpellCap",      s:gold0,   "NONE",   "undercurl")
  call s:hi("SpellRare",     s:teal1,   "NONE",   "undercurl")
  call s:hi("SpellLocal",    s:jade0,   "NONE",   "undercurl")

  " ── Diff ───────────────────────────────────────────────────
  call s:hi("DiffAdd",       s:jade0,   s:bg1,    "NONE")
  call s:hi("DiffChange",    s:amber0,  s:bg1,    "NONE")
  call s:hi("DiffDelete",    s:rose0,   s:bg1,    "NONE")
  call s:hi("DiffText",      s:teal1,   s:bg2,    "bold")
  call s:hi("Added",         s:jade0,   "NONE",   "NONE")
  call s:hi("Changed",       s:amber0,  "NONE",   "NONE")
  call s:hi("Removed",       s:rose0,   "NONE",   "NONE")

  " ── Core Syntax ────────────────────────────────────────────
  call s:hi("NebulaVariable", s:var0, "NONE", "NONE")
  call s:hi("NebulaFunction", s:teal1, "NONE", "NONE")
  call s:hi("NebulaType", s:jade1, "NONE", "NONE")
  call s:hi("NebulaOperator", s:sienna0, "NONE", "NONE")
  call s:hi("NebulaConstant", s:olive0, "NONE", "NONE")
  call s:hi("NebulaString", s:jade0, "NONE", "NONE")
  call s:hi("NebulaMember", s:teal0, "NONE", "NONE")
  call s:hi("NebulaDecorator", s:amber0, "NONE", "italic")
  call s:hi("NebulaParameter", s:var0, "NONE", "italic")
  call s:hi("Comment",       s:fg2,     "NONE",   "italic")
  highlight! link Constant NebulaConstant
  highlight! link String NebulaString
  highlight! link Character NebulaString
  highlight! link Number NebulaConstant
  highlight! link Float NebulaConstant
  call s:hi("Boolean",       s:olive1,  "NONE",   "bold")
  highlight! link Identifier NebulaVariable
  highlight! link Function NebulaFunction
  call s:hi("Statement",     s:amber1,  "NONE",   "bold")
  call s:hi("Conditional",   s:amber1,  "NONE",   "bold")
  call s:hi("Repeat",        s:amber1,  "NONE",   "bold")
  call s:hi("Label",         s:amber0,  "NONE",   "bold")
  highlight! link Operator NebulaOperator
  call s:hi("Keyword",       s:amber1,  "NONE",   "bold")
  call s:hi("Exception",     s:rose0,   "NONE",   "bold")
  call s:hi("PreProc",       s:sienna1, "NONE",   "NONE")
  call s:hi("Include",       s:teal0,   "NONE",   "NONE")
  call s:hi("Define",        s:jade1,   "NONE",   "NONE")
  call s:hi("Macro",         s:sienna1, "NONE",   "NONE")
  call s:hi("PreCondit",     s:sienna1, "NONE",   "NONE")
  highlight! link Type NebulaType
  call s:hi("StorageClass",  s:jade1,   "NONE",   "bold")
  highlight! link Structure NebulaType
  call s:hi("Typedef",       s:jade1,   "NONE",   "italic")
  call s:hi("Special",       s:sienna1, "NONE",   "NONE")
  call s:hi("SpecialChar",   s:sienna1, "NONE",   "NONE")
  call s:hi("Tag",           s:amber0,  "NONE",   "NONE")
  call s:hi("Delimiter",     s:sienna1, "NONE",   "NONE")
  call s:hi("SpecialComment",s:fg2,     "NONE",   "bold,italic")
  call s:hi("Debug",         s:rose0,   "NONE",   "NONE")
  call s:hi("Underlined",    s:teal0,   "NONE",   "underline")
  call s:hi("Ignore",        s:fg3,     "NONE",   "NONE")
  call s:hi("Error",         s:rose1,   "NONE",   "bold,underline")
  call s:hi("Todo",          s:amber1,  s:bg2,    "bold,italic")

  " ── SQL ────────────────────────────────────────────────────
  call s:hi("sqlKeyword",     s:amber1,  "NONE",  "bold")
  call s:hi("sqlStatement",   s:amber1,  "NONE",  "bold")
  call s:hi("sqlSpecial",     s:jade0,   "NONE",  "NONE")
  highlight! link sqlType NebulaType
  highlight! link sqlString NebulaString
  highlight! link sqlNumber NebulaConstant
  call s:hi("sqlComment",     s:fg2,     "NONE",  "italic")
  highlight! link sqlOperator NebulaOperator
  highlight! link sqlVariable NebulaVariable
  highlight! link sqlFunction NebulaFunction

  " ── Python ─────────────────────────────────────────────────
  call s:hi("pythonStatement",     s:amber1,  "NONE", "bold")
  call s:hi("pythonBuiltin",       s:teal0,   "NONE", "NONE")
  highlight! link pythonFunction NebulaFunction
  call s:hi("pythonDecorator",     s:sienna1, "NONE", "italic")
  highlight! link pythonDecoratorName NebulaDecorator
  call s:hi("pythonClass",         s:jade1,   "NONE", "bold")
  call s:hi("pythonImport",        s:amber1,  "NONE", "bold")
  call s:hi("pythonException",     s:rose0,   "NONE", "bold")
  call s:hi("pythonSelf",          s:sienna1, "NONE", "italic")
  call s:hi("pythonDot",           s:fg2,     "NONE", "NONE")
  highlight! link pythonString NebulaString
  highlight! link pythonNumber NebulaConstant
  call s:hi("pythonBoolean",       s:olive1,  "NONE", "bold")
  call s:hi("pythonNone",          s:olive1,  "NONE", "bold")
  highlight! link pythonOperator NebulaOperator
  call s:hi("pythonComment",       s:fg2,     "NONE", "italic")
  call s:hi("pythonTodo",          s:amber1,  s:bg2,  "bold,italic")
  call s:hi("pythonStrFormat",     s:sienna1, "NONE", "NONE")
  highlight! link pythonFString NebulaString

  " ── JavaScript ─────────────────────────────────────────────
  highlight! link javaScriptFunction NebulaFunction
  highlight! link javaScriptIdentifier NebulaVariable
  highlight! link javaScriptOperator NebulaOperator
  call s:hi("javaScriptMember",      s:teal1,   "NONE", "NONE")
  highlight! link javaScriptType NebulaType
  call s:hi("javaScriptNull",        s:olive1,  "NONE", "bold")
  highlight! link javaScriptNumber NebulaConstant
  call s:hi("javaScriptRegexpString",s:sienna1, "NONE", "NONE")
  call s:hi("javaScriptTemplateVar", s:sienna1, "NONE", "NONE")
  call s:hi("javaScriptBraces",      s:sienna1, "NONE", "NONE")
  call s:hi("javaScriptParens",      s:sienna1, "NONE", "NONE")
  call s:hi("jsArrowFunction",       s:sienna0, "NONE", "bold")
  call s:hi("jsClassKeyword",        s:amber1,  "NONE", "bold")
  call s:hi("jsExtendsKeyword",      s:amber0,  "NONE", "bold")
  call s:hi("jsExportDefault",       s:amber1,  "NONE", "bold")
  call s:hi("jsTemplateBraces",      s:sienna1, "NONE", "bold")
  call s:hi("jsObjectKey",           s:teal0,   "NONE", "NONE")
  highlight! link jsFuncCall NebulaFunction
  highlight! link jsFuncName NebulaFunction
  highlight! link jsVariableDef NebulaVariable
  highlight! link jsOperator NebulaOperator
  call s:hi("jsThis",                s:sienna1, "NONE", "italic")
  call s:hi("jsImport",              s:amber1,  "NONE", "bold")
  call s:hi("jsFrom",                s:amber0,  "NONE", "bold")
  call s:hi("jsModuleKeyword",       s:amber1,  "NONE", "bold")
  call s:hi("jsFuncArgs",            s:fg1,     "NONE", "italic")

  " Alternate JS syntax group spellings used by some runtime/plugins.
  highlight! link javascriptFunction NebulaFunction
  highlight! link javascriptIdentifier NebulaVariable
  highlight! link javascriptOperator NebulaOperator
  call s:hi("javascriptMember",      s:teal1,   "NONE", "NONE")
  call s:hi("javascriptBraces",      s:sienna1, "NONE", "NONE")
  call s:hi("javascriptParens",      s:sienna1, "NONE", "NONE")

  " ── PHP ────────────────────────────────────────────────────
  call s:hi("phpKeyword",        s:amber1,  "NONE", "bold")
  call s:hi("phpVarSelector",    s:sienna1, "NONE", "NONE")
  highlight! link phpIdentifier NebulaVariable
  highlight! link phpFunctions NebulaFunction
  call s:hi("phpClasses",        s:jade1,   "NONE", "bold")
  call s:hi("phpClass",          s:jade1,   "NONE", "bold")
  highlight! link phpType NebulaType
  call s:hi("phpStructure",      s:jade1,   "NONE", "bold")
  call s:hi("phpException",      s:rose0,   "NONE", "bold")
  call s:hi("phpBoolean",        s:olive1,  "NONE", "bold")
  highlight! link phpNumber NebulaConstant
  highlight! link phpStringSingle NebulaString
  highlight! link phpStringDouble NebulaString
  highlight! link phpOperator NebulaOperator
  call s:hi("phpMemberSelector", s:fg2,     "NONE", "NONE")
  call s:hi("phpComment",        s:fg2,     "NONE", "italic")
  call s:hi("phpDocComment",     s:fg2,     "NONE", "italic")
  call s:hi("phpNullValue",      s:olive1,  "NONE", "bold")
  call s:hi("phpSuperGlobal",    s:sienna1, "NONE", "italic")

  " ── HTML ────────────────────────────────────────────────────
  call s:hi("htmlTag",            s:jade1,   "NONE", "NONE")
  call s:hi("htmlEndTag",         s:jade1,   "NONE", "NONE")
  call s:hi("htmlTagName",        s:teal0,   "NONE", "bold")
  call s:hi("htmlSpecialTagName", s:amber1,  "NONE", "bold")
  call s:hi("htmlArg",            s:amber0,  "NONE", "NONE")
  highlight! link htmlString NebulaString
  call s:hi("htmlValue",          s:jade0,   "NONE", "NONE")
  call s:hi("htmlComment",        s:fg2,     "NONE", "italic")
  call s:hi("htmlCommentPart",    s:fg2,     "NONE", "italic")
  call s:hi("htmlSpecialChar",    s:sienna1, "NONE", "NONE")
  call s:hi("htmlLink",           s:teal1,   "NONE", "underline")
  call s:hi("htmlTitle",          s:amber1,  "NONE", "bold")
  call s:hi("htmlH1",             s:amber1,  "NONE", "bold")
  call s:hi("htmlH2",             s:amber0,  "NONE", "bold")
  call s:hi("htmlH3",             s:jade0,   "NONE", "bold")

  " ── CSS ────────────────────────────────────────────────────
  call s:hi("cssTagName",         s:teal0,   "NONE", "NONE")
  call s:hi("cssClassName",       s:amber0,  "NONE", "NONE")
  call s:hi("cssClassNameDot",    s:fg2,     "NONE", "NONE")
  call s:hi("cssIdentifier",      s:sienna1, "NONE", "NONE")
  call s:hi("cssProp",            s:jade0,   "NONE", "NONE")
  call s:hi("cssAttr",            s:fg0,     "NONE", "NONE")
  call s:hi("cssColor",           s:olive0,  "NONE", "NONE")
  call s:hi("cssValueLength",     s:olive0,  "NONE", "NONE")
  highlight! link cssValueNumber NebulaConstant
  highlight! link cssFunction NebulaFunction
  highlight! link cssFunctionName NebulaFunction
  call s:hi("cssUnit",            s:sienna1, "NONE", "NONE")
  call s:hi("cssComment",         s:fg2,     "NONE", "italic")
  call s:hi("cssImportant",       s:rose0,   "NONE", "bold")
  call s:hi("cssPseudoClass",     s:amber0,  "NONE", "italic")
  call s:hi("cssPseudoClassId",   s:amber0,  "NONE", "italic")
  call s:hi("cssAtRule",          s:amber1,  "NONE", "bold")
  call s:hi("cssAtKeyword",       s:amber1,  "NONE", "bold")

  " ── JSON ────────────────────────────────────────────────────
  call s:hi("jsonKeyword",        s:teal0,   "NONE", "NONE")
  highlight! link jsonString NebulaString
  highlight! link jsonNumber NebulaConstant
  call s:hi("jsonBoolean",        s:olive1,  "NONE", "bold")
  call s:hi("jsonNull",           s:olive1,  "NONE", "bold")
  call s:hi("jsonBraces",         s:fg1,     "NONE", "NONE")
  call s:hi("jsonComment",        s:fg2,     "NONE", "italic")

  " ── INI / Config ────────────────────────────────────────────
  call s:hi("dosiniHeader",       s:amber1,  "NONE", "bold")
  call s:hi("dosiniLabel",        s:teal0,   "NONE", "NONE")
  call s:hi("dosiniValue",        s:jade0,   "NONE", "NONE")
  highlight! link dosiniNumber NebulaConstant
  call s:hi("dosiniComment",      s:fg2,     "NONE", "italic")

  " ── Markdown ────────────────────────────────────────────────
  call s:hi("markdownH1",                s:amber1,  "NONE", "bold")
  call s:hi("markdownH2",                s:amber0,  "NONE", "bold")
  call s:hi("markdownH3",                s:jade0,   "NONE", "bold")
  call s:hi("markdownH4",                s:teal0,   "NONE", "bold")
  call s:hi("markdownH5",                s:fg0,     "NONE", "bold")
  call s:hi("markdownH6",                s:fg1,     "NONE", "bold")
  call s:hi("markdownRule",              s:fg3,     "NONE", "NONE")
  call s:hi("markdownBold",              s:amber0,  "NONE", "bold")
  call s:hi("markdownItalic",            s:amber0,  "NONE", "italic")
  call s:hi("markdownBoldItalic",        s:amber0,  "NONE", "bold,italic")
  call s:hi("markdownCode",              s:jade0,   s:bg1,  "NONE")
  call s:hi("markdownCodeBlock",         s:jade0,   s:bg1,  "NONE")
  call s:hi("markdownCodeDelimiter",     s:sienna1, "NONE", "NONE")
  call s:hi("markdownListMarker",        s:amber0,  "NONE", "bold")
  call s:hi("markdownOrderedListMarker", s:amber0,  "NONE", "bold")
  call s:hi("markdownLink",              s:teal1,   "NONE", "underline")
  call s:hi("markdownUrl",               s:jade0,   "NONE", "underline")
  call s:hi("markdownLinkText",          s:teal0,   "NONE", "NONE")
  call s:hi("markdownBlockquote",        s:fg2,     "NONE", "italic")

  " ── Pascal ──────────────────────────────────────────────────
  call s:hi("pascalKeyword",    s:amber1,  "NONE", "bold")
  call s:hi("pascalStatement",  s:amber1,  "NONE", "bold")
  highlight! link pascalType NebulaType
  highlight! link pascalString NebulaString
  highlight! link pascalNumber NebulaConstant
  highlight! link pascalFloat NebulaConstant
  call s:hi("pascalBoolean",    s:olive1,  "NONE", "bold")
  highlight! link pascalIdentifier NebulaVariable
  highlight! link pascalVariable NebulaVariable
  highlight! link pascalParam NebulaParameter
  highlight! link pascalOperator NebulaOperator
  highlight! link pascalFunction NebulaFunction
  call s:hi("pascalPredefined", s:teal0,   "NONE", "NONE")
  call s:hi("pascalComment",    s:fg2,     "NONE", "italic")
  call s:hi("pascalTodo",       s:amber1,  s:bg2,  "bold,italic")
  call s:hi("pascalLabel",      s:sienna1, "NONE", "NONE")

  " ── Vimscript ───────────────────────────────────────────────
  " Core commands & statements
  call s:hi("vimCommand",        s:amber1,  "NONE", "bold")
  call s:hi("vimStatement",      s:amber1,  "NONE", "bold")
  call s:hi("vimLet",            s:amber1,  "NONE", "bold")
  call s:hi("vimSet",            s:amber1,  "NONE", "bold")
  call s:hi("vimSetEqual",       s:sienna0, "NONE", "NONE")
  call s:hi("vimNotFunc",        s:amber1,  "NONE", "bold")
  call s:hi("vimKeyword",        s:amber1,  "NONE", "bold")
  call s:hi("vimMap",            s:amber0,  "NONE", "bold")
  call s:hi("vimMapModKey",      s:sienna1, "NONE", "bold")
  call s:hi("vimMapLhs",         s:jade0,   "NONE", "NONE")
  call s:hi("vimMapRhs",         s:fg0,     "NONE", "NONE")
  call s:hi("vimUnmap",          s:rose0,   "NONE", "bold")
  call s:hi("vimAugroupKey",     s:amber1,  "NONE", "bold")
  call s:hi("vimAutoCmd",        s:amber0,  "NONE", "NONE")
  call s:hi("vimAutoEvent",      s:teal1,   "NONE", "NONE")
  call s:hi("vimAutoCmdSpace",   s:fg2,     "NONE", "NONE")
  call s:hi("vimAutoCmdSfxList", s:jade0,   "NONE", "NONE")

  " Functions
  call s:hi("vimFunction",       s:teal1,   "NONE", "bold")
  highlight! link vimUserFunc NebulaFunction
  call s:hi("vimFuncName",       s:teal1,   "NONE", "bold")
  highlight! link vimFuncVar NebulaVariable
  call s:hi("vimFuncSID",        s:sienna1, "NONE", "NONE")
  call s:hi("vimFuncBody",       s:fg0,     "NONE", "NONE")
  call s:hi("vimEndfunction",    s:amber1,  "NONE", "bold")
  call s:hi("vimFuncKey",        s:amber1,  "NONE", "bold")
  call s:hi("vimBuiltinFunc",    s:teal0,   "NONE", "NONE")
  highlight! link vimFunc NebulaFunction
  call s:hi("vimCallParen",      s:fg1,     "NONE", "NONE")

  " Variables & scope
  highlight! link vimVar NebulaVariable
  call s:hi("vimScriptFuncName", s:teal1,   "NONE", "bold")
  highlight! link vimEnvVar NebulaVariable
  call s:hi("vimRegister",       s:sienna1, "NONE", "NONE")

  " Options
  call s:hi("vimOption",         s:jade1,   "NONE", "NONE")
  call s:hi("vimSetMod",         s:amber0,  "NONE", "NONE")

  " Highlight groups
  call s:hi("vimGroup",          s:teal0,   "NONE", "bold")
  call s:hi("vimHiGroup",        s:teal0,   "NONE", "NONE")
  call s:hi("vimHiAttrib",       s:amber0,  "NONE", "NONE")
  call s:hi("vimHiGuiFgBg",      s:olive0,  "NONE", "NONE")
  call s:hi("vimHiGui",          s:jade0,   "NONE", "NONE")
  call s:hi("vimHiGuiFont",      s:jade0,   "NONE", "NONE")
  call s:hi("vimHiTerm",         s:jade1,   "NONE", "NONE")
  call s:hi("vimHiTermcap",      s:jade1,   "NONE", "NONE")
  call s:hi("vimHiCtermFgBg",    s:olive0,  "NONE", "NONE")
  call s:hi("vimHiCterm",        s:olive0,  "NONE", "NONE")
  call s:hi("vimHiKeyList",      s:amber0,  "NONE", "NONE")
  call s:hi("vimHiBang",         s:rose0,   "NONE", "bold")
  call s:hi("vimHighlight",      s:amber1,  "NONE", "bold")

  " Strings & numbers
  highlight! link vimString NebulaString
  highlight! link vimStringCont NebulaString
  highlight! link vimNumber NebulaConstant
  highlight! link vimFloat NebulaConstant

  " Operators & syntax
  call s:hi("vimOper",           s:sienna0, "NONE", "NONE")
  call s:hi("vimOperParen",      s:sienna0, "NONE", "NONE")
  call s:hi("vimSep",            s:fg2,     "NONE", "NONE")
  call s:hi("vimParenSep",       s:fg2,     "NONE", "NONE")
  call s:hi("vimBracket",        s:fg1,     "NONE", "NONE")
  call s:hi("vimNotation",       s:sienna1, "NONE", "bold")
  call s:hi("vimContinue",       s:fg2,     "NONE", "NONE")
  call s:hi("vimIsCommand",      s:amber0,  "NONE", "NONE")

  " Comments
  call s:hi("vimComment",        s:fg2,     "NONE", "italic")
  call s:hi("vimCommentString",  s:fg2,     "NONE", "italic")
  call s:hi("vimCommentTitle",   s:amber0,  "NONE", "bold,italic")
  call s:hi("vimLineComment",    s:fg2,     "NONE", "italic")

  " Control flow
  call s:hi("vimCondHL",         s:amber1,  "NONE", "bold")
  call s:hi("vimElseif",         s:amber1,  "NONE", "bold")
  call s:hi("vimFor",            s:amber1,  "NONE", "bold")
  call s:hi("vimWhile",          s:amber1,  "NONE", "bold")
  call s:hi("vimReturn",         s:amber1,  "NONE", "bold")
  call s:hi("vimExecute",        s:amber0,  "NONE", "NONE")
  call s:hi("vimEcho",           s:amber0,  "NONE", "NONE")
  call s:hi("vimEchoHL",         s:amber0,  "NONE", "NONE")

  " Special
  call s:hi("vimTodo",           s:amber1,  s:bg2,  "bold,italic")
  call s:hi("vimError",          s:rose1,   "NONE", "bold")
  call s:hi("vimSubst",          s:teal0,   "NONE", "NONE")
  call s:hi("vimSubst1",         s:teal0,   "NONE", "NONE")
  call s:hi("vimSubstRange",     s:jade0,   "NONE", "NONE")
  call s:hi("vimSubstRep",       s:jade0,   "NONE", "NONE")
  call s:hi("vimCollection",     s:sienna1, "NONE", "NONE")
  call s:hi("vimPatSepR",        s:sienna1, "NONE", "NONE")
  call s:hi("vimPatSep",         s:sienna1, "NONE", "NONE")

  " ── Diagnostics (LSP / ALE / CoC) ───────────────────────────
  call s:hi("DiagnosticError",             s:rose1,   "NONE", "NONE")
  call s:hi("DiagnosticWarn",              s:gold0,   "NONE", "NONE")
  call s:hi("DiagnosticInfo",              s:teal1,   "NONE", "NONE")
  call s:hi("DiagnosticHint",              s:jade0,   "NONE", "NONE")
  call s:hi("DiagnosticUnderlineError",    s:rose1,   "NONE", "undercurl")
  call s:hi("DiagnosticUnderlineWarn",     s:gold0,   "NONE", "undercurl")
  call s:hi("DiagnosticUnderlineInfo",     s:teal1,   "NONE", "undercurl")
  call s:hi("DiagnosticUnderlineHint",     s:jade0,   "NONE", "undercurl")
  call s:hi("DiagnosticVirtualTextError",  s:rose1,   "NONE", "italic")
  call s:hi("DiagnosticVirtualTextWarn",   s:gold0,   "NONE", "italic")
  call s:hi("DiagnosticVirtualTextInfo",   s:teal1,   "NONE", "italic")
  call s:hi("DiagnosticVirtualTextHint",   s:jade0,   "NONE", "italic")

  " ── Git Signs ───────────────────────────────────────────────
  " Gitsigns and mini.diff share the built-in diff foreground colours.
  highlight! link GitSignsAdd Added
  highlight! link GitSignsChange Changed
  highlight! link GitSignsDelete Removed
  highlight! link GitSignsTopdelete Removed
  highlight! link GitSignsChangedelete Changed
  highlight! link GitSignsUntracked Added
  highlight! link MiniDiffSignAdd Added
  highlight! link MiniDiffSignChange Changed
  highlight! link MiniDiffSignDelete Removed
  highlight! link MiniDiffOverAdd DiffAdd
  highlight! link MiniDiffOverChange DiffText
  highlight! link MiniDiffOverDelete DiffDelete

  call s:hi("MiniStatuslineModeNormal",  s:bg0, s:teal1,   "bold")
  call s:hi("MiniStatuslineModeInsert",  s:bg0, s:jade0,   "bold")
  call s:hi("MiniStatuslineModeVisual",  s:bg0, s:amber1,  "bold")
  call s:hi("MiniStatuslineModeReplace", s:bg0, s:rose1,   "bold")
  call s:hi("MiniStatuslineModeCommand", s:bg0, s:sienna1, "bold")
  highlight! link MiniStatuslineModeOther IncSearch
  highlight! link MiniStatuslineFilename StatusLine
  highlight! link MiniStatuslineInactive StatusLineNC

  call s:hi("GitGutterAdd",          s:jade0,   s:bg0, "NONE")
  call s:hi("GitGutterChange",       s:amber0,  s:bg0, "NONE")
  call s:hi("GitGutterDelete",       s:rose0,   s:bg0, "NONE")
  call s:hi("GitGutterChangeDelete", s:sienna1, s:bg0, "NONE")


  " Floating windows and completion menus
  call s:hi("FloatBorder", s:teal1, s:bg2, "NONE")
  call s:hi("FloatTitle", s:amber1, s:bg2, "bold")
  highlight! link FloatFooter FloatBorder
  " Keep auxiliary text legible on both normal and selected popup rows.
  call s:hi("PmenuKind", s:light ? "#005241" : "#76c2a0", "NONE", "NONE")
  call s:hi("PmenuExtra", s:fg1, "NONE", "italic")
  highlight! link PmenuKindSel PmenuSel
  highlight! link PmenuExtraSel PmenuSel
  call s:hi("PmenuMatch", s:amber1, s:bg2, "bold")
  highlight! link PmenuMatchSel PmenuSel

  " Signify
  highlight! link SignifySignAdd Added
  highlight! link SignifySignChange Changed
  highlight! link SignifySignDelete Removed
  highlight! link SignifySignDeleteFirstLine Removed
  highlight! link SignifySignChangeDelete Changed
  highlight! link SignifyLineAdd DiffAdd
  highlight! link SignifyLineChange DiffChange
  highlight! link SignifyLineDelete DiffDelete
  highlight! link SignifyLineDeleteFirstLine DiffDelete
  highlight! link SignifyLineChangeDelete DiffChange

  " File explorers
  for s:tree in ['NeoTree', 'NvimTree']
    for [s:suffix, s:target] in items({
          \ 'Normal': 'Normal', 'NormalNC': 'NormalNC', 'WinSeparator': 'WinSeparator',
          \ 'CursorLine': 'CursorLine', 'GitUntracked': 'Added', 'GitDeleted': 'Removed',
          \ 'GitIgnored': 'Comment', 'GitRenamed': 'Changed', 'GitConflict': 'DiagnosticError'})
      execute 'highlight! link ' . s:tree . s:suffix . ' ' . s:target
    endfor
  endfor
  highlight! link NeoTreeDirectoryName Directory
  highlight! link NeoTreeDirectoryIcon Directory
  highlight! link NeoTreeRootName Title
  highlight! link NeoTreeGitAdded Added
  highlight! link NeoTreeGitModified Changed
  highlight! link NeoTreeFileNameOpened NebulaFunction
  highlight! link NeoTreeIndentMarker Comment
  highlight! link NeoTreeFloatBorder FloatBorder
  highlight! link NeoTreeSymbolicLink Underlined
  highlight! link NvimTreeFolderName Directory
  highlight! link NvimTreeFolderIcon Directory
  highlight! link NvimTreeOpenedFolderName NebulaFunction
  highlight! link NvimTreeRootFolder Title
  highlight! link NvimTreeGitNew Added
  highlight! link NvimTreeGitNewIcon Added
  highlight! link NvimTreeGitDirtyIcon Changed
  highlight! link NvimTreeGitStagedIcon Added
  highlight! link NvimTreeGitMergeIcon DiagnosticError
  highlight! link NvimTreeGitIgnoredIcon Comment
  highlight! link NvimTreeGitDeletedIcon Removed
  highlight! link NvimTreeGitRenamedIcon Changed
  highlight! link NvimTreeGitDirty Changed
  highlight! link NvimTreeGitStaged Added
  highlight! link NvimTreeGitMerge DiagnosticError
  highlight! link NvimTreeIndentMarker Comment
  highlight! link NvimTreeSymlink Underlined

  " which-key
  highlight! link WhichKeyNormal NormalFloat
  highlight! link WhichKeyBorder FloatBorder
  highlight! link WhichKeyTitle FloatTitle
  highlight! link WhichKey Keyword
  highlight! link WhichKeyGroup NebulaFunction
  highlight! link WhichKeyDesc NebulaVariable
  highlight! link WhichKeySeparator Comment
  highlight! link WhichKeyValue NebulaString

  " nvim-cmp and blink.cmp
  call s:hi("CmpItemAbbr", s:fg0, "NONE", "NONE")
  call s:hi("CmpItemAbbrDeprecated", s:fg1, "NONE", "strikethrough")
  call s:hi("CmpItemAbbrMatch", s:amber1, "NONE", "bold")
  highlight! link CmpItemAbbrMatchFuzzy CmpItemAbbrMatch
  highlight! link CmpItemMenu PmenuExtra
  highlight! link CmpItemKind PmenuKind
  highlight! link BlinkCmpMenu Pmenu
  highlight! link BlinkCmpMenuBorder FloatBorder
  highlight! link BlinkCmpMenuSelection PmenuSel
  highlight! link BlinkCmpLabel CmpItemAbbr
  highlight! link BlinkCmpLabelMatch CmpItemAbbrMatch
  highlight! link BlinkCmpLabelDeprecated CmpItemAbbrDeprecated
  highlight! link BlinkCmpLabelDetail PmenuExtra
  highlight! link BlinkCmpLabelDescription PmenuExtra
  highlight! link BlinkCmpKind CmpItemKind
  highlight! link BlinkCmpSource PmenuExtra
  highlight! link BlinkCmpGhostText Comment
  highlight! link BlinkCmpDoc NormalFloat
  highlight! link BlinkCmpDocBorder FloatBorder
  highlight! link BlinkCmpSignatureHelp NormalFloat
  highlight! link BlinkCmpSignatureHelpBorder FloatBorder
  for [s:kind, s:target] in items({
        \ 'Function': 'NebulaFunction', 'Method': 'NebulaFunction', 'Constructor': 'NebulaFunction',
        \ 'Variable': 'NebulaVariable', 'Field': 'PmenuKind', 'Property': 'PmenuKind',
        \ 'Class': 'PmenuKind', 'Interface': 'PmenuKind', 'Struct': 'PmenuKind',
        \ 'Keyword': 'Keyword', 'Constant': 'PmenuKind', 'Snippet': 'PmenuExtra',
        \ 'File': 'PmenuKind', 'Folder': 'PmenuKind', 'Operator': 'PmenuExtra'})
    execute 'highlight! link CmpItemKind' . s:kind . ' ' . s:target
    execute 'highlight! link BlinkCmpKind' . s:kind . ' ' . s:target
  endfor

  " ── Telescope ───────────────────────────────────────────────
  call s:hi("TelescopeNormal",        s:fg0,    s:bg1,  "NONE")
  call s:hi("TelescopeBorder",        s:jade1,  s:bg1,  "NONE")
  call s:hi("TelescopePromptBorder",  s:amber1, s:bg1,  "NONE")
  call s:hi("TelescopeResultsBorder", s:jade1,  s:bg1,  "NONE")
  call s:hi("TelescopePreviewBorder", s:teal0,  s:bg1,  "NONE")
  call s:hi("TelescopeSelection",     s:fg0,    s:bg3,  "bold")
  call s:hi("TelescopeMatching",      s:amber1, "NONE", "bold")
  call s:hi("TelescopePromptPrefix",  s:amber0, "NONE", "bold")

  " ── NERDTree / Netrw ────────────────────────────────────────
  call s:hi("NERDTreeDir",      s:teal0,  "NONE", "NONE")
  call s:hi("NERDTreeDirSlash", s:fg3,    "NONE", "NONE")
  call s:hi("NERDTreeFile",     s:fg1,    "NONE", "NONE")
  call s:hi("NERDTreeExecFile", s:jade0,  "NONE", "bold")
  call s:hi("NERDTreeOpenable", s:amber0, "NONE", "NONE")
  call s:hi("NERDTreeClosable", s:amber0, "NONE", "NONE")
  call s:hi("netrwDir",         s:teal0,  "NONE", "bold")
  call s:hi("netrwExe",         s:jade0,  "NONE", "bold")
  call s:hi("netrwSymLink",     s:teal1,  "NONE", "NONE")
  call s:hi("netrwLink",        s:jade0,  "NONE", "underline")

  " ── C ───────────────────────────────────────────────────────
  call s:hi("cStatement",        s:amber1,  "NONE", "bold")
  call s:hi("cLabel",            s:amber0,  "NONE", "bold")
  call s:hi("cConditional",      s:amber1,  "NONE", "bold")
  call s:hi("cRepeat",           s:amber1,  "NONE", "bold")
  call s:hi("cTodo",             s:amber1,  s:bg2,  "bold,italic")
  call s:hi("cSpecial",          s:sienna1, "NONE", "NONE")
  call s:hi("cFormat",           s:sienna1, "NONE", "NONE")
  highlight! link cString NebulaString
  highlight! link cCppString NebulaString
  highlight! link cCharacter NebulaString
  call s:hi("cSpecialCharacter", s:sienna1, "NONE", "NONE")
  highlight! link cNumber NebulaConstant
  highlight! link cFloat NebulaConstant
  call s:hi("cOctal",            s:olive0,  "NONE", "NONE")
  call s:hi("cOctalZero",        s:olive1,  "NONE", "bold")
  highlight! link cType NebulaType
  call s:hi("cStorageClass",     s:jade1,   "NONE", "bold")
  highlight! link cStructure NebulaType
  call s:hi("cTypedef",          s:jade1,   "NONE", "italic")
  highlight! link cIdentifier NebulaVariable
  highlight! link cVariable NebulaVariable
  highlight! link cFunction NebulaFunction
  highlight! link cFunctionCall NebulaFunction
  highlight! link cOperator NebulaOperator
  call s:hi("cInclude",          s:teal0,   "NONE", "NONE")
  call s:hi("cPreCondit",        s:amber0,  "NONE", "NONE")
  call s:hi("cDefine",           s:amber0,  "NONE", "bold")
  call s:hi("cPreProc",          s:sienna1, "NONE", "NONE")
  call s:hi("cComment",          s:fg2,     "NONE", "italic")
  call s:hi("cCommentL",         s:fg2,     "NONE", "italic")
  call s:hi("cPointer",          s:sienna1, "NONE", "NONE")
  call s:hi("cErrInParen",       s:rose1,   "NONE", "bold")
  call s:hi("cErrInBracket",     s:rose1,   "NONE", "bold")

  " ── C++ ─────────────────────────────────────────────────────
  call s:hi("cppStatement",      s:amber1,  "NONE", "bold")
  call s:hi("cppAccess",         s:amber1,  "NONE", "bold")
  highlight! link cppType NebulaType
  call s:hi("cppExceptions",     s:rose0,   "NONE", "bold")
  highlight! link cppOperator NebulaOperator
  call s:hi("cppCast",           s:teal0,   "NONE", "bold")
  call s:hi("cppStorageClass",   s:jade1,   "NONE", "bold")
  highlight! link cppStructure NebulaType
  call s:hi("cppBoolean",        s:olive1,  "NONE", "bold")
  highlight! link cppNumber NebulaConstant
  highlight! link cppString NebulaString
  highlight! link cppRawString NebulaString
  call s:hi("cppNamespace",      s:teal1,   "NONE", "bold")
  call s:hi("cppTemplate",       s:teal0,   "NONE", "NONE")
  call s:hi("cppTemplateArg",    s:jade1,   "NONE", "NONE")
  highlight! link cppIdentifier NebulaVariable
  highlight! link cppVariable NebulaVariable
  highlight! link cppFunction NebulaFunction
  highlight! link cppFunctionName NebulaFunction
  highlight! link cppFunctionCall NebulaFunction
  highlight! link cppMember NebulaMember
  call s:hi("cppMinMax",         s:sienna0, "NONE", "NONE")
  call s:hi("cppModifier",       s:amber0,  "NONE", "NONE")
  call s:hi("cppConstant",       s:olive1,  "NONE", "bold")
  call s:hi("cppSTLnamespace",   s:teal1,   "NONE", "italic")
  highlight! link cppSTLtype NebulaType
  highlight! link cppSTLfunction NebulaFunction
  call s:hi("cppSTLconstant",    s:olive1,  "NONE", "bold")
  call s:hi("cppSTLexception",   s:rose0,   "NONE", "NONE")
  call s:hi("cppSTLiterator",    s:teal0,   "NONE", "italic")
  call s:hi("cppNullPtr",        s:olive1,  "NONE", "bold")
  call s:hi("cppLambda",         s:sienna1, "NONE", "NONE")

  " ── Java ────────────────────────────────────────────────────
  call s:hi("javaStatement",       s:amber1,  "NONE", "bold")
  call s:hi("javaExternal",        s:amber1,  "NONE", "bold")
  call s:hi("javaAnnotation",      s:sienna1, "NONE", "italic")
  call s:hi("javaClassDecl",       s:amber1,  "NONE", "bold")
  call s:hi("javaScopeDecl",       s:amber1,  "NONE", "bold")
  call s:hi("javaStorageClass",    s:jade1,   "NONE", "bold")
  highlight! link javaType NebulaType
  call s:hi("javaTypedef",         s:jade1,   "NONE", "italic")
  highlight! link javaOperator NebulaOperator
  call s:hi("javaBoolean",         s:olive1,  "NONE", "bold")
  highlight! link javaNumber NebulaConstant
  highlight! link javaFloat NebulaConstant
  highlight! link javaString NebulaString
  highlight! link javaCharacter NebulaString
  call s:hi("javaSpecialChar",     s:sienna1, "NONE", "NONE")
  call s:hi("javaComment",         s:fg2,     "NONE", "italic")
  call s:hi("javaDocComment",      s:fg2,     "NONE", "italic")
  call s:hi("javaDocTags",         s:amber0,  "NONE", "bold,italic")
  call s:hi("javaDocParam",        s:teal0,   "NONE", "italic")
  call s:hi("javaLineComment",     s:fg2,     "NONE", "italic")
  call s:hi("javaException",       s:rose0,   "NONE", "bold")
  call s:hi("javaMethodDecl",      s:teal1,   "NONE", "bold")
  highlight! link javaFuncDef NebulaFunction
  call s:hi("javaLambdaDef",       s:sienna0, "NONE", "bold")
  call s:hi("javaConstant",        s:olive1,  "NONE", "bold")
  call s:hi("javaNull",            s:olive1,  "NONE", "bold")
  call s:hi("javaAssert",          s:rose0,   "NONE", "bold")
  call s:hi("javaLabel",           s:amber0,  "NONE", "bold")
  call s:hi("javaTodo",            s:amber1,  s:bg2,  "bold,italic")
  call s:hi("javaBraces",          s:fg1,     "NONE", "NONE")
  call s:hi("javaParen",           s:sienna1, "NONE", "NONE")
  call s:hi("javaParen1",          s:sienna1, "NONE", "NONE")
  call s:hi("javaParen2",          s:sienna1, "NONE", "NONE")

  " ── Rust ────────────────────────────────────────────────────
  call s:hi("rustKeyword",         s:amber1,  "NONE", "bold")
  call s:hi("rustConditional",     s:amber1,  "NONE", "bold")
  call s:hi("rustRepeat",          s:amber1,  "NONE", "bold")
  call s:hi("rustTypedef",         s:jade1,   "NONE", "italic")
  highlight! link rustStructure NebulaType
  call s:hi("rustModPath",         s:teal0,   "NONE", "NONE")
  call s:hi("rustModPathSep",      s:fg2,     "NONE", "NONE")
  call s:hi("rustSelf",            s:sienna1, "NONE", "italic")
  call s:hi("rustSuper",           s:sienna1, "NONE", "italic")
  call s:hi("rustLifetime",        s:gold0,   "NONE", "italic")
  call s:hi("rustLabel",           s:gold0,   "NONE", "italic")
  call s:hi("rustMacro",           s:teal1,   "NONE", "bold")
  call s:hi("rustMacroVariable",   s:sienna1, "NONE", "NONE")
  call s:hi("rustPanic",           s:rose1,   "NONE", "bold")
  call s:hi("rustTrait",           s:teal0,   "NONE", "bold")
  call s:hi("rustDeriveTrait",     s:teal0,   "NONE", "italic")
  call s:hi("rustEnum",            s:jade1,   "NONE", "bold")
  call s:hi("rustEnumVariant",     s:jade0,   "NONE", "NONE")
  highlight! link rustString NebulaString
  highlight! link rustCharacter NebulaString
  highlight! link rustNumber NebulaConstant
  highlight! link rustFloat NebulaConstant
  call s:hi("rustBoolean",         s:olive1,  "NONE", "bold")
  highlight! link rustOperator NebulaOperator
  call s:hi("rustArrowCharacter",  s:sienna0, "NONE", "bold")
  call s:hi("rustFatArrow",        s:sienna0, "NONE", "bold")
  call s:hi("rustQuestionMark",    s:rose0,   "NONE", "bold")
  call s:hi("rustComment",         s:fg2,     "NONE", "italic")
  call s:hi("rustCommentLine",     s:fg2,     "NONE", "italic")
  call s:hi("rustCommentLineDoc",  s:fg2,     "NONE", "italic")
  call s:hi("rustCommentBlock",    s:fg2,     "NONE", "italic")
  call s:hi("rustAttribute",       s:sienna1, "NONE", "italic")
  call s:hi("rustDerive",          s:sienna1, "NONE", "italic")
  call s:hi("rustStorage",         s:jade1,   "NONE", "bold")
  highlight! link rustType NebulaType
  call s:hi("rustSigil",           s:sienna1, "NONE", "bold")
  call s:hi("rustEscape",          s:sienna1, "NONE", "NONE")
  call s:hi("rustTodo",            s:amber1,  s:bg2,  "bold,italic")
  highlight! link rustFuncName NebulaFunction
  highlight! link rustFuncCall NebulaFunction
  call s:hi("rustExternCrate",     s:amber1,  "NONE", "bold")
  call s:hi("rustUnsafeKeyword",   s:rose0,   "NONE", "bold,italic")
  call s:hi("rustImplKeyword",     s:amber1,  "NONE", "bold")
  call s:hi("rustWhere",           s:amber0,  "NONE", "NONE")
  call s:hi("rustClosure",         s:sienna0, "NONE", "NONE")
  call s:hi("rustPubScope",        s:amber0,  "NONE", "NONE")

  " ── Go ──────────────────────────────────────────────────────
  call s:hi("goStatement",         s:amber1,  "NONE", "bold")
  call s:hi("goConditional",       s:amber1,  "NONE", "bold")
  call s:hi("goRepeat",            s:amber1,  "NONE", "bold")
  call s:hi("goLabel",             s:amber0,  "NONE", "bold")
  call s:hi("goKeyword",           s:amber1,  "NONE", "bold")
  call s:hi("goPackage",           s:amber1,  "NONE", "bold")
  call s:hi("goImport",            s:teal0,   "NONE", "NONE")
  call s:hi("goVarKeyword",         s:amber0,  "NONE", "bold")
  call s:hi("goConst",             s:amber0,  "NONE", "bold")
  highlight! link goType NebulaType
  call s:hi("goSignedInts",        s:jade1,   "NONE", "NONE")
  call s:hi("goUnsignedInts",      s:jade1,   "NONE", "NONE")
  call s:hi("goFloats",            s:jade1,   "NONE", "NONE")
  highlight! link goTypeName NebulaType
  call s:hi("goTypeDecl",          s:jade1,   "NONE", "bold")
  call s:hi("goReceiverType",      s:jade1,   "NONE", "italic")
  highlight! link goFunctionCall NebulaFunction
  highlight! link goMethodCall NebulaFunction
  call s:hi("goBuiltins",          s:teal0,   "NONE", "NONE")
  highlight! link goString NebulaString
  highlight! link goRawString NebulaString
  highlight! link goCharacter NebulaString
  highlight! link goNumber NebulaConstant
  highlight! link goFloat NebulaConstant
  call s:hi("goBoolean",           s:olive1,  "NONE", "bold")
  highlight! link goOperator NebulaOperator
  call s:hi("goPointerOperator",   s:sienna1, "NONE", "bold")
  call s:hi("goInterface",         s:teal0,   "NONE", "bold")
  call s:hi("goStruct",            s:jade1,   "NONE", "bold")
  call s:hi("goDeclaration",       s:amber1,  "NONE", "bold")
  highlight! link goDeclType NebulaType
  call s:hi("goComment",           s:fg2,     "NONE", "italic")
  call s:hi("goTodo",              s:amber1,  s:bg2,  "bold,italic")
  call s:hi("goFormatSpecifier",   s:sienna1, "NONE", "NONE")
  call s:hi("goNil",               s:olive1,  "NONE", "bold")
  call s:hi("goConstants",         s:olive1,  "NONE", "bold")
  call s:hi("goErrorType",         s:rose0,   "NONE", "NONE")
  call s:hi("goSpaceError",        s:rose1,   s:bg2,  "bold")

  " ── YAML ────────────────────────────────────────────────────
  call s:hi("yamlKey",             s:amber1,  "NONE", "bold")
  call s:hi("yamlAnchor",          s:sienna1, "NONE", "bold")
  call s:hi("yamlAlias",           s:sienna0, "NONE", "italic")
  call s:hi("yamlDocumentStart",   s:fg2,     "NONE", "bold")
  call s:hi("yamlDocumentEnd",     s:fg2,     "NONE", "bold")
  call s:hi("yamlDirective",       s:amber0,  "NONE", "NONE")
  call s:hi("yamlNodeTag",         s:teal0,   "NONE", "italic")
  highlight! link yamlString NebulaString
  call s:hi("yamlPlainScalar",     s:fg0,     "NONE", "NONE")
  highlight! link yamlInteger NebulaConstant
  highlight! link yamlFloat NebulaConstant
  call s:hi("yamlBool",            s:olive1,  "NONE", "bold")
  call s:hi("yamlNull",            s:olive1,  "NONE", "bold")
  call s:hi("yamlComment",         s:fg2,     "NONE", "italic")
  call s:hi("yamlBlockMappingKey", s:amber1,  "NONE", "bold")
  call s:hi("yamlFlowMappingKey",  s:amber0,  "NONE", "NONE")
  highlight! link yamlFlowString NebulaString
  call s:hi("yamlFlowStringDelim", s:jade1,   "NONE", "NONE")
  call s:hi("yamlBlockScalar",     s:jade0,   "NONE", "NONE")
  call s:hi("yamlBlockScalarHeader", s:sienna1, "NONE", "NONE")
  call s:hi("yamlKeyValueDelimiter", s:sienna0, "NONE", "NONE")
  call s:hi("yamlConstant",        s:olive1,  "NONE", "bold")
  call s:hi("yamlBlockCollectionItemStart", s:sienna0, "NONE", "NONE")

  " ── LISP ────────────────────────────────────────────────────
  call s:hi("lispKey",             s:amber1,  "NONE", "bold")
  call s:hi("lispAtom",            s:jade0,   "NONE", "NONE")
  call s:hi("lispAtomList",        s:jade0,   "NONE", "NONE")
  call s:hi("lispAtomMark",        s:sienna1, "NONE", "bold")
  call s:hi("lispList",            s:fg0,     "NONE", "NONE")
  call s:hi("lispFunc",            s:teal1,   "NONE", "bold")
  highlight! link lispVar NebulaVariable
  highlight! link lispString NebulaString
  highlight! link lispNumber NebulaConstant
  highlight! link lispFloat NebulaConstant
  call s:hi("lispSpecial",         s:sienna1, "NONE", "NONE")
  call s:hi("lispSpecialForm",     s:amber1,  "NONE", "bold")
  highlight! link lispOperator NebulaOperator
  call s:hi("lispBarSymbol",       s:sienna0, "NONE", "NONE")
  call s:hi("lispComment",         s:fg2,     "NONE", "italic")
  call s:hi("lispParen",           s:fg2,     "NONE", "NONE")
  call s:hi("lispSexp",            s:fg1,     "NONE", "NONE")
  call s:hi("lispTodo",            s:amber1,  s:bg2,  "bold,italic")
  call s:hi("lispDecl",            s:amber0,  "NONE", "bold")
  call s:hi("lispSymbol",          s:teal0,   "NONE", "NONE")
  call s:hi("lispNil",             s:olive1,  "NONE", "bold")
  call s:hi("lispBooleanSymbol",   s:olive1,  "NONE", "bold")

  " ── Scheme ──────────────────────────────────────────────────
  call s:hi("schemeKeyword",       s:amber1,  "NONE", "bold")
  call s:hi("schemeSyntax",        s:amber1,  "NONE", "bold")
  call s:hi("schemeFunc",          s:teal1,   "NONE", "bold")
  call s:hi("schemeDefine",        s:amber0,  "NONE", "bold")
  call s:hi("schemeLet",           s:amber0,  "NONE", "bold")
  call s:hi("schemeIf",            s:amber1,  "NONE", "bold")
  call s:hi("schemeCond",          s:amber1,  "NONE", "bold")
  call s:hi("schemeAnd",           s:amber1,  "NONE", "bold")
  call s:hi("schemeOr",            s:amber1,  "NONE", "bold")
  highlight! link schemeIdentifier NebulaVariable
  highlight! link schemeVariable NebulaVariable
  highlight! link schemeOperator NebulaOperator
  highlight! link schemeString NebulaString
  highlight! link schemeCharacter NebulaString
  highlight! link schemeNumber NebulaConstant
  highlight! link schemeFloat NebulaConstant
  call s:hi("schemeBoolean",       s:olive1,  "NONE", "bold")
  call s:hi("schemeSymbol",        s:teal0,   "NONE", "NONE")
  call s:hi("schemeParen",         s:fg2,     "NONE", "NONE")
  call s:hi("schemeVector",        s:sienna1, "NONE", "NONE")
  call s:hi("schemePair",          s:fg1,     "NONE", "NONE")
  call s:hi("schemeComment",       s:fg2,     "NONE", "italic")
  call s:hi("schemeMultilineComment", s:fg2,  "NONE", "italic")
  call s:hi("schemeTodo",          s:amber1,  s:bg2,  "bold,italic")
  call s:hi("schemeError",         s:rose1,   "NONE", "bold")
  call s:hi("schemeQuote",         s:sienna0, "NONE", "NONE")
  call s:hi("schemeQuoted",        s:sienna1, "NONE", "NONE")
  call s:hi("schemeLambda",        s:teal0,   "NONE", "bold")
  call s:hi("schemeSpecialSyntax", s:amber0,  "NONE", "italic")

  " ── Popular Plugins ─────────────────────────────────────────
  " vim-fugitive
  call s:hi("fugitiveHash",          s:teal1,  "NONE", "NONE")
  call s:hi("fugitiveStagedSection", s:jade0,  "NONE", "bold")
  call s:hi("fugitiveUnstagedSection",s:gold0, "NONE", "bold")
  call s:hi("fugitiveUntrackedSection",s:fg2,  "NONE", "italic")
  call s:hi("fugitiveHeader",        s:amber1, "NONE", "bold")
  call s:hi("fugitiveSymbolicRef",   s:teal0,  "NONE", "bold")
  call s:hi("fugitiveCount",         s:olive0, "NONE", "NONE")

  " CoC
  call s:hi("CocErrorSign",          s:rose1,  "NONE", "bold")
  call s:hi("CocWarningSign",        s:gold0,  "NONE", "bold")
  call s:hi("CocInfoSign",           s:teal1,  "NONE", "NONE")
  call s:hi("CocHintSign",           s:jade0,  "NONE", "NONE")
  call s:hi("CocErrorHighlight",     s:rose1,  "NONE", "undercurl")
  call s:hi("CocWarningHighlight",   s:gold0,  "NONE", "undercurl")
  call s:hi("CocInfoHighlight",      s:teal1,  "NONE", "undercurl")
  call s:hi("CocHintHighlight",      s:jade0,  "NONE", "undercurl")
  call s:hi("CocSelectedText",       s:amber1, "NONE", "bold")
  call s:hi("CocMenuSel",            s:fg0,    s:bg4,  "bold")
  call s:hi("CocFloating",           s:fg0,    s:bg2,  "NONE")

  " fzf
  call s:hi("fzf1",                  s:amber1, s:bg3,  "bold")
  call s:hi("fzf2",                  s:teal1,  s:bg3,  "NONE")
  call s:hi("fzf3",                  s:fg2,    s:bg3,  "NONE")

  " vim-indent-guides
  call s:hi("IndentGuidesOdd",       "NONE",   s:bg1,  "NONE")
  call s:hi("IndentGuidesEven",      "NONE",   s:bg2,  "NONE")

  " vim-illuminate
  call s:hi("illuminatedWord",       "NONE",   s:bg3,  "NONE")
  call s:hi("illuminatedCurWord",    "NONE",   s:bg4,  "bold")


  " ── TypeScript ──────────────────────────────────────────────
  " (Extends JS — adds type-specific groups)
  call s:hi("typescriptKeyword",          s:amber1,  "NONE", "bold")
  highlight! link typescriptOperator NebulaOperator
  highlight! link typescriptIdentifier NebulaVariable
  highlight! link typescriptVariable NebulaVariable
  highlight! link typescriptVariableDeclaration NebulaVariable
  highlight! link typescriptType NebulaType
  highlight! link typescriptTypeBracket NebulaType
  highlight! link typescriptTypeAnnotation NebulaType
  highlight! link typescriptTypeReference NebulaType
  call s:hi("typescriptTypeCast",         s:jade1,   "NONE", "italic")
  call s:hi("typescriptTypeParameter",    s:jade1,   "NONE", "italic")
  call s:hi("typescriptInterfaceName",    s:teal0,   "NONE", "bold")
  call s:hi("typescriptInterface",        s:amber1,  "NONE", "bold")
  call s:hi("typescriptEnum",             s:amber1,  "NONE", "bold")
  call s:hi("typescriptEnumKeyword",      s:amber1,  "NONE", "bold")
  call s:hi("typescriptClassName",        s:jade1,   "NONE", "bold")
  call s:hi("typescriptClassKeyword",     s:amber1,  "NONE", "bold")
  call s:hi("typescriptClassHeritage",    s:jade1,   "NONE", "italic")
  call s:hi("typescriptExport",           s:amber1,  "NONE", "bold")
  call s:hi("typescriptImport",           s:amber1,  "NONE", "bold")
  highlight! link typescriptFuncName NebulaFunction
  highlight! link typescriptFuncType NebulaType
  call s:hi("typescriptArrowFunc",        s:sienna0, "NONE", "bold")
  highlight! link typescriptArrowFuncArg NebulaParameter
  call s:hi("typescriptMember",           s:teal1,   "NONE", "NONE")
  call s:hi("typescriptAccessibilityModifier", s:amber0, "NONE", "bold")
  call s:hi("typescriptReadonlyModifier", s:amber0,  "NONE", "bold")
  call s:hi("typescriptDecorator",        s:sienna1, "NONE", "italic")
  highlight! link typescriptString NebulaString
  call s:hi("typescriptTemplate",         s:jade0,   "NONE", "NONE")
  highlight! link typescriptStringS NebulaString
  highlight! link typescriptNumber NebulaConstant
  call s:hi("typescriptBoolean",          s:olive1,  "NONE", "bold")
  call s:hi("typescriptNull",             s:olive1,  "NONE", "bold")
  call s:hi("typescriptUndefined",        s:olive1,  "NONE", "bold")
  call s:hi("typescriptComment",          s:fg2,     "NONE", "italic")
  call s:hi("typescriptLineComment",      s:fg2,     "NONE", "italic")
  highlight! link typescriptFuncCall NebulaFunction
  call s:hi("typescriptProp",             s:teal0,   "NONE", "NONE")
  call s:hi("typescriptObjectLabel",      s:teal0,   "NONE", "NONE")
  highlight! link typescriptParameter NebulaParameter
  call s:hi("typescriptException",        s:rose0,   "NONE", "bold")
  call s:hi("typescriptTodo",             s:amber1,  s:bg2,  "bold,italic")

  " ── Bash / Shell ────────────────────────────────────────────
  call s:hi("shStatement",        s:amber1,  "NONE", "bold")
  call s:hi("shConditional",      s:amber1,  "NONE", "bold")
  call s:hi("shRepeat",           s:amber1,  "NONE", "bold")
  call s:hi("shLoop",             s:amber1,  "NONE", "bold")
  call s:hi("shFunction",         s:teal1,   "NONE", "bold")
  call s:hi("shFunctionKey",      s:teal1,   "NONE", "bold")
  highlight! link shFunctionOne NebulaFunction
  highlight! link shVariable NebulaVariable
  call s:hi("shSetList",          s:var0,    "NONE", "NONE")
  call s:hi("shDerefSimple",      s:var0,    "NONE", "NONE")
  call s:hi("shDerefVar",         s:var0,    "NONE", "bold")
  call s:hi("shDerefSpecial",     s:sienna1, "NONE", "bold")
  call s:hi("shDerefOff",         s:sienna1, "NONE", "NONE")
  highlight! link shOperator NebulaOperator
  call s:hi("shParen",            s:fg1,     "NONE", "NONE")
  call s:hi("shArithmetic",       s:sienna0, "NONE", "NONE")
  highlight! link shString NebulaString
  call s:hi("shSingleQuote",      s:jade0,   "NONE", "NONE")
  call s:hi("shDoubleQuote",      s:jade0,   "NONE", "NONE")
  call s:hi("shStringSpecial",    s:sienna1, "NONE", "NONE")
  highlight! link shNumber NebulaConstant
  call s:hi("shComment",          s:fg2,     "NONE", "italic")
  call s:hi("shTodo",             s:amber1,  s:bg2,  "bold,italic")
  call s:hi("shExpr",             s:fg0,     "NONE", "NONE")
  call s:hi("shTestOpr",          s:sienna0, "NONE", "NONE")
  call s:hi("shTestPattern",      s:jade0,   "NONE", "NONE")
  call s:hi("shCmdSubRegion",     s:teal0,   "NONE", "NONE")
  call s:hi("shCommandSub",       s:teal0,   "NONE", "NONE")
  call s:hi("shHereDoc",          s:jade0,   "NONE", "NONE")
  call s:hi("shHereDocDelim",     s:amber0,  "NONE", "bold")
  call s:hi("shPipe",             s:sienna0, "NONE", "bold")
  call s:hi("shRange",            s:sienna0, "NONE", "NONE")
  call s:hi("shOption",           s:teal0,   "NONE", "NONE")
  call s:hi("shSpecial",          s:sienna1, "NONE", "NONE")
  call s:hi("shAlias",            s:teal1,   "NONE", "NONE")
  call s:hi("shCaseIn",           s:amber1,  "NONE", "bold")
  call s:hi("shCaseCommandSub",   s:teal0,   "NONE", "NONE")
  call s:hi("shCaseLabel",        s:jade0,   "NONE", "NONE")
  call s:hi("shCaseSingleQuote",  s:jade0,   "NONE", "NONE")
  call s:hi("shCaseDoubleQuote",  s:jade0,   "NONE", "NONE")
  call s:hi("bashStatement",      s:amber1,  "NONE", "bold")
  call s:hi("bashAdminStatement", s:rose0,   "NONE", "bold")

  " ── PowerShell ──────────────────────────────────────────────
  call s:hi("ps1Keyword",         s:amber1,  "NONE", "bold")
  call s:hi("ps1Statement",       s:amber1,  "NONE", "bold")
  call s:hi("ps1Conditional",     s:amber1,  "NONE", "bold")
  call s:hi("ps1Repeat",          s:amber1,  "NONE", "bold")
  highlight! link ps1Variable NebulaVariable
  call s:hi("ps1Boolean",         s:olive1,  "NONE", "bold")
  highlight! link ps1Number NebulaConstant
  highlight! link ps1String NebulaString
  call s:hi("ps1StringDelimiter", s:jade1,   "NONE", "NONE")
  highlight! link ps1HereString NebulaString
  highlight! link ps1Type NebulaType
  highlight! link ps1TypeBracket NebulaType
  call s:hi("ps1Function",        s:teal1,   "NONE", "bold")
  call s:hi("ps1FunctionInvocation", s:teal1,"NONE", "NONE")
  call s:hi("ps1CommandName",     s:teal0,   "NONE", "NONE")
  highlight! link ps1Operator NebulaOperator
  call s:hi("ps1Comment",         s:fg2,     "NONE", "italic")
  call s:hi("ps1CommentDoc",      s:fg2,     "NONE", "italic")
  call s:hi("ps1Escape",          s:sienna1, "NONE", "NONE")
  call s:hi("ps1Parameter",       s:sienna1, "NONE", "italic")
  call s:hi("ps1Attribute",       s:sienna1, "NONE", "italic")
  call s:hi("ps1Exception",       s:rose0,   "NONE", "bold")
  call s:hi("ps1Todo",            s:amber1,  s:bg2,  "bold,italic")

  " ── Lua ─────────────────────────────────────────────────────
  call s:hi("luaStatement",       s:amber1,  "NONE", "bold")
  call s:hi("luaCond",            s:amber1,  "NONE", "bold")
  call s:hi("luaRepeat",          s:amber1,  "NONE", "bold")
  call s:hi("luaLabel",           s:amber0,  "NONE", "bold")
  call s:hi("luaIn",              s:amber0,  "NONE", "bold")
  highlight! link luaOperator NebulaOperator
  highlight! link luaSymbolOperator NebulaOperator
  highlight! link luaFunction NebulaFunction
  highlight! link luaFunc NebulaFunction
  highlight! link luaFuncCall NebulaFunction
  highlight! link luaFuncArgName NebulaParameter
  call s:hi("luaLocal",           s:amber0,  "NONE", "bold")
  call s:hi("luaSpecialValue",    s:olive1,  "NONE", "bold")
  highlight! link luaConstant NebulaConstant
  highlight! link luaNumber NebulaConstant
  highlight! link luaString NebulaString
  highlight! link luaStringLong NebulaString
  call s:hi("luaTable",           s:var0,    "NONE", "NONE")
  call s:hi("luaBraces",          s:fg1,     "NONE", "NONE")
  call s:hi("luaParen",           s:fg1,     "NONE", "NONE")
  call s:hi("luaComment",         s:fg2,     "NONE", "italic")
  call s:hi("luaCommentLong",     s:fg2,     "NONE", "italic")
  call s:hi("luaCommentTodo",     s:amber1,  s:bg2,  "bold,italic")

  " ── SCSS ────────────────────────────────────────────────────
  highlight! link scssVariable NebulaVariable
  call s:hi("scssVariableValue",  s:fg0,     "NONE", "NONE")
  call s:hi("scssVariableAssignment", s:sienna0, "NONE", "NONE")
  call s:hi("scssMixinName",      s:teal1,   "NONE", "bold")
  call s:hi("scssMixin",          s:amber1,  "NONE", "bold")
  call s:hi("scssInclude",        s:amber1,  "NONE", "bold")
  call s:hi("scssExtend",         s:amber0,  "NONE", "bold")
  call s:hi("scssReturn",         s:amber1,  "NONE", "bold")
  call s:hi("scssIfWord",         s:amber1,  "NONE", "bold")
  call s:hi("scssElse",           s:amber1,  "NONE", "bold")
  call s:hi("scssEachWord",       s:amber1,  "NONE", "bold")
  call s:hi("scssForWord",        s:amber1,  "NONE", "bold")
  call s:hi("scssWhileWord",      s:amber1,  "NONE", "bold")
  highlight! link scssFunctionName NebulaFunction
  call s:hi("scssFunction",       s:amber1,  "NONE", "bold")
  call s:hi("scssSelector",       s:amber0,  "NONE", "NONE")
  call s:hi("scssSelectorName",   s:amber0,  "NONE", "NONE")
  call s:hi("scssAttribute",      s:jade0,   "NONE", "NONE")
  call s:hi("scssProperty",       s:jade0,   "NONE", "NONE")
  highlight! link scssString NebulaString
  highlight! link scssNumber NebulaConstant
  call s:hi("scssBoolean",        s:olive1,  "NONE", "bold")
  call s:hi("scssNull",           s:olive1,  "NONE", "bold")
  call s:hi("scssUnit",           s:sienna1, "NONE", "NONE")
  call s:hi("scssComment",        s:fg2,     "NONE", "italic")
  call s:hi("scssLineComment",    s:fg2,     "NONE", "italic")
  call s:hi("scssImportant",      s:rose0,   "NONE", "bold")
  call s:hi("scssInterpolation",  s:sienna1, "NONE", "bold")
  call s:hi("scssMap",            s:fg1,     "NONE", "NONE")
  call s:hi("scssMapKey",         s:teal0,   "NONE", "NONE")
  highlight! link scssOperator NebulaOperator
  call s:hi("scssPlaceholder",    s:sienna1, "NONE", "italic")
  call s:hi("scssTodo",           s:amber1,  s:bg2,  "bold,italic")

  " ── SASS (indented syntax) ───────────────────────────────────
  hi link sassVariable          scssVariable
  hi link sassVariableValue     scssVariableValue
  hi link sassMixin             scssMixin
  hi link sassMixinName         scssMixinName
  hi link sassInclude           scssInclude
  hi link sassExtend            scssExtend
  hi link sassFunction          scssFunction
  hi link sassFunctionName      scssFunctionName
  hi link sassProperty          scssProperty
  hi link sassString            scssString
  hi link sassNumber            scssNumber
  hi link sassBoolean           scssBoolean
  hi link sassNull              scssNull
  hi link sassUnit              scssUnit
  hi link sassComment           scssComment
  hi link sassInterpolation     scssInterpolation
  hi link sassOperator          scssOperator

  " ── Racket (extends Scheme) ──────────────────────────────────
  call s:hi("racketKeyword",      s:amber1,  "NONE", "bold")
  call s:hi("racketSyntax",       s:amber1,  "NONE", "bold")
  call s:hi("racketFunc",         s:teal1,   "NONE", "bold")
  call s:hi("racketDefine",       s:amber0,  "NONE", "bold")
  call s:hi("racketLet",          s:amber0,  "NONE", "bold")
  call s:hi("racketLambda",       s:teal0,   "NONE", "bold")
  highlight! link racketIdentifier NebulaVariable
  highlight! link racketString NebulaString
  highlight! link racketCharacter NebulaString
  highlight! link racketNumber NebulaConstant
  highlight! link racketFloat NebulaConstant
  call s:hi("racketBoolean",      s:olive1,  "NONE", "bold")
  call s:hi("racketSymbol",       s:teal0,   "NONE", "NONE")
  call s:hi("racketParen",        s:fg2,     "NONE", "NONE")
  call s:hi("racketComment",      s:fg2,     "NONE", "italic")
  call s:hi("racketBlockComment", s:fg2,     "NONE", "italic")
  call s:hi("racketTodo",         s:amber1,  s:bg2,  "bold,italic")
  call s:hi("racketRequire",      s:amber1,  "NONE", "bold")
  call s:hi("racketProvide",      s:amber1,  "NONE", "bold")
  call s:hi("racketContract",     s:jade1,   "NONE", "NONE")
  call s:hi("racketStruct",       s:jade1,   "NONE", "bold")
  call s:hi("racketTypeAnnot",    s:jade1,   "NONE", "italic")
  highlight! link racketOperator NebulaOperator
  hi link racketQuote             schemeQuote
  hi link racketQuoted            schemeQuoted

  " ── SQL dialect specifics (DB2, MySQL, PostgreSQL) ──────────
  " These extend the base sqlKeyword groups already defined
  " DB2
  call s:hi("sqlDb2Statement",    s:amber1,  "NONE", "bold")
  highlight! link sqlDb2Type NebulaType
  call s:hi("sqlDb2Special",      s:sienna1, "NONE", "NONE")
  call s:hi("sqlDb2Keyword",      s:amber1,  "NONE", "bold")
  call s:hi("sqlDb2Register",     s:var0,    "NONE", "italic")
  " MySQL
  call s:hi("mysqlKeyword",       s:amber1,  "NONE", "bold")
  call s:hi("mysqlStatement",     s:amber1,  "NONE", "bold")
  highlight! link mysqlType NebulaType
  highlight! link mysqlVariable NebulaVariable
  highlight! link mysqlString NebulaString
  highlight! link mysqlNumber NebulaConstant
  call s:hi("mysqlComment",       s:fg2,     "NONE", "italic")
  highlight! link mysqlOperator NebulaOperator
  call s:hi("mysqlSpecial",       s:sienna1, "NONE", "NONE")
  highlight! link mysqlFunction NebulaFunction
  " PostgreSQL
  highlight! link pgsqlKeyword sqlKeyword
  highlight! link pgsqlStatement sqlStatement
  highlight! link pgsqlType sqlType
  highlight! link pgsqlFunction sqlFunction
  highlight! link pgsqlString sqlString
  highlight! link pgsqlNumber sqlNumber
  highlight! link pgsqlComment sqlComment
  highlight! link pgsqlOperator sqlOperator
  call s:hi("plpgsqlKeyword",     s:amber1,  "NONE", "bold")
  highlight! link plpgsqlType NebulaType
  highlight! link plpgsqlVariable NebulaVariable
  highlight! link plpgsqlString NebulaString
  highlight! link plpgsqlNumber NebulaConstant
  call s:hi("plpgsqlComment",     s:fg2,     "NONE", "italic")
  highlight! link plpgsqlOperator NebulaOperator
  highlight! link plpgsqlFunction NebulaFunction
  call s:hi("plpgsqlException",   s:rose0,   "NONE", "bold")

  " ── Delphi / Pascal extended ─────────────────────────────────
  call s:hi("delphiKeyword",      s:amber1,  "NONE", "bold")
  highlight! link delphiType NebulaType
  call s:hi("delphiClass",        s:jade1,   "NONE", "bold")
  call s:hi("delphiInterface",    s:teal0,   "NONE", "bold")
  highlight! link delphiVariable NebulaVariable
  call s:hi("delphiProperty",     s:teal1,   "NONE", "NONE")
  call s:hi("delphiDirective",    s:sienna1, "NONE", "italic")
  highlight! link delphiString NebulaString
  highlight! link delphiNumber NebulaConstant
  highlight! link delphiFloat NebulaConstant
  highlight! link delphiOperator NebulaOperator
  call s:hi("delphiComment",      s:fg2,     "NONE", "italic")
  call s:hi("delphiDocComment",   s:fg2,     "NONE", "italic")
  call s:hi("delphiException",    s:rose0,   "NONE", "bold")
  highlight! link delphiFunction NebulaFunction
  hi link delphiProcedure         delphiFunction

  " ── Update variable roles in typed languages ─────────────────
  " C / C++ — variables distinct from types
  highlight! link cVarDecl NebulaVariable
  highlight! link cParameter NebulaParameter
  highlight! link cppVarDecl NebulaVariable
  highlight! link cppParameter NebulaParameter
  call s:hi("cppAttribute",       s:sienna1, "NONE", "italic")

  " Java — variables distinct from types
  highlight! link javaVariableDef NebulaVariable
  highlight! link javaParam NebulaParameter
  call s:hi("javaField",          s:var0,    "NONE", "NONE")

  " Rust — variables distinct from types
  highlight! link rustLetBinding NebulaVariable
  highlight! link rustPatBinding NebulaVariable
  highlight! link rustFuncArg NebulaParameter

  " Go — variables distinct from types
  highlight! link goVar NebulaVariable
  highlight! link goParamName NebulaParameter

  " Python — variables distinct from types
  highlight! link pythonParam NebulaParameter

  " PHP — variables distinct from types
  highlight! link phpMemberVar NebulaVariable

  " TypeScript — explicit param and variable distinction
  highlight! link typescriptParam NebulaParameter

  " Lua — explicit variable and member distinction
  highlight! link luaLocalVar NebulaVariable
  call s:hi("luaGlobal",          s:teal0,   "NONE", "NONE")
  call s:hi("luaDot",             s:fg2,     "NONE", "NONE")

  " Heuristic fallback groups for sparse legacy syntax engines.
  highlight! link NebulaHeuristicCall NebulaFunction
  highlight! link NebulaHeuristicVar NebulaVariable
  call s:hi("NebulaHeuristicSymbol",       s:sienna1, "NONE", "NONE")
  call s:hi("NebulaHeuristicKeywordGuard", s:amber1,  "NONE", "bold")

  " ── Tree-sitter captures (Neovim) ───────────────────────────
  if has("nvim")
    " LSP semantic token types, with language-specific fallback via Neovim.
    highlight! link @lsp.type.parameter NebulaParameter
    highlight! link @lsp.type.property NebulaMember
    highlight! link @lsp.type.variable NebulaVariable
    highlight! link @lsp.type.function NebulaFunction
    highlight! link @lsp.type.method NebulaFunction
    highlight! link @lsp.type.type NebulaType
    highlight! link @lsp.type.class NebulaType
    highlight! link @lsp.type.struct NebulaType
    highlight! link @lsp.type.interface NebulaType
    highlight! link @lsp.type.typeParameter NebulaType
    highlight! link @lsp.type.decorator NebulaDecorator
    highlight! link @lsp.type.operator NebulaOperator
    highlight! link @lsp.type.enumMember NebulaConstant
    highlight! link @attribute NebulaDecorator
    " Generic capture defaults
    highlight! link @variable NebulaVariable
    highlight! link @variable.parameter NebulaParameter
    highlight! link @variable.member NebulaMember
    highlight! link @property NebulaMember
    highlight! link @function NebulaFunction
    highlight! link @function.call NebulaFunction
    highlight! link @method NebulaFunction
    highlight! link @method.call NebulaFunction
    highlight! link @function.method NebulaFunction
    highlight! link @function.method.call NebulaFunction
    highlight! link @operator NebulaOperator
    call s:hi("@keyword",               s:amber1,  "NONE", "bold")
    highlight! link @type NebulaType
    highlight! link @string NebulaString
    highlight! link @number NebulaConstant
    call s:hi("@boolean",               s:olive1,  "NONE", "bold")
    highlight! link @type.builtin NebulaType
    call s:hi("@punctuation.delimiter", s:sienna1, "NONE", "NONE")
    call s:hi("@punctuation.bracket",   s:fg1,     "NONE", "NONE")
    call s:hi("@punctuation.special",   s:sienna1, "NONE", "NONE")

    " JavaScript and TypeScript specific overrides
    highlight! link @variable.javascript NebulaVariable
    highlight! link @variable.parameter.javascript NebulaParameter
    highlight! link @variable.member.javascript NebulaMember
    highlight! link @function.javascript NebulaFunction
    highlight! link @function.call.javascript NebulaFunction
    highlight! link @operator.javascript NebulaOperator
    highlight! link @type.javascript NebulaType
    highlight! link @type.builtin.javascript NebulaType
    highlight! link @variable.typescript NebulaVariable
    highlight! link @variable.parameter.typescript NebulaParameter
    highlight! link @variable.member.typescript NebulaMember
    highlight! link @function.typescript NebulaFunction
    highlight! link @function.call.typescript NebulaFunction
    highlight! link @operator.typescript NebulaOperator
    highlight! link @type.typescript NebulaType
    highlight! link @type.builtin.typescript NebulaType
    highlight! link @variable.tsx NebulaVariable
    highlight! link @function.tsx NebulaFunction
    highlight! link @operator.tsx NebulaOperator
    highlight! link @type.tsx NebulaType
    highlight! link @variable.jsx NebulaVariable
    highlight! link @function.jsx NebulaFunction
    highlight! link @operator.jsx NebulaOperator
    highlight! link @type.jsx NebulaType

    " C and C++ specific overrides
    highlight! link @variable.c NebulaVariable
    highlight! link @variable.parameter.c NebulaParameter
    highlight! link @property.c NebulaMember
    highlight! link @function.c NebulaFunction
    highlight! link @function.call.c NebulaFunction
    highlight! link @operator.c NebulaOperator
    highlight! link @type.c NebulaType
    highlight! link @type.builtin.c NebulaType
    highlight! link @variable.cpp NebulaVariable
    highlight! link @variable.parameter.cpp NebulaParameter
    highlight! link @variable.member.cpp NebulaMember
    highlight! link @property.cpp NebulaMember
    highlight! link @function.cpp NebulaFunction
    highlight! link @function.call.cpp NebulaFunction
    highlight! link @method.cpp NebulaFunction
    highlight! link @method.call.cpp NebulaFunction
    highlight! link @operator.cpp NebulaOperator
    highlight! link @type.cpp NebulaType
    highlight! link @type.builtin.cpp NebulaType

    " Java specific overrides
    highlight! link @variable.java NebulaVariable
    highlight! link @variable.parameter.java NebulaParameter
    highlight! link @variable.member.java NebulaMember
    highlight! link @property.java NebulaMember
    highlight! link @function.java NebulaFunction
    highlight! link @function.call.java NebulaFunction
    highlight! link @method.java NebulaFunction
    highlight! link @method.call.java NebulaFunction
    highlight! link @operator.java NebulaOperator
    highlight! link @type.java NebulaType
    highlight! link @type.builtin.java NebulaType

    " Lua specific overrides
    highlight! link @variable.lua NebulaVariable
    highlight! link @variable.parameter.lua NebulaParameter
    highlight! link @variable.member.lua NebulaMember
    highlight! link @function.lua NebulaFunction
    highlight! link @function.call.lua NebulaFunction
    highlight! link @operator.lua NebulaOperator
    highlight! link @type.lua NebulaType
    highlight! link @type.builtin.lua NebulaType
  endif

augroup nebula_drift_omega_heuristics
  autocmd! Syntax
  autocmd! ColorSchemePre
  if get(g:, 'nebula_drift_omega_heuristic_syntax', 0)
    autocmd BufEnter * if !exists("b:nebula_heuristics") | call s:apply_nebula_heuristics() | endif
    autocmd Syntax c,cpp,java,javascript,typescript call s:apply_nebula_heuristics()
    autocmd ColorSchemePre * call s:stop_heuristics()
  endif
augroup END
" A palette reload clears matches in every split. Restore all visible buffers.
if get(g:, 'nebula_drift_omega_heuristic_syntax', 0)
  for s:win in getwininfo()
    if !getbufvar(s:win.bufnr, 'nebula_heuristics', 0)
      call win_execute(s:win.winid, 'call ' . expand('<SID>') . 'apply_nebula_heuristics()')
    endif
  endfor
endif

" Neovim terminal colours follow the active palette.
if has('nvim')
  " Preserve unset slots too. Do not overwrite edits made while Omega was active.
  function! s:restore_terminal() abort
    for i in range(16)
      if get(g:, 'terminal_color_' . i, '') ==# s:terminal[i]
        if has_key(s:saved_terminal, i)
          let g:terminal_color_{i} = s:saved_terminal[i]
        else
          unlet g:terminal_color_{i}
        endif
      endif
    endfor
  endfunction
  augroup nebula_drift_omega_terminal
    autocmd!
    autocmd ColorSchemePre * ++once call s:restore_terminal()
  augroup END
  let s:saved_terminal = {}
  let s:terminal = [s:bg0, s:rose0, s:jade0, s:amber0, s:teal0, s:sienna0,
        \ s:teal1, s:fg0, s:fg3, s:rose1, s:jade1, s:amber1, s:var0,
        \ s:sienna1, s:light ? '#007364' : '#4ec4a8', s:light ? '#0c1a1e' : '#f2e8d0']
  for s:i in range(16)
    if exists('g:terminal_color_' . s:i)
      let s:saved_terminal[s:i] = g:terminal_color_{s:i}
    endif
    let g:terminal_color_{s:i} = s:terminal[s:i]
  endfor
endif
