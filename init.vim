" ==============================
"  INIT.VIM — Poto Mac Vanilla
" ==============================

" --- Basics ---
set nocompatible
set encoding=utf-8
syntax on
filetype plugin indent on

" --- Affichage ---
set number
set relativenumber
set cursorline
set cursorlineopt=number
set termguicolors
set scrolloff=5
set wrap          " mets 'set nowrap' si tu préfères sans wrap

" Avoid terminal colorschemes painting the whole current row and hiding text.
highlight CursorLine cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=NONE guifg=NONE

" Curseur : bloc en normal, barre en insert
set guicursor=n-v-c:block,i-ci:ver25,r-cr:hor20

" --- Indentation ---
set expandtab
set shiftwidth=4
set tabstop=4
set smartindent

" --- Recherche ---
set ignorecase
set smartcase
set incsearch
set hlsearch

" --- Souris & clipboard ---
set mouse=a
set clipboard=unnamedplus

set hidden

" Leader
let mapleader = '\'
set timeoutlen=200
" ==============================
"  SHORTCUTS PRINCIPAUX
" ==============================

" --- Sauver : <leader> w ---
nnoremap <leader>w :w<CR>
inoremap <leader>w <Esc>:w<CR>a

" --- Terminal : Ctrl + t ouvre un terminal en bas ---
nnoremap <C-t> :belowright split \| resize 15 \| terminal<CR>

" ESC dans le terminal → retour en normal
tnoremap <Esc> <C-\><C-n>

" --- Ctrl + s : switch terminal <-> éditeur ---
" Normal mode : on change de fenêtre, si c'est un terminal on passe en insert
nnoremap <C-s> :wincmd w<CR>:if &buftype ==# 'terminal' \| startinsert \| endif<CR>

" Terminal mode : on sort du terminal, puis on change de fenêtre
tnoremap <C-s> <C-\><C-n>:wincmd w<CR>

" --- Quitter le fichier : Ctrl + q ---
nnoremap <C-q> :q<CR>

" ==============================
"  Undo / Redo
" ==============================

" Ctrl + z = Undo
nnoremap <C-z> u
inoremap <C-z> <Esc>ua

" Ctrl + y = Redo
nnoremap <C-y> <C-r>
inoremap <C-y> <Esc><C-r>a

" ==============================
"  Navigation bloc / mot / ligne
" ==============================

" Ctrl + flèche haut/bas : début / fin de bloc ({})
nnoremap <C-Up> [{
nnoremap <C-Down> ]}

" Meta (Option sur Mac) + ←/→ : mot précédent / suivant
nnoremap <M-Left> b
nnoremap <M-Right> w

" En insert : on revient normal, on bouge, on revient en insert
inoremap <M-Left> <Esc>ba
inoremap <M-Right> <Esc>wa

" Ctrl + Meta + ←/→ : début / fin de ligne
nnoremap <C-M-Left> ^
nnoremap <C-M-Right> $
inoremap <C-M-Left> <Esc>^a
inoremap <C-M-Right> <Esc>$a

" Option + Suppr : supprimer mot précédent (comme dans macOS)
inoremap <M-BS> <C-w>

" ==============================
"  Copier / Coller (Ctrl + c / Ctrl + v)
" ==============================

" En visuel : Ctrl + c copie dans le clipboard système
vnoremap <C-c> "+y

" En normal : Ctrl + v colle après le curseur
nnoremap <C-v> "+p

" En insert : Ctrl + v colle et revient en insert
inoremap <C-v> <Esc>"+pa

" (On écrase le Ctrl+v = Visual Block, mais c'est un choix assumé pour ton flow)

" ==============================
"  BONUS FLOW
" ==============================

" Scroll en gardant le curseur centré
nnoremap <C-d> <C-d>zz
nnoremap <C-b> <C-b>zz

" Garder le curseur centré pendant la recherche
nnoremap n nzzzv
nnoremap N Nzzzv

" Dupliquer la ligne courante
nnoremap <leader>d yyp

" Supprimer la ligne courante
nnoremap <leader>D dd

" Ouvrir l'explorateur de fichiers (netrw)
nnoremap <leader>e :Ex<CR>

nnoremap <C-w> :w<CR>
inoremap <C-w> <Esc>:w<CR>a

nnoremap <C-x> :Ex<CR>
inoremap <C-x> <Esc>:Ex<CR>

source ~/.vim/shared.vim
