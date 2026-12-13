" All system-wide defaults are set in $VIMRUNTIME/debian.vim and sourced by
" the call to :runtime you can find below.  If you wish to change any of those
" settings, you should do it in this file (/etc/vim/vimrc), since debian.vim
" will be overwritten everytime an upgrade of the vim packages is performed.
" It is recommended to make changes after sourcing debian.vim since it alters
" the value of the 'compatible' option.

" Disable netrw at the very start of init.vim (recommended by nvim-tree.lua)
let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1

" This line should not be removed as it ensures that various options are
" properly set to work with the Vim-related packages available in Debian.
runtime! debian.vim

" NeoBundle Scripts-----------------------------
if has('vim_starting')  
  set runtimepath+=~/.config/nvim/vim/bundle/neobundle.vim/
  set runtimepath+=~/.config/nvim/vim
endif

let neobundle_readme=expand('~/.config/nvim/vim/bundle/neobundle.vim/README.md')

if !filereadable(neobundle_readme)  
  echo "Installing NeoBundle..."
  echo ""
  silent !mkdir -p ~/.config/nvim/vim/bundle
  silent !git clone https://github.com/Shougo/neobundle.vim ~/.config/nvim/vim/bundle/neobundle.vim/
  let g:not_finsh_neobundle = "yes"
endif

call neobundle#begin(expand('$HOME/.config/nvim/vim/bundle'))  

NeoBundleFetch 'Shougo/neobundle.vim'

NeoBundle 'tpope/vim-surround.git'
NeoBundle 'jlanzarotta/bufexplorer.git'
"NeoBundle 'mattn/emmet-vim.git'
NeoBundle 'Yggdroot/indentLine.git'
NeoBundle 'mustache/vim-mustache-handlebars.git'
"NeoBundle 'scrooloose/nerdtree.git'
"NeoBundle 'nvim-tree/nvim-web-devicons'
NeoBundle 'nvim-tree/nvim-tree.lua'
NeoBundle 'kien/rainbow_parentheses.vim.git'
"NeoBundle 'majutsushi/tagbar.git'
NeoBundle 'vim-airline/vim-airline.git'
NeoBundle 'vim-airline/vim-airline-themes.git'
NeoBundle 'tpope/vim-fugitive.git'
NeoBundle 'fatih/vim-go.git'
NeoBundle 'pangloss/vim-javascript.git'
NeoBundle 'tomasr/molokai.git'
NeoBundle 'ellisonleao/gruvbox.nvim'
NeoBundle 'ekalinin/Dockerfile.vim.git'
NeoBundle 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
NeoBundle 'junegunn/fzf.vim'
NeoBundle 'leafgarland/typescript-vim.git'
NeoBundle 'rust-lang/rust.vim.git'
NeoBundle 'tsandall/vim-rego.git'
NeoBundle 'hashivim/vim-terraform'
"NeoBundle 'https://github.com/ludovicchabant/vim-gutentags.git'
NeoBundle 'https://github.com/romainl/vim-cool.git'
"NeoBundle 'neoclide/coc.nvim', 'release', { 'build': { 'others': 'git checkout release' } }
NeoBundle 'neoclide/coc.nvim', 'release'
NeoBundle 'uarun/vim-protobuf.git'
NeoBundle 'AlexvZyl/nordic.nvim', 'main'
NeoBundle 'kdheepak/lazygit.nvim'
NeoBundle 'habamax/vim-godot'
NeoBundle 'tomtom/tcomment_vim'
NeoBundle 'nvim-treesitter/nvim-treesitter', { 'rev': 'main' }
"
"
"NeoBundle 'HerringtonDarkholme/yats.vim.git'
"NeoBundle 'tomlion/vim-solidity.git'

"NeoBundle 'Shougo/deoplete.nvim.git'

" ------------------------------------
" THIS IS WHERE YOUR PLUGINS WILL COME
" ------------------------------------

call neobundle#end()  
filetype plugin indent on

" If there are uninstalled bundles found on startup,
" this will conveniently prompt you to install them.
NeoBundleCheck  

"End NeoBundle Scripts-------------------------

" execute pathogen#infect()

