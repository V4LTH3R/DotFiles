set nocompatible

" Numbers
set number
set relativenumber

" Mouse
set mouse=a

" Clipboard
set clipboard=unnamedplus

" 42 Norminette
set noexpandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent

" Dark TokyoNight-inspired theme
set termguicolors
set background=dark
syntax enable

hi Normal guifg=#c0caf5 guibg=#1a1b26
hi Comment guifg=#565f89 gui=italic
hi Constant guifg=#ff9e64
hi String guifg=#9ece6a
hi Statement guifg=#bb9af7
hi Type guifg=#2ac3de
hi Identifier guifg=#7aa2f7
hi Function guifg=#7aa2f7
hi LineNr guifg=#565f89 guibg=#1a1b26
hi CursorLineNr guifg=#7aa2f7 gui=bold
hi CursorLine guibg=#24283b
hi Visual guibg=#364a82
hi StatusLine guifg=#c0caf5 guibg=#292e42

" Auto-save
autocmd FocusLost,BufLeave * if &modified && &modifiable | silent! update | endif

" Undo / Redo like VS Code
inoremap <C-z> <Esc>u
nnoremap <C-z> u
nnoremap <C-y> <C-r>
inoremap <C-y> <Esc><C-r>

" Persistent undo
set undofile
set undodir=~/.vim/undo
if !isdirectory(expand('~/.vim/undo'))
    call mkdir(expand('~/.vim/undo'), 'p')
endif

" Clipboard shortcuts
vnoremap <C-c> "+y
nnoremap <C-v> "+p
inoremap <C-v> <C-r>+


" ==============================
" C LANGUAGE SYNTAX THEME
" ==============================

syntax enable
filetype on

" C keywords
hi cStatement    guifg=#bb9af7 gui=bold
hi cConditional  guifg=#bb9af7
hi cRepeat       guifg=#bb9af7
hi cStorageClass guifg=#f7768e
hi cType         guifg=#2ac3de gui=bold
hi cStructure    guifg=#2ac3de
hi cTypedef      guifg=#2ac3de

" Functions
hi cFunction     guifg=#7aa2f7 gui=bold

" Strings and characters
hi cString       guifg=#9ece6a
hi cCharacter    guifg=#9ece6a

" Numbers
hi cNumber       guifg=#ff9e64
hi cFloat        guifg=#ff9e64

" Preprocessor
hi cPreCondit    guifg=#7dcfff
hi cInclude      guifg=#7dcfff
hi cDefine       guifg=#bb9af7

" Comments
hi cComment      guifg=#565f89 gui=italic
hi cCommentL     guifg=#565f89 gui=italic

" Operators
hi cOperator     guifg=#89ddff

" C file settings
autocmd FileType c setlocal noexpandtab tabstop=4 shiftwidth=4

" ==============================
" 42 C AUTO INDENTATION
" ==============================

filetype plugin indent on
set noexpandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent
set cindent

autocmd FileType c setlocal noexpandtab
autocmd FileType c setlocal tabstop=4
autocmd FileType c setlocal shiftwidth=4
autocmd FileType c setlocal softtabstop=4
autocmd FileType c setlocal cindent
autocmd FileType c setlocal cinoptions=

" Keep indentation when pressing Enter
inoremap <CR> <CR>

" Reindent the current line
nnoremap == ==
