" Sources, filters and options are in _config/nvim/goda-fi/main.go.

" filerec starts from the directory of the file Neovim was started with.
let s:start_dir = expand('%:p:h')

function! s:files(source, params = {}, options = {}) abort
  call goda_fi#start({
        \ 'name': 'files',
        \ 'sources': [
        \   {'name': a:source, 'params': a:params, 'options': a:options},
        \ ],
        \ })
endfunction

nnoremap <silent> ,ua
      \ <Cmd>call <SID>files('filerec', {}, {'path': <SID>start_dir()})<CR>
nnoremap <silent> ,uf
      \ <Cmd>call <SID>files('file')<CR>
nnoremap <silent> ,ub
      \ <Cmd>call <SID>files('buffer')<CR>
nnoremap <silent> ,uu
      \ <Cmd>call <SID>files('mr')<CR>
nnoremap <silent> ,uc
      \ <Cmd>call <SID>files('mr', {'current': v:true})<CR>
nnoremap <silent> ,uw
      \ <Cmd>call <SID>files('mr', {'kind': 'mrw'})<CR>
nnoremap <silent> ,ug
      \ <Cmd>call <SID>files('mr', {'kind': 'mrr'})<CR>

function! s:start_dir() abort
  return s:start_dir
endfunction

function! s:goda_fi_my_settings() abort
  nnoremap <buffer><silent> <CR>
        \ <Cmd>call goda_fi#ui#do_action('itemAction',
        \ {'name': 'open', 'params': {'command': 'split'}})<CR>
  nnoremap <buffer><silent> <Space>
        \ <Cmd>call goda_fi#ui#do_action('toggleSelectItem')<CR>
  nnoremap <buffer> o
        \ <Cmd>call goda_fi#ui#do_action('expandItem',
        \ {'mode': 'toggle'})<CR>
  nnoremap <buffer><silent> q
        \ <Cmd>call goda_fi#ui#do_action('quit')<CR>
endfunction
augroup my_goda_fi
  autocmd!
  autocmd FileType goda-fi-filer call s:goda_fi_my_settings()
augroup END
