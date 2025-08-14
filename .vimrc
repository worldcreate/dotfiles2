set number
set relativenumber
set hlsearch
set expandtab
set laststatus=2
set autoindent
set ruler
set cursorline
set hidden
set incsearch
set showmatch
set smartindent
set t_Co=256
syntax enable

if has('termguicolors')
  set termguicolors
endif

set background=dark


" Plugin directory is optional
call plug#begin()

" Declare the list of plugins.
Plug 'sainnhe/everforest'
Plug 'lambdalisue/vim-fern'
Plug 'simeji/winresizer'
Plug 'ctrlpvim/ctrlp.vim'

" List ends here. Plugins become visible to Vim after this call.
call plug#end()

colorscheme everforest

let s:file_fg='RoyalBlue3'
let s:file_bg='LightSkyBlue3'
let s:status_bg='DarkSlateGray'
let s:status_fg='skyblue1'

let s:normal_bg='LightSeaGreen'
let s:normal_fg='DarkSlateBlue'
let s:insert_bg='RoyalBlue'
let s:insert_fg='white'
let s:visual_bg='coral'
let s:visual_fg='white'
let s:replace_bg='LightGoldenrod1'
let s:replace_fg='black'

execute 'hi User1 gui=bold guibg='.s:status_bg.' guifg='.s:status_fg

execute 'hi User2 gui=bold guibg='.s:normal_bg.' guifg='.s:normal_fg
execute 'hi User6 gui=bold guibg='.s:file_bg.' guifg='.s:normal_bg

execute 'hi User3 gui=bold guibg='.s:insert_bg.' guifg='.s:insert_fg
execute 'hi User7 gui=bold guibg='.s:file_bg.' guifg='.s:insert_bg

execute 'hi User4 gui=bold guibg='.s:visual_bg.' guifg='.s:visual_fg
execute 'hi User8 gui=bold guibg='.s:file_bg.' guifg='.s:visual_bg

execute 'hi User5 gui=bold guibg='.s:replace_bg.' guifg='.s:replace_fg
execute 'hi User9 gui=bold guibg='.s:file_bg.' guifg='.s:replace_bg

execute 'hi User10 gui=bold guibg='.s:file_bg.' guifg='.s:file_fg
execute 'hi User11 gui=bold guibg='.s:status_bg.' guifg='.s:file_bg

let s:file_info_bg='MediumPurple1'
let s:line_info_bg='MediumPurple'
let s:right_info_fg='gray100'

"line
execute 'hi User12 gui=bold guibg='.s:line_info_bg.' guifg='.s:right_info_fg
execute 'hi User13 gui=bold guibg='.s:file_info_bg.' guifg=MediumPurple'

"file
execute 'hi User14 gui=bold guibg='.s:file_info_bg.' guifg='.s:right_info_fg
execute 'hi User15 gui=bold guibg='.s:file_info_bg.' guifg=MidnightBlue'
execute 'hi User16 gui=bold guibg='.s:status_bg.' guifg='.s:file_info_bg

execute 'hi StatusLineNC gui=bold guibg='.s:status_bg.' guifg='.s:status_fg
execute 'hi StatusLineTerm gui=bold guibg='.s:status_bg.' guifg='.s:status_fg
execute 'hi StatusLineTermNC gui=bold guibg='.s:status_bg.' guifg='.s:status_fg


let s:mode_map = {
      \     'n': 'NORMAL', 'i': 'INSERT', 'R': 'REPLACE', 'v': 'VISUAL', 'V': 'V-LINE', "\<C-v>": 'V-BLOCK',
      \     'c': 'COMMAND', 's': 'SELECT', 'S': 'S-LINE', "\<C-s>": 'S-BLOCK', 't': 'TERMINAL'
      \   }

let s:mode_color_map = {
      \     'n': '2', 'i': '3', 'R': '4', 'v': '5', 'V': '5', "\<C-v>": '5',
      \     'c': '5', 's': '3', 'S': '3', "\<C-s>": '3', 't': '5'
      \   }

let s:l_sep=''
let s:r_sep=''
let s:r_sep2=''

function! ModeStr() abort
  let l:c = get(s:mode_color_map, mode(), '1')
  let l:separete_c = l:c + 4

  return '%#User'.l:c.'# '.get(s:mode_map, mode(), '').' '.'%#User'.l:separete_c.'#'.s:l_sep
endfunction

function! GetStatusLine() abort
  let l:s = ModeStr().'%#User10# %m%{expand(''%'')}%R %#User11#'.s:l_sep.'%1*'
  let l:s = l:s.'%='
  let l:s.='%#User16#'.s:r_sep.'%#User14# %y %#User15#'.s:r_sep2.'%#User14# [%{&fileencoding}] %#User15#'.s:r_sep2.'%#User14# [%{&fileformat}] '
  let l:s.='%#User13#'.s:r_sep.'%#User12# %l/%L:%c u%02B '
  return l:s
endfunction

set statusline=%!GetStatusLine()



" =========== keymaps ==========
"
nnoremap <ESC><ESC> :nohl<CR>


" =========== plugin ==========

" -------- winresizer --------
let g:winresizer_start_key = '<C-T>'
