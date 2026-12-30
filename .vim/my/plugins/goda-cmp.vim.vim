" Use TAB to select the next item, or trigger completion.
inoremap <silent><expr> <TAB>
\ pum#visible() ? pum#map#select_relative(+1) :
\ (col('.') <= 1 <Bar><Bar> getline('.')[col('.') - 2] =~# '\s') ? '<TAB>' :
\ goda_cmp#map#manual_complete()

" Use S-TAB to select the previous item.
inoremap <silent><expr> <S-TAB>
\ pum#visible() ? pum#map#select_relative(-1) : '<S-TAB>'

" Use CR (Enter) to confirm completion, otherwise it's that of nvim-autopairs.
" Close the popup and confirm the selection.
inoremap <silent><expr> <CR>
\ pum#visible() ? '<Cmd>call pum#map#confirm()<CR>' :
\ v:lua.require('nvim-autopairs').autopairs_cr()

" Use C-e to close the popup.
inoremap <silent><expr> <C-e>
\ pum#visible() ? '<Cmd>call pum#map#cancel()<CR>' : '<C-e>'

" Use C-l for completing common string.
inoremap <expr> <C-l> goda_cmp#map#complete_common_string()

" Sources, filters and options are in _config/nvim/goda-cmp/main.go.
" goda_cmp#enable() does not build the first binary (later ones it does).
if !executable(stdpath('cache') .. '/goda-cmp/goda-cmp')
  runtime autoload/goda_cmp.vim
  call goda#rebuild('cmp')
endif
call goda_cmp#enable()
