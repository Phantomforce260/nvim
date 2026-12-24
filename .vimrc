let mapleader = ";"

let g:my_themes = [
    \ 'slate',
    \ 'habamax',
    \ 'desert',
    \ 'sorbet',
    \ 'lunaperche',
    \ 'retrobox',
    \ 'zaibatsu',
    \ ]

" Pick a random theme
let g:rand_index = rand() % len(g:my_themes)

try
    execute 'colorscheme ' . g:my_themes[g:rand_index]
catch
    colorscheme habamax
endtry

set clipboard=unnamedplus   " Synchronizes the system clipboard with Neovim's clipboard

set splitbelow              " New horizontal splits will be below the current window
set splitright              " New vertical splits will be to the right of the current window

set mouse=a                 " Enables using the mouse in (a)ll Vim modes

set hlsearch                " Highlights all search results
set virtualedit=block       " Creates virtual spaces at the end of a line for easier Visual Block selections

set termguicolors           " Enables 24-bit RGB color in the terminal
set cursorline              " Highlights the line where the cursor is located

set ignorecase              " Case insensitive searching

set number                  " Shows line numbers
set relativenumber          " Shows relative line numbers

set tabstop=4               " Number of spaces that a <Tab> counts for
set expandtab               " Converts tabs to spaces
set shiftwidth=4            " Number of spaces to use for each step of (auto)indent
set softtabstop=0           " Number of spaces that a <Tab> counts for while performing editing operations
set smarttab                " Makes tabbing smarter
set autoindent              " Enables automatic indentation

set encoding=utf-8          " Sets default encoding to UTF-8
set showmatch               " Highlights matching parentheses

set signcolumn=yes          " Always shows the sign column to prevent text shifting

syntax enable               " Enables syntax highlighting

set background=dark         " Sets the background theme. Either "light" or "dark"

set exrc                    " Allows Neovim to read local .nvimrc files in the current directory
set secure                  " Disables potentially dangerous commands in local .nvimrc files

"set wrap                   " Enable this to allow overflowing lines to wrap
set nowrap                  " Enable this to allow overflowing lines to continue out of the window view.


set backspace=indent,eol,start                            " Allows backspacing over indentation, line breaks, and insert start
set hidden                                                " Keeps unsaved buffers open when switching to another buffer

set incsearch                                             " Shows search matches incrementally while typing
set smartcase                                             " Makes search case-sensitive only when the pattern has uppercase letters

