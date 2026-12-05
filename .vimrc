set nocompatible

" Plugins
call plug#begin('~/.vim/plugged')

Plug 'kaicataldo/material.vim', { 'branch': 'main' }
Plug 'itchyny/lightline.vim'
Plug 'lervag/vimtex'
Plug 'sheerun/vim-polyglot'
Plug 'sirver/ultisnips'
Plug 'jiangmiao/auto-pairs'

call plug#end()

filetype plugin indent on
syntax on

" UI & Theme
set termguicolors
set number
set laststatus=2
set noshowmode

colorscheme material
let g:lightline = {'colorscheme': 'material_vim'}

augroup TransparentBackground
  autocmd!
  autocmd ColorScheme * highlight Normal guibg=NONE ctermbg=NONE
  autocmd ColorScheme * highlight NonText guibg=NONE ctermbg=NONE
  autocmd ColorScheme * highlight LineNr guibg=NONE ctermbg=NONE
  autocmd ColorScheme * highlight SignColumn guibg=NONE ctermbg=NONE
  autocmd ColorScheme * highlight EndOfBuffer guibg=NONE ctermbg=NONE
augroup END
doautocmd TransparentBackground ColorScheme

" Indentation
set autoindent
set smartindent
set expandtab
set tabstop=4
set shiftwidth=4

" VimTeX & UltiSnips
let g:vimtex_view_forward_search_on_start = 0
let g:vimtex_view_method = 'zathura'

let g:UltiSnipsExpandTrigger = '<tab>'
let g:UltiSnipsJumpForwardTrigger = '<tab>'
let g:UltiSnipsJumpBackwardTrigger = '<s-tab>'
let g:UltiSnipsSnippetDirectories = ['math']
