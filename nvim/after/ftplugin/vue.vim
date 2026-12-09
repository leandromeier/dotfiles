function! s:VueCommentary(visual) abort
  let l:start = a:visual ? min([line('v'), line('.')]) : line('.')
  let b:commentary_format = '<!-- %s -->'
  for l:line in reverse(range(1, l:start))
    let l:tag = matchlist(getline(l:line), '^\s*<\(/\?\)\(script\|style\|template\)\>')
    if !empty(l:tag)
      if l:line < l:start && l:tag[1] ==# '' && l:tag[2] ==# 'script'
        let b:commentary_format = '// %s'
      elseif l:line < l:start && l:tag[1] ==# '' && l:tag[2] ==# 'style'
        let b:commentary_format = '/* %s */'
      endif
      break
    endif
  endfor
  return "\<Plug>Commentary"
endfunction

xnoremap <buffer> <expr> gc <SID>VueCommentary(1)
nnoremap <buffer> <expr> gc <SID>VueCommentary(0)
nnoremap <buffer> <expr> gcc <SID>VueCommentary(0) . '_'