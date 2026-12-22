"""Vanilla / Core Settings"""
inoremap kj <Esc>
let mapleader = " "

set clipboard=unnamedplus
set number
set cursorline
set laststatus=2
set signcolumn=yes
set scrolloff=8
set updatetime=250

" Indentation
set tabstop=8
set expandtab
set shiftwidth=4
set softtabstop=4
set autoindent

" Search & Splits
set ignorecase
set smartcase
set splitright
set splitbelow

" Persistent undo across restarts
set undofile

if has('termguicolors')
  set termguicolors
endif

autocmd FileType python setlocal omnifunc=python3complete#Complete
au FileType python setlocal formatprg=autopep8\ -

hi Bang ctermfg=red guifg=red ctermbg=white guibg=white
highlight SignColumn ctermbg=black

"""Custom statusline at the bottom"""
set statusline=
set statusline +=%*\ %<%F%*            "full path
set statusline +=%*%m%*                "modified flag
set statusline +=%*%=%5l%*             "current line
set statusline +=%*/%L%*               "total lines
set statusline +=%*%4v\ %*             "virtual column number

"""Plugins: Install with :PlugInstall"""
call plug#begin()
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'nvim-lua/plenary.nvim'
Plug 'mikavilpas/yazi.nvim'
Plug 'hat0uma/csvview.nvim'
Plug 'folke/which-key.nvim'
Plug 'lewis6991/gitsigns.nvim'
Plug 'windwp/nvim-autopairs'
Plug 'nvim-treesitter/nvim-treesitter', { 'branch': 'master', 'do': ':TSUpdate' }
call plug#end()

