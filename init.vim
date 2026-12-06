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

lua << EOF
require("load")
require("plugin")
require("lsp")
require("autocmd")
require("shortcut")
require("llm")
EOF

au BufNewFile,BufRead *.s,*.S set filetype=arm " arm = armv6/7

set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz

set undofile
set undodir=~/.vim/undo

au BufNewFile,BufRead *.wgsl set filetype=wgsl

xnoremap d "_d

vnoremap < <gv
vnoremap > >gv
nnoremap ciw "_ciw

highlight LspInlayHint guibg=#707772

autocmd FileType markdown setlocal wrap
autocmd FileType markdown setlocal linebreak

set tabstop=2
set shiftwidth=2
set softtabstop=0
set noexpandtab
