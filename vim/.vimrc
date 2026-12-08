set nocompatible              " be iMproved, required
set wildmenu                  " shows autocomplete list when pressing tab
set showcmd                   " shows the command being typed
set incsearch                 " incremental search: shows result whilst typing
set hlsearch                  " highlights search results
set number                    " enables line numbers
set tabstop=4                 " tabs have a width of 4
set shiftwidth=4              " shifting is 4 wide
set expandtab                 " uses spaces instead of tabs for indentation and shifting
set history=1000              " keeps a history of 1000 commands instead of the default 50
set scrolloff=5               " keeps 5 lines at the top of the screen when z<CR>
set ignorecase                " ignores case sensitivity when searching
set smartcase                 " uses case sensitivity when a capital letter is provided in a search when ignorecase is set
set linebreak                 " wraps on entire words, not characters
set autoindent                " auto indents if previous line was already indented
set smartindent               " auto indents when opening code blocks
set background=dark           " tells vim we are using a dark background to display stuff properly
set hidden                    " forces not to unload hidden buffers
" set clipboard=unnamedplus     " uses the system clipboard as default clipboard
set clipboard=unnamed         " uses the system clipboard as default clipboard
set encoding=utf-8            " sets the encoding to utf-8
set colorcolumn=80            " sets vertical ruler on the right side
set selection=exclusive       " sets the selection to not include the character under the cursor
colorscheme torte             " sets default color scheme to torte
" colorscheme 'base16-materia'
filetype off                  " required

" PEP 8 indentation
au BufNewFile,BufRead *.py
    \ set tabstop=4 |
    \ set softtabstop=4 |
    \ set shiftwidth=4 |
    \ set textwidth=79 |
    \ set expandtab |
    \ set autoindent |
    \ set fileformat=unix

" indentation for Front-End development
au BufNewFile,BufRead *.js, *.html, *.css
    \ set tabstop=2 |
    \ set softtabstop=2 |
    \ set shiftwidth=2


" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim

" options for airline
let g:airline_powerline_fonts = 1
let g:airline_theme='badwolf'

" MarkdownPreview always dark theme
let g:mkdp_theme = 'dark'


call vundle#begin()
" alternatively, pass a path where Vundle should install plugins
"call vundle#begin('~/some/path/here')

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

" color scheme
Plugin 'chriskempson/base16-vim'

" language recongition
Plugin 'sheerun/vim-polyglot'

" searching files
Plugin 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plugin 'junegunn/fzf.vim'

" Python plugin
Plugin 'python-mode/python-mode', { 'for': 'python', 'branch': 'develop' }

" NERDTree tree view
Plugin 'preservim/nerdtree'
" file and folder icons for NERDTree
let NERDTreeShowHidden=1
Plugin 'ryanoasis/vim-devicons'

" status bar at the bottom which shows a lot of useful information
Plugin 'vim-airline/vim-airline'
Plugin 'vim-airline/vim-airline-themes'
"Plugin 'Lokaltog/powerline', {'rtp': 'powerline/bindings/vim/'}

" brackets are colorized in one line
Plugin 'frazrepo/vim-rainbow'

" markdown viewer
Plugin 'godlygeek/tabular'
Plugin 'plasticboy/vim-markdown'
Plugin 'iamcco/markdown-preview.nvim'

" PEP8
Plugin 'nvie/vim-flake8'
let python_highlight_all=1
syntax on

" Python indentation
"Plugin 'vim-scripts/indentpython.vim'

" git integration
Plugin 'tpope/vim-fugitive'
Plugin 'vim-gitgutter'

" code completion
Plugin 'valloric/youcompleteme'
let g:ycm_autoclose_preview_window_after_completion=1
map <leader>g  :YcmCompleter GoToDefinitionElseDeclaration<CR>

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" Put your non-Plugin stuff after this line

