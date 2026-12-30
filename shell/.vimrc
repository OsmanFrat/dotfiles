" General settings
set relativenumber
set tabstop=4
set shiftwidth=4
set expandtab
set nowrap
set incsearch
set hlsearch
set smartcase
set completeopt=menu,menuone,noselect
set showmatch
set autowrite
set mouse=a
set clipboard=unnamed,unnamedplus


syntax enable

" Normal mode change to kj buttons
inoremap jk <Esc>

" Leader key settings
let mapleader = " "  " Space as the leader key

" ---- WhichKey Shortcuts ----
nnoremap <silent> <leader> :WhichKey '<Space>'<CR>

set termguicolors

" Tokyonight theme settings
let g:tokyonight_style = 'night'
let g:tokyonight_disable_italic_comment = 1
let g:tokyonight_transparent_background = 0 

" Plugins
call plug#begin('~/.vim/plugged')

Plug 'ghifarit53/tokyonight-vim'
Plug 'junegunn/fzf', { 'do': './install --bin', 'dir': '~/.fzf' }
Plug 'junegunn/fzf.vim'
Plug 'junegunn/goyo.vim'
Plug 'liuchengxu/vim-which-key'

call plug#end()

" Set the colorscheme
colorscheme tokyonight

" Save & Quit
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>wq<CR>", { desc = "Save and quit" })

" FZF
map("n", "<leader>ff", "<cmd>Files<CR>", { desc = "Find files" })
map("n", "<leader>fo", "<cmd>History<CR>", { desc = "Recently opened files" })

" Save & Quit
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>wq<CR>", { desc = "Save and quit" })
