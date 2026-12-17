if $TERM_PROGRAM != "Apple_Terminal"
    set termguicolors
endif
syntax on

set nostartofline
set number
set mouse=a
set noswapfile
set nowrap
set hlsearch
set clipboard+=unnamedplus
set noshowmode
set cursorline
set guicursor=n-v-c:block,i:ver25
set foldmethod=syntax
set conceallevel=1
set tabstop=2
set shiftwidth=2
set softtabstop=0
set noexpandtab
set relativenumber
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz
set undofile
set undodir=~/.vim/undo

lua << EOF
require("load")
require("autocmd")
require("shortcut")
EOF

au BufNewFile,BufRead *.s,*.S set filetype=arm " arm = armv6/7
au BufNewFile,BufRead *.wgsl set filetype=wgsl
autocmd FileType markdown setlocal wrap
autocmd FileType markdown setlocal linebreak

xnoremap d "_d

vnoremap < <gv
vnoremap > >gv
nnoremap ciw "_ciw

highlight LspInlayHint guibg=#707772