" Yazi integration (yazi.nvim)
let g:loaded_netrwPlugin = 1
command! -nargs=? -complete=dir Explore Yazi
command! -nargs=? -complete=dir Ex Yazi
cnoreabbrev <expr> explore (getcmdtype() == ':' && getcmdline() ==# 'explore') ? 'Yazi' : 'explore'
cnoreabbrev <expr> ex (getcmdtype() == ':' && getcmdline() ==# 'ex') ? 'Yazi' : 'ex'

lua << LUA_EOF
-- Yazi file explorer
local ok_yazi, yazi = pcall(require, "yazi")
if ok_yazi then
  yazi.setup({
    open_for_directories = true,
  })
end

-- CSV table view with rainbow column colors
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

-- Auto-close brackets and quotes
local ok_pairs, autopairs = pcall(require, "nvim-autopairs")
if ok_pairs then
  autopairs.setup({})
end

-- Treesitter syntax highlighting
local ok_ts, ts_configs = pcall(require, "nvim-treesitter.configs")
if ok_ts then
  ts_configs.setup({
    ensure_installed = {
      "python",
      "lua",
      "bash",
      "json",
      "yaml",
      "toml",
      "markdown",
      "markdown_inline",
      "vim",
      "vimdoc",
    },
    auto_install = false,
    highlight = {
      enable = true,
    },
  })
end

-- Git signs in gutter + inline blame + hunk actions
local ok_gs, gitsigns = pcall(require, "gitsigns")
if ok_gs then
  gitsigns.setup({
    current_line_blame = true,
    current_line_blame_opts = {
      delay = 400,
    },
    on_attach = function(bufnr)
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
      end
      map("n", "<Leader>gp", gitsigns.preview_hunk, "Preview git hunk diff")
      map("n", "<Leader>gs", gitsigns.stage_hunk, "Stage git hunk")
      map("n", "<Leader>gr", gitsigns.reset_hunk, "Reset git hunk")
      map("n", "<Leader>gb", gitsigns.toggle_current_line_blame, "Toggle inline git blame")
      map("n", "<Leader>gn", function() gitsigns.nav_hunk("next") end, "Next git change")
      map("n", "<Leader>gN", function() gitsigns.nav_hunk("prev") end, "Previous git change")
    end,
  })
end

-- Smart project text search: uses rg if installed, else git grep, else grep -rn
local function smart_grep()
  if vim.fn.executable("rg") == 1 then
    vim.cmd("Rg")
  elseif vim.fn.isdirectory(".git") == 1 or vim.fn.system("git rev-parse --is-inside-work-tree 2>/dev/null"):match("true") then
    vim.fn["fzf#vim#grep"]("git grep --line-number --column --color=always -- ''", 1, vim.fn["fzf#vim#with_preview"](), 0)
  else
    vim.fn["fzf#vim#grep"]("grep --color=always --line-number --recursive --exclude-dir=.git -- ''", 0, vim.fn["fzf#vim#with_preview"](), 0)
  end
end

-- General & File Explorer keymaps
vim.keymap.set("n", "<Leader>e", "<cmd>Yazi<CR>", { silent = true, desc = "File explorer (Yazi)" })
vim.keymap.set("n", "<Leader>-", "<cmd>Yazi<CR>", { silent = true, desc = "Open Yazi at current file" })
vim.keymap.set("n", "<Leader>n", "<cmd>Yazi<CR>", { silent = true, desc = "Open Yazi at current file" })
vim.keymap.set("n", "<M-f>", "<cmd>Yazi toggle<CR>", { silent = true, desc = "Toggle last Yazi session" })
vim.keymap.set("n", "<Leader>t", "<cmd>CsvViewToggle<CR>", { silent = true, desc = "Toggle CSV table view" })
vim.keymap.set("n", "<Leader>w", "<cmd>update<CR>", { silent = true, desc = "Save current file" })
vim.keymap.set("n", "<Leader>h", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })

-- Fuzzy Finder (fzf.vim) keymaps
vim.keymap.set("n", "<Leader>ff", "<cmd>Files<CR>", { silent = true, desc = "Find files" })
vim.keymap.set("n", "<Leader>fg", smart_grep, { silent = true, desc = "Search text in project" })
vim.keymap.set("n", "<Leader>fb", "<cmd>Buffers<CR>", { silent = true, desc = "Open buffers" })
vim.keymap.set("n", "<Leader>fr", "<cmd>History<CR>", { silent = true, desc = "Recent files" })
vim.keymap.set("n", "<Leader>fl", "<cmd>BLines<CR>", { silent = true, desc = "Search lines in current file" })

-- Code / Working Directory keymaps
vim.keymap.set("n", "<Leader>cw", "<cmd>Yazi cwd<CR>", { silent = true, desc = "Open Yazi in working directory" })
vim.keymap.set("n", "<Leader>cd", "<cmd>LspDocumentDiagnostics<CR>", { silent = true, desc = "Show LSP diagnostics" })
vim.keymap.set("n", "<Leader>cf", "<cmd>LspDocumentFormat<CR>", { silent = true, desc = "Format document (LSP)" })

-- Filetype-specific keymaps (save before running)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function(ev)
    vim.keymap.set("n", "<F5>", ":update | !python %<CR>", { buffer = ev.buf, silent = true, desc = "Save & run Python file" })
    vim.keymap.set("n", "<F6>", ":update<CR>", { buffer = ev.buf, silent = true, desc = "Save current file" })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "tex", "latex" },
  callback = function(ev)
    vim.keymap.set("n", "<F5>", ":update | !pdflatex %<CR>", { buffer = ev.buf, silent = true, desc = "Save & compile LaTeX (pdflatex)" })
  end,
})

-- Which-Key popup menu (press Space and pause)
local ok_wk, wk = pcall(require, "which-key")
if ok_wk then
  wk.setup({
    delay = 200,
    expand = 0,
  })
  wk.add({
    { "<Leader><Space>", "<Nop>", hidden = true },
    { "<Leader>-", hidden = true },
    { "<Leader>n", hidden = true },
    { "<Leader>f", group = "Find (Fuzzy Search)" },
    { "<Leader>g", group = "Git" },
    { "<Leader>c", group = "Code & Directory" },
  })
  vim.keymap.set("n", "<Leader>?", function()
    wk.show({ global = true })
  end, { silent = true, desc = "Show all keymaps (Which-Key)" })
end
LUA_EOF
