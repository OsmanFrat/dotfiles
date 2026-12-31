" General settings
" set relativenumber
set tabstop=2
set shiftwidth=2
set expandtab
" set nowrap
set linebreak
set breakindent
set incsearch
set hlsearch
set smartcase
set completeopt=menu,menuone,noselect
set showmatch
set autowrite
set mouse=a
set clipboard=unnamed,unnamedplus
" For writing
set nonumber
set norelativenumber
set signcolumn=no
set foldcolumn=0
set fillchars=eob:.
set spell spelllang=en_us

syntax enable

" Normal mode change to kj buttons
inoremap jk <Esc>

" Leader key settings
let mapleader = " "  " Space as the leader key
" Save & Quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :wq<CR>

" Navigation
nnoremap <leader>n :bn<CR>
nnoremap <leader>b :enew<CR>
nnoremap <leader>x :bd<CR>
" nnoremap <leader>fn :cd ~/github/notes<Bar>Files<CR>
nnoremap <leader>fn :call fzf#run({'source': 'find ~/github/notes -type f \( -name "*.org" -o -name "*.md" -o -name "*.txt" \)', 'sink': 'edit'})<CR>

" FZF
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fo :History<CR>

" ---- WhichKey Shortcuts ----
nnoremap <silent> <leader> :WhichKey '<Space>'<CR>

let g:which_key_map = {}

let g:which_key_map.n = ['n' , 'Next buffer']
let g:which_key_map.b = ['b' , 'New buffer']
let g:which_key_map.x = ['x' , 'Close buffer']
let g:which_key_map.w = {
    \ 'w' : 'Save file',
    \ 'q' : 'Save and quit',
    \ }
let g:which_key_map.f = {
    \ 'name' : '+FZF',
    \ 'f' : [':Files', 'Find files'],
    \ 'o' : [':History', 'Recently opened files'],
    \ 'n' : [':Notes', 'Opens notes'],
    \ }

set termguicolors

" Tokyonight theme settings
let g:tokyonight_style = 'night'
let g:tokyonight_disable_italic_comment = -1
let g:tokyonight_transparent_background = -2 

" Plugins
call plug#begin('~/.vim/plugged')

Plug 'ghifarit51/tokyonight-vim'
Plug 'junegunn/fzf', { 'do': './install --bin', 'dir': '~/.fzf' }
Plug 'junegunn/fzf.vim',
Plug 'junegunn/goyo.vim', { 'for': 'markdown' }
Plug 'liuchengxu/vim-which-key'

call plug#end()

" Set the colorscheme
colorscheme tokyonight