set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2
"set relativenumber
set nu

set cursorline

"autocmd FileType python setlocal tabstop=3 expandtab shiftwidth=3
"autocmd FileType yaml setlocal tabstop=2 expandtab shiftwidth=2
"autocmd FileType yml setlocal tabstop=2 expandtab shiftwidth=2
"nnoremap <silent> <leader>ff :Files<CR>

" Use 2 spaces instead of 4 when pressing Tab in Rust (.rs) files.
" Disable rust.vim's default recommended style (which forces 4-space indents)
" and explicitly configure 2-space indentation for Rust buffers.
let g:rust_recommended_style = 0
augroup rust_indent
  autocmd!
  autocmd FileType rust setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab
augroup END

" Use 2 spaces instead of 4 when pressing Tab in Python (.py) files.
" Disable Neovim's default python_recommended_style (which forces 4-space indents)
" and explicitly configure 2-space indentation for Python buffers.
let g:python_recommended_style = 0
augroup python_indent
  autocmd!
  autocmd FileType python setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab
augroup END

set backupdir=~/.vimbackup
set directory=~/.vimbackup

set hlsearch

set laststatus=2

set spell spelllang=en_au

"colorscheme nordic
"set background=light "dark
"colorscheme gruvbox
colorscheme molokai


" Uncomment the next line to make Vim more Vi-compatible
" NOTE: debian.vim sets 'nocompatible'.  Setting 'compatible' changes numerous
" options, so any other options should be set AFTER setting 'compatible'.
"set compatible

" Vim5 and later versions support syntax highlighting. Uncommenting the next
" line enables syntax highlighting by default.
if has("syntax")
  syntax on
endif

" If using a dark background within the editing area and syntax highlighting
" turn on this option as well
"set background=dark

" Uncomment the following to have Vim jump to the last position when
" reopening a file
"if has("autocmd")
"  au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
"endif

" Uncomment the following to have Vim load indentation rules and plugins
" according to the detected filetype.
"if has("autocmd")
  "filetype plugin indent on
"endif

" The following are commented out as they cause vim to behave a lot
" differently from regular Vi. They are highly recommended though.
"set showcmd		" Show (partial) command in status line.
"set showmatch		" Show matching brackets.
"set ignorecase		" Do case insensitive matching
"set smartcase		" Do smart case matching
set incsearch		" Incremental search
"set autowrite		" Automatically save before commands like :next and :make
"set hidden		" Hide buffers when they are abandoned
"set mouse=a		" Enable mouse usage (all modes)

set autoindent

set path+=**

" Source a global configuration file if available
if filereadable("/etc/vim/vimrc.local")
  source /etc/vim/vimrc.local
endif

"draw line at col 80
let &colorcolumn=join(range(81,999),",")
let &colorcolumn="80,".join(range(400,999),",")

"let g:deoplete#enable_at_startup = 1
"call deoplete#custom#option({
"\	'smart_case': v:true,
"\	'auto_complete': v:true
"\})

"python providers
let g:python3_host_prog="/usr/bin/python3"
let g:python_host_prog="/usr/bin/python"

"indentLine
set list lcs=tab:\|\ 

command F Files

"racer
"set hidden
"let g:racer_cmd="/home/cmlee/.cargo/bin/racer"
"let g:racer_experimental_completer=1
"let g:racer_insert_paren=1

"airline
"let g:airline_left_sep = '▶'
"let g:airline_right_sep = '◀'
"let g:airline#extensions#tagbar#enabled = 1
let g:airline#extensions#virtualenv#enabled = 1
let g:airline#extensions#gutentags#enabled = 1

"au BufRead,BufNewFile *.handlebars,*.hbs set ft=html syntax=handlebars
"let g:mustache_abbreviations = 1

"fugitive
"set statusline+=%{fugitive#statusline()}

"autocmd FileType javascript :set makeprg=jshint\ %

"disable parenthesis matching
let g:loaded_matchparen=1

"for typescript
"let g:typescript_compiler_binary = 'tsc'
"let g:typescript_compiler_options = ''
"
"for GO
"let g:go_fmt_autosave = 0