set wildmenu                                              " Shows a menu for command-line completion candidates
set wildmode=longest:full,full                            " Completes to longest common match, then cycles through full matches
set wildignore+=*.o,*.obj,*.pyc,*.class                   " Ignores compiled/object files in command-line completion
set wildignore+=*/.git/*,*/node_modules/*,*/__pycache__/* " Ignores common VCS, dependency, and cache directories in completion

set showcmd                                               " Displays incomplete commands in the bottom-right corner
set showmode                                              " Displays the current editor mode (e.g., -- INSERT --)

set updatetime=300                                        " Milliseconds of idle time before CursorHold triggers and swap is written
set timeoutlen=500                                        " Milliseconds to wait for a mapped key sequence to complete

set list                                                  " Displays invisible characters such as tabs and trailing spaces
set listchars=tab:»·,trail:·,extends:>,precedes:<         " Defines how invisible characters are rendered

" Search throughout the project using grep
nnoremap <leader>g :grep!

filetype plugin indent on                           " Enables filetype detection, filetype plugins, and indent scripts

" I type fast, and I have a habit of accidentally typing :W and :Q instead of :w and :q.
" So I just binded :W and :Q to their lowercase counterparts.

command W w
command Q q
command Wq wq
command Qa qa
command Wqa wqa

" Automatically complete parentheses, brackets, braces, and quotes
inoremap ( ()<Left>
inoremap [ []<Left>
inoremap { {}<Left>

inoremap <expr> ) getline('.')[col('.') - 1] == ')' ? "\<Right>" : ")"
inoremap <expr> ] getline('.')[col('.') - 1] == ']' ? "\<Right>" : "]"
inoremap <expr> } getline('.')[col('.') - 1] == '}' ? "\<Right>" : "}"

inoremap <expr> " getline('.')[col('.') - 1] == '"' ? "\<Right>" : '""<Left>'
inoremap <expr> ' getline('.')[col('.') - 1] == "'" ? "\<Right>" : "''<Left>"
inoremap <expr> ` getline('.')[col('.') - 1] == '`' ? "\<Right>" : '``<Left>'

inoremap <expr> <BS> <SID>SmartBackspace()
inoremap <expr> <CR> <SID>SmartEnter()

" In Insert Mode, change the cursor from a block to the thin line. This should
" have no effect on Windows terminals.
let &t_SI = "\e[5 q"
let &t_EI = "\e[2 q"

let transparent_bg = 0

" Make the background transparent. My terminal is transparent and I want to
" keep my background visible.
if transparent_bg
    hi Normal guibg=NONE ctermbg=NONE
endif

" When undodir is enabled, persistent backups are stored in the cwd. This is
" really annoying, so I move them to a dedicated local cache.
for dir in ['~/.vim/backup', '~/.vim/swap', '~/.vim/undo']
    if !isdirectory(expand(dir))
        call mkdir(expand(dir), 'p', 0700)
    endif
endfor

set backupdir=~/.vim/backup// " Directory for backup files (copies of original files before saving)
set directory=~/.vim/swap//   " Directory for swap files (temporary files for unsaved changes and recovery)
set undodir=~/.vim/undo//     " Directory for undo files (persistent undo history across sessions)

set undofile                  " Enable persistent undo (save undo history to files)

set laststatus=2
set statusline=%f\ %m%r%h%w\ [%{&filetype}]\ [%l/%L]\ %p%%

" Global configs for Netrw, Vim's built-in file explorer.
let g:netrw_banner=0
let g:netrw_liststyle=3
let g:netrw_browse_split=0
let g:netrw_winsize = 25
let g:netrw_altv = 1

" Keybinds to navigate Netrw
nnoremap <leader>aq :Explore<CR>
nnoremap <leader>w :Lexplore<CR>
nnoremap <leader>r :Lexplore<CR>

" Ctrl + h/j/k/l: move between windows
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Ctrl + Arrow keys: move between windows
nnoremap <C-Left>  <C-w>h
nnoremap <C-Down>  <C-w>j
nnoremap <C-Up>    <C-w>k
nnoremap <C-Right> <C-w>l

" Detect and follow symlinks
function! FollowSymlink()
    let fname = expand('%')
    if getftype(fname) == 'link'
        let resolvedfile = resolve(fname)
        " Replace current buffer's file with resolved path
        exec 'file ' . fnameescape(resolvedfile)
        " Reload the file from the new path
        edit
    endif
endfunction

" Run this every time a file is opened
autocmd BufReadPost * call FollowSymlink()

" Backspace function that removes brace pairs
function! s:SmartBackspace()
    let line = getline('.')
    let col = col('.')

    if col <= 1
        return "\<BS>"
    endif

    let prev = line[col - 2]
    let next = col <= len(line) ? line[col - 1] : ''

    if (prev == '(' && next == ')') ||
        \ (prev == '[' && next == ']') ||
        \ (prev == '{' && next == '}') ||
        \ (prev == '"' && next == '"') ||
        \ (prev == "'" && next == "'") ||
        \ (prev == '`' && next == '`')
        return "\<Del>\<BS>"
    endif

    return "\<BS>"
endfunction

" Enter function that indents braces
function! s:SmartEnter()
    let line = getline('.')
    let col = col('.')

    let prev = col > 1 ? line[col - 2] : ''
    let next = col <= len(line) ? line[col - 1] : ''

    if (prev == '(' && next == ')') ||
        \ (prev == '{' && next == '}') ||
        \ (prev == '[' && next == ']')
        return "\<CR>\<CR>\<Up>"
    endif

    return "\<CR>"
endfunction

" Terminal mode: Esc to exit to normal mode
set termwinkey=<Esc>
tnoremap <silent> <Esc> <C-\><C-n>

nnoremap <leader>tu :terminal<CR>

" Press Ctrl-P to autocomplete a keyword
set completeopt=menuone,noinsert,noselect
