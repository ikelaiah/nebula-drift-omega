set nocompatible noswapfile hidden termguicolors
set runtimepath^=.
syntax on

function! s:group(col) abort
  return synIDattr(synID(1, a:col, 1), 'name')
endfunction

try
  for [style, bg] in [['dark', '#0c1a1e'], ['light', '#fff8eb'], ['dark', '#0c1a1e']]
    let g:nebula_drift_omega_style = style
    colorscheme nebula-drift-omega
    call assert_equal(style, &background)
    call assert_equal(bg, synIDattr(hlID('Normal'), 'bg#', 'gui'))
    call assert_equal(hlID('NebulaParameter'), synIDtrans(hlID('pythonParam')))
    call assert_equal('', synIDattr(hlID('DiagnosticUnderlineError'), 'fg#', 'gui'))
    call assert_match('guisp=\S\+', execute('highlight DiagnosticUnderlineError'))
    if has('nvim')
      call assert_equal(bg, g:terminal_color_0)
    endif
    for file in glob('samples/**/*', 0, 1)
      if filereadable(file)
        execute 'edit ' . fnameescape(file)
        call assert_false(empty(&syntax), file)
        call assert_false(exists('b:nebula_heuristics'), file)
      endif
    endfor
  endfor

  let g:nebula_drift_omega_transparent = 1
  colorscheme nebula-drift-omega
  for group in ['Normal', 'NormalNC', 'SignColumn', 'FoldColumn']
    call assert_equal('', synIDattr(hlID(group), 'bg#', 'gui'), group)
  endfor
  call assert_false(empty(synIDattr(hlID('Pmenu'), 'bg#', 'gui')))
  let g:nebula_drift_omega_transparent = 0
  colorscheme nebula-drift-omega
  call assert_equal('#0c1a1e', synIDattr(hlID('Normal'), 'bg#', 'gui'))
  enew
  setfiletype c
  call setline(1, 'x = foo()')
  call assert_notmatch('^Nebula', s:group(1))
  let g:nebula_drift_omega_heuristic_syntax = 1
  colorscheme nebula-drift-omega
  call assert_equal('NebulaHeuristicVar', s:group(1))
  call assert_equal('NebulaHeuristicCall', s:group(5))
  for expr in ['x = 1', 'x += 1', 'x *= 2']
    call setline(1, expr)
    call assert_equal('NebulaHeuristicVar', s:group(1), expr)
  endfor
  for expr in ['x == 1', 'x === 1', 'x => x']
    call setline(1, expr)
    call assert_notequal('NebulaHeuristicVar', s:group(1), expr)
  endfor
  call setline(1, 'if (x) {}')
  call assert_equal('NebulaHeuristicKeywordGuard', s:group(1))
  let g:nebula_drift_omega_heuristic_syntax = 0
  colorscheme nebula-drift-omega
  call assert_notmatch('^Nebula', s:group(1))
  let g:nebula_drift_omega_heuristic_syntax = 1
  colorscheme nebula-drift-omega
  let hidden_buf = bufnr('%')
  enew
  setfiletype javascript
  call setline(1, 'x = foo()')
  call assert_equal('NebulaHeuristicVar', s:group(1))
  new
  setfiletype c
  call setline(1, 'if (x) {}')
  call assert_equal('NebulaHeuristicKeywordGuard', s:group(1))
  for style in ['light', 'dark']
    let g:nebula_drift_omega_style = style
    colorscheme nebula-drift-omega
    call assert_equal('NebulaHeuristicKeywordGuard', s:group(1))
    wincmd p
    call assert_equal('NebulaHeuristicVar', s:group(1))
    wincmd p
  endfor
  execute 'sbuffer ' . hidden_buf
  call assert_equal('NebulaHeuristicKeywordGuard', s:group(1))
  close
  colorscheme default
  call assert_notmatch('^Nebula', s:group(1))
  close
  call assert_notmatch('^Nebula', s:group(1))
  execute 'buffer ' . hidden_buf
  call assert_notmatch('^Nebula', s:group(1))
  enew
  setfiletype c
  call setline(1, 'if (x) {}')
  call assert_notmatch('^Nebula', s:group(1))
catch
  call add(v:errors, v:throwpoint . ' ' . v:exception)
endtry
if !empty(v:errors)
  for err in v:errors
    echom 'FAILED ' . err
  endfor
  cquit
endif
qa!