autocmd FileType typescript :set makeprg=tsc\ %
autocmd FileType gdscript,gdshader let b:coc_root_patterns = ['project.godot', '.godot']

autocmd QuickFixCmdPost [^1]* nested cwindow
autocmd QuickFixCmdPost 1* nested lwindow

"Disable all conceallevels
set conceallevel=0
let g:vim_json_syntax_conceal=-1
let g:indentLine_conceallevel=0

"let NERDTreeIgnore = ['^tags$', '^.*\.pyc$', '^.*\.class$', 'node_modules', 'dist', 'target']
"let g:NERDTreeWinPos = "right"

"let g:tagbar_type_typescript = {
"  \ 'ctagstype': 'typescript',
"  \ 'kinds': [
"    \ 'c:classes',
"    \ 'n:modules',
"    \ 'f:functions',
"    \ 'v:variables',
"    \ 'v:varlambdas',
"    \ 'm:members',
"    \ 'i:interfaces',
"    \ 'e:enums',
"  \ ]
"\ }

let $FZF_DEFAULT_COMMAND='ag -l -g ""'
set rtp+=~/.fzf

command Fz Files
command! -nargs=* -complete=dir TreeToggle NvimTreeToggle <args>
command! -nargs=* -complete=dir Browse NvimTreeToggle <args>
command! -nargs=* Outline CocList outline <args>
"
" setup mapping to call :LazyGit
nnoremap <silent> <leader>gg :LazyGit<CR>
nnoremap <silent> <leader>ff :Files<CR>
nnoremap <silent> <leader>ag :Ag<CR>

" GoTo code navigation (coc.nvim)
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Show symbol documentation in preview window (falls back to built-in K)
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction
nnoremap <silent> K :call ShowDocumentation()<CR>

" Fuzzy-search symbols in current buffer / workspace (coc.nvim)
nnoremap <silent> <leader>o :<C-u>CocList outline<CR>
nnoremap <silent> <leader>s :<C-u>CocList symbols<CR>

" Scroll coc.nvim floating documentation popups with <C-f> (down) and <C-b> (up)
nnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
nnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"
inoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(1)\<cr>" : "\<Right>"
inoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(0)\<cr>" : "\<Left>"
vnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
vnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"

set nospell

" for treesitter main branch
lua << EOF
  local ts = require('nvim-treesitter')

  -- Equivalent to `ensure_installed` + `sync_install = false`
  ts.install({
    "c", "lua", "vim", "vimdoc", "query",
    "markdown", "markdown_inline",
    "gdscript", "godot_resource", "gdshader",
  })

  -- Equivalent to `highlight = { enable = true }` + `auto_install = true`
  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      -- Start highlighting if parser is already installed
      if pcall(vim.treesitter.start, args.buf) then
        return
      end

      -- Otherwise auto-install if a parser is available for this filetype
      local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
      if lang and vim.list_contains(ts.get_available(), lang) then
        ts.install({ lang }):await(function()
          if vim.api.nvim_buf_is_valid(args.buf) then
            pcall(vim.treesitter.start, args.buf)
          end
        end)
      end
    end,
  })

  -- nvim-tree.lua setup
  local ok_nvim_tree, nvim_tree = pcall(require, 'nvim-tree')
  if ok_nvim_tree then
    nvim_tree.setup({
      git = {
        enable = true,
      },
      renderer = {
        add_trailing = true,
        highlight_git = 'name',
        icons = {
          git_placement = 'after',
          show = {
            file = false,
            folder = false,
            folder_arrow = false,
            git = true,
            modified = false,
            diagnostics = false,
            bookmarks = false,
          },
          glyphs = {
            git = {
              unstaged  = 'M',
              staged    = 'S',
              unmerged  = 'U',
              renamed   = 'R',
              untracked = '?',
              deleted   = 'D',
              ignored   = '!',
            },
          },
        },
      },
      filters = {
        git_ignored = true, -- press I inside nvim-tree to toggle gitignored files
        custom = { '^tags$', '\\.pyc$', '\\.class$', '^node_modules$', '^dist$', '^target$' },
      },
    })
  end
EOF

