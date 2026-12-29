set runtimepath^=.
try
  helptags doc
  help nebula-drift-omega
  call assert_equal('nebula-drift-omega.txt', expand('%:t'))
  help g:nebula_drift_omega_high_contrast
  call assert_match('high_contrast', getline('.'))
catch
  call add(v:errors, v:exception)
endtry
if !empty(v:errors)
  echom join(v:errors, "\n")
  cquit
endif
qa!
