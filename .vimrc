set nocompatible
filetype plugin indent on
syntax on
set encoding=utf-8
set backspace=indent,eol,start
set hidden
set relativenumber
set number
set showcmd
set laststatus=2
set wildmenu
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent
set smartindent
set incsearch
set hlsearch
set ignorecase
set smartcase
set scrolloff=8
set sidescrolloff=8
set clipboard=unnamed
set updatetime=300
set confirm
set nobackup
set splitright
set splitbelow
set noswapfile
set linebreak
set breakindent
set termguicolors
colorscheme sorbet
set path+=**
function! TabLabel(tabnr)
  let buflist = tabpagebuflist(a:tabnr)
  let winnr = tabpagewinnr(a:tabnr)
  let bufname = bufname(buflist[winnr - 1])

  if empty(bufname)
    return '[No Name]'
  endif

  let parent = fnamemodify(bufname, ':h:t')
  let tail = fnamemodify(bufname, ':t')
  let mod = getbufvar(buflist[winnr - 1], '&modified') ? ' +' : ''

  if empty(parent) || parent ==# '.'
    return tail . mod
  endif
  return parent . '/' . tail . mod
endfunction

function! MyTabline()
  let s = ''
  let current = tabpagenr()
  let total = tabpagenr('$')

  for i in range(1, total)
    let hl = (i == current) ? '%#TabLineSel#' : '%#TabLine#'
    let s .= hl . '%' . i . 'T ' . i . ': ' . TabLabel(i) . ' '
  endfor

  let s .= '%#TabLineFill#%T'
  return s
endfunction

set tabline=%!MyTabline()

