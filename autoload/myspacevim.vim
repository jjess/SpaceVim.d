function! myspacevim#before() abort
	" 
	" leader map
	" by default in SpaceVim
	" leader is '\'
	"let g:mapleader = "\<Space>"
	let g:mapleader = ','
	let g:maplocalleader = ','

	" correcciones para el color de fondo
	" https://stackoverflow.com/questions/4325682/vim-colorschemes-not-changing-background-color
	"set t_Co=256
	"set background=dark
	"colorscheme mustang
	"highlight Normal ctermbg=NONE
	"highlight nonText ctermbg=NONE

	" 20230608 JES
	"if exists('+termguicolors')
	"	let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
	"	let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
	"	set termguicolors
	"endif


	" onedark colorscheme darker
	let g:onedark_termcolors=256
	"let g:onedark_termcolors=16
	let g:onedark_config = {
		\ 'style': 'darker',
		\ 'toggle_style_key': '<leader>ts',
		\ 'ending_tildes': v:true,
		\ 'diagnostics': {
			\ 'darker': v:false,
			\ 'background': v:false,
			\ },
	\}

	""onedark#set_highlightark.vim override: Set a custom background color in the terminal
	"if (has("autocmd") && !has("gui_running"))
	"  augroup colors
	"    autocmd!
	"    let s:background = { "gui": "#282C34", "cterm": "235", "cterm16": "0" }
	"    autocmd ColorScheme * call onedark#set_highlight("Normal", { "bg": s:background }) "No `fg` setting
	"  augroup END
	"endif


endfunction

function! myspacevim#after() abort
	" establecer working directory
	autocmd vimenter * silent! lcd %:p:h

	" esto da errores con Magit (VIMAagit)
	"autocmd BufEnter * lcd %:p:h

	" correcciones para el color de fondo
	" https://stackoverflow.com/questions/4325682/vim-colorschemes-not-changing-background-color
	"set t_Co=256
	"set background=dark
	"colorscheme mustang
	"highlight Normal ctermbg=NONE
	"highlight nonText ctermbg=NONE

	" 20230608 JES
	"if exists('+termguicolors')
	"	let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
	"	let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
	"	set termguicolors
	"endif


	" mouse
        set mouse=a
        set ttymouse=xterm2

"*****************************************************************************
"" Mappings
"*****************************************************************************

"" Split
noremap <Leader>h :<C-u>split<CR>
noremap <Leader>v :<C-u>vsplit<CR>

"**********************************
"BufExplorer Plugin
map <silent> <F4> :BufExplorer<CR>
"**********************************

" *********************
" Plugin Configuration
" *********************
" nerdtree
""map <F12> :NERDTree <CR>
""imap <F12> <ESC>:NERDTree <CR>
""map <S-F12> :NERDTreeClose <CR>
""imap <S-F12> :NERDTreeClose <CR>
map <F12> :NERDTreeFind <CR>
"map <F2> <ESC>:NERDTree <CR><INS>
"let NERDTreeWinSize=35
" CWD is never changed by the NERD tree
"let NERDTreeChDirMode=2
"let NERDTreeWinPos="left"
let NERDTreeShowBookmarks=1
let NERDTreeShowFiles=1
"let NERDTreeHighlightCursorline=0
set autochdir
"**********************************

"**********************************
" cursor shape in terminal (putty)

if &term =~ '^xterm\|rxvt'
    " solid underscore
    let &t_SI .= "\<Esc>[4 q"
    " solid block
    let &t_EI .= "\<Esc>[2 q"
    " 1 or 0 -> blinking block
    " 3 -> blinking underscore
    " Recent versions of xterm (282 or above) also support
    " 5 -> blinking vertical bar
    " 6 -> solid vertical bar
endif

let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"

" yukimemi/futago.vim
" google gemini api
let g:futago_chat_path = expand('~/.cache/futago/chat')
let g:futago_history_db = expand('~/.cache/futago/db/history.db')
let g:futago_log_file = expand('~/.cache/futago/log/futago.log')

" VIMagit
"https://github.com/jreybert/vimagit
map <silent> <F5> :Magit<CR>

endfunction


