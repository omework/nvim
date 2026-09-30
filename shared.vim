" ==============================
"  SHARED.VIM — Vim + Neovim
" ==============================

" --- Affichage ---
set number
set relativenumber
set cursorline
set scrolloff=5
set wrap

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

set hidden

" --- Leader ---
let mapleader = "\\"
set timeoutlen=200

" ==============================
"  SHORTCUTS COMMUNS
" ==============================

" Sauver
nnoremap <leader>w :w<CR>
inoremap <leader>w <Esc>:w<CR>a

" Quitter
nnoremap <C-q> :if &buftype ==# 'terminal' <Bar> bdelete! <Bar> else <Bar> quit <Bar> endif<CR>

" Undo / Redo : Ctrl+z annule, Ctrl+y retablit.
silent! nunmap <C-u>
silent! iunmap <C-u>
nnoremap <C-z> u
inoremap <C-z> <Esc>ua
nnoremap <C-y> <C-r>
inoremap <C-y> <Esc><C-r>a

" Navigation blocs
nnoremap <C-Up> [{
nnoremap <C-Down> ]}

" Navigation mots
nnoremap <M-Left> b
nnoremap <M-Right> w
inoremap <M-Left> <Esc>ba
inoremap <M-Right> <Esc>wa

" Navigation ligne
nnoremap <C-M-Left> ^
nnoremap <C-M-Right> $
inoremap <C-M-Left> <Esc>^a
inoremap <C-M-Right> <Esc>$a

" Supprimer mot précédent (macOS style)
inoremap <M-BS> <C-w>

" Copier / coller système
vnoremap <C-c> "+y
nnoremap <C-v> "+p
inoremap <C-v> <Esc>"+pa

" Scroll centré
nnoremap <C-d> <C-d>zz
nnoremap <C-b> <C-b>zz
nnoremap n nzzzv
nnoremap N Nzzzv

" Dupliquer / supprimer ligne
nnoremap <leader>d yyp
nnoremap <leader>D dd

" Explorer fichiers
nnoremap <leader>e :Ex<CR>

" Save rapide
nnoremap <C-w> :w<CR>
inoremap <C-w> <Esc>:w<CR>a

" Explorer rapide
nnoremap <C-x> :Ex<CR>
inoremap <C-x> <Esc>:Ex<CR>

" --- Navigation depuis le terminal ---
" Ctrl+s : fenetre suivante, avec reprise de saisie dans un terminal.
nnoremap <C-s> :wincmd w<CR>:if &buftype ==# 'terminal' <Bar> call feedkeys('i', 'n') <Bar> endif<CR>
inoremap <C-s> <Esc>:wincmd w<CR>:if &buftype ==# 'terminal' <Bar> call feedkeys('i', 'n') <Bar> endif<CR>
tnoremap <C-s> <C-\><C-n>:wincmd w<CR>:if &buftype ==# 'terminal' <Bar> call feedkeys('i', 'n') <Bar> endif<CR>
" Ctrl+q : fermer le terminal et arreter son processus.
tnoremap <C-q> <C-\><C-n>:bdelete!<CR>
" Ctrl+x : revenir a l'editeur et ouvrir l'explorateur.
tnoremap <C-x> <C-\><C-n>:hide<CR>:Ex<CR>

" Vim : accepter les codes Ctrl classiques avec modifyOtherKeys actif.
if !has('nvim')
    for s:mode in ['n', 'i', 't']
        for s:key in ['q', 'x', 's', 'z', 'y']
            let s:rhs = maparg('<C-' . s:key . '>', s:mode)
            if !empty(s:rhs)
                execute s:mode . 'noremap ' . nr2char(char2nr(s:key) - 96) . ' ' . escape(s:rhs, '|')
            endif
        endfor
    endfor
    unlet s:mode s:key s:rhs
endif
