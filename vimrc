" ==============================
"  Base config - Jabar edition
" ==============================

" --- Encodage & base ---
set nocompatible
set encoding=utf-8

" --- Syntaxe & types de fichiers ---
syntax on
filetype plugin indent on

" --- Affichage ---
set number               " numéros de ligne
set relativenumber       " lignes relatives (top pour les mouvements)
set cursorline           " surligner la ligne courante
set termguicolors        " couleurs 24 bits (ok sur Mac terminal/iTerm)
set showmode             " voir le mode (-- INSERT --)
set scrolloff=5          " garder 5 lignes de marge en haut/bas

" --- Indentation / tabs ---
set expandtab            " tab => espaces (bien pour Rust, TS etc.)
set shiftwidth=4         " indent = 4 espaces
set tabstop=4            " largeur visuelle de la tab
set smartindent          " indent auto basique

" --- Recherche ---
set ignorecase           " ignore la casse
set smartcase            " ... sauf si la recherche contient une maj
set incsearch            " highlight au fur et à mesure qu'on tape
set hlsearch             " surligner les matches
nnoremap <leader><space> :nohlsearch<CR>

" --- Clipboard / interactions Mac ---
set clipboard=unnamedplus   " utiliser le presse-papier système (Cmd+C/V OK)
set mouse=a                 " souris active si tu veux

" --- Performances / confort ---
set hidden               " autorise des buffers modifiés en arrière-plan
set updatetime=300       " temps avant certains refresh (swap, etc.)
set timeoutlen=500       " délai pour les combos de touches

" --- Split windows ---
set splitright           " les splits verticaux s'ouvrent à droite
set splitbelow           " les splits horizontaux s'ouvrent en bas

" ==============================
"  Raccourcis navigation
" ==============================

" Leader key : espace
let mapleader = " "

" Explorateur de fichiers natif (netrw)
nnoremap <C-n> :Ex<CR>

" Navigation entre splits avec Ctrl + h/j/k/l
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Terminal en dessous (15 lignes)
nnoremap <C-t> :belowright terminal ++rows=15<CR>
" Accepter aussi Ctrl+t classique lorsque modifyOtherKeys est actif.
execute "nnoremap " . nr2char(20) . " :belowright terminal ++rows=15<CR>"

" Split rapide
nnoremap <leader>v :vsplit<CR>
nnoremap <leader>h :split<CR>

" Fermer le split courant
nnoremap <leader>q :close<CR>

" Changer de buffer
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bl :ls<CR>

" Sauver / quitter rapides
nnoremap <leader>w :w<CR>
nnoremap <leader>x :x<CR>
nnoremap <leader>q! :q!<CR>

" ==============================
"  Rust / Go - côté basique
" ==============================
" Avec syntax on + filetype, tu as déjà :
" - coloration Rust (.rs)
" - coloration Go (.go)
" - indentation correcte

" Tu pourras ajouter plus tard :
" - rustfmt / gofmt via des commandes externes
" - LSP via plugins (Neovim)
" mais pour l’instant, on reste minimal.


source ~/.vim/shared.vim
