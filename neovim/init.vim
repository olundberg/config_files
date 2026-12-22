"""Vanilla"""
imap kj <Esc>
let mapleader = " "
set clipboard=unnamedplus
set number
set laststatus=2
set tabstop=8
set expandtab
set shiftwidth=4
set softtabstop=4
set autoindent
autocmd FileType python setlocal omnifunc=python3complete#Complete
au FileType python setlocal formatprg=autopep8\ -
hi Bang ctermfg=red guifg=red ctermbg=white guibg=white
highlight SignColumn ctermbg=black
:set backspace=indent,eol,start
"Custom better statusline at the bottom
set statusline=
set statusline +=%*\ %<%F%*            "full path
set statusline +=%*%m%*                "modified flag
set statusline +=%*%=%5l%*             "current line
set statusline +=%*/%L%*               "total lines
set statusline +=%*%4v\ %*             "virtual column number
au FileType netrw nmap <buffer> h -
au FileType netrw nmap <buffer> l <CR>

"""Plug: Install with :PlugInstall"""
call plug#begin()
Plug 'preservim/nerdtree'
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'APZelos/blamer.nvim'
"Plug 'kevinhwang91/rnvimr'  " Ranger in Vim
Plug 'nvim-lua/plenary.nvim'
Plug 'mikavilpas/yazi.nvim'
Plug 'hat0uma/csvview.nvim'
Plug 'folke/which-key.nvim'
call plug#end()


let g:ranger_explorer_keymap_edit    = '<C-o>'
let g:ranger_explorer_keymap_tabedit = '<C-t>'

" Plugin: Blamer
let g:blamer_enabled=1
hi Blamer ctermfg=darkgrey

" Yazi integration (yazi.nvim)
let $VISUAL = 'nvim'
let $EDITOR = 'nvim'
let g:NERDTreeHijackNetrw = 0
let g:loaded_netrwPlugin = 1
command! -nargs=? -complete=dir Explore Yazi
command! -nargs=? -complete=dir Ex Yazi
cnoreabbrev <expr> explore (getcmdtype() == ':' && getcmdline() ==# 'explore') ? 'Yazi' : 'explore'
cnoreabbrev <expr> ex (getcmdtype() == ':' && getcmdline() ==# 'ex') ? 'Yazi' : 'ex'

lua << LUA_EOF
local ok, yazi = pcall(require, "yazi")
if ok then
  yazi.setup({
    open_for_directories = true,
  })
end

local ok_csv, csvview = pcall(require, "csvview")
if ok_csv then
  csvview.setup({
    view = {
      display_mode = "border",
    },
  })
  local col_colors = {
    { fg = "#61afef", ctermfg = "cyan" },
    { fg = "#98c379", ctermfg = "green" },
    { fg = "#e5c07b", ctermfg = "yellow" },
    { fg = "#c678dd", ctermfg = "magenta" },
    { fg = "#56b6c2", ctermfg = "lightcyan" },
    { fg = "#e06c75", ctermfg = "red" },
    { fg = "#d19a66", ctermfg = "lightyellow" },
    { fg = "#7aa2f7", ctermfg = "lightblue" },
    { fg = "#b4f9f8", ctermfg = "lightgreen" },
  }
  for i, hl in ipairs(col_colors) do
    vim.api.nvim_set_hl(0, "CsvViewCol" .. (i - 1), hl)
  end
end

-- Keymaps with human-readable descriptions (shown by which-key.nvim)
vim.keymap.set("n", "<Leader>-", "<cmd>Yazi<CR>", { silent = true, desc = "Open Yazi at current file" })
vim.keymap.set("n", "<Leader>e", "<cmd>Yazi<CR>", { silent = true, desc = "Open Yazi file explorer" })
vim.keymap.set("n", "<Leader>n", "<cmd>Yazi<CR>", { silent = true, desc = "Open Yazi at current file" })
vim.keymap.set("n", "<Leader>cw", "<cmd>Yazi cwd<CR>", { silent = true, desc = "Open Yazi in working directory" })
vim.keymap.set("n", "<M-f>", "<cmd>Yazi toggle<CR>", { silent = true, desc = "Toggle last Yazi session" })
vim.keymap.set("n", "<Leader>t", "<cmd>CsvViewToggle<CR>", { silent = true, desc = "Toggle CSV table view (colors + alignment)" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function(ev)
    vim.keymap.set("n", "<F5>", ":!python %<CR>", { buffer = ev.buf, silent = true, desc = "Run current Python file" })
    vim.keymap.set("n", "<F6>", ":update<CR>", { buffer = ev.buf, silent = true, desc = "Save current file" })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "tex", "latex" },
  callback = function(ev)
    vim.keymap.set("n", "<F5>", ":!pdflatex %<CR>", { buffer = ev.buf, silent = true, desc = "Compile LaTeX with pdflatex" })
  end,
})

local ok_wk, wk = pcall(require, "which-key")
if ok_wk then
  wk.setup({
    expand = 5,
  })
  wk.add({
    { "<Leader><Space>", "<Nop>", hidden = true },
  })
  vim.keymap.set("n", "<Leader>?", function()
    wk.show({ global = true })
  end, { silent = true, desc = "Show all keymaps (Which-Key)" })
end
LUA_EOF
