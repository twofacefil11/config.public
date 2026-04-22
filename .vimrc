colorscheme habamax

set tabstop=4
set shiftwidth=4
set softtabstop=4
set noswapfile
set hidden 
set hlsearch
set incsearch

syntax on

let mapleader=" "
let g:netrw_liststyle = 3
let g:netrw_banner = 0
let g:netrw_keepdir = 0

nnoremap <leader>t :term<CR>
tnoremap <esc> <C-\><C-n>

nnoremap <leader>w :w<CR>
nnoremap <leader>q :q!<CR>
nnoremap <leader>c :c!<CR>

nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l

nnoremap <leader>H <C-w>H
nnoremap <leader>J <C-w>J
nnoremap <leader>K <C-w>K
nnoremap <leader>L <C-w>L

nnoremap <leader>bn :bn<cr>
nnoremap <leader>bN :bN<cr>

nnoremap <leader>tn :tabnext<cr>
nnoremap <leader>tN :tabNext:<cr>

nnoremap <leader>s :split<cr>
nnoremap <leader>v :vsplit<cr>

nnoremap <leader>e :Explore<cr>
