" QueryVS Neovim config -> ~/.config/nvim/init.vim
" Dependencies vimplug,[nodejs,npm for neoclide/coc.nvim plugin] 
" 
"
" you can change terminal font for Neotree is working with icons.
" https://www.nerdfonts.com/font-downloads
" use this icons or while don`t show icon, change font type
" ctrl+t open terminal, ctrl+c new tab, ctrl+x close tab
" ctrl+left,right prev,next tab
"


set encoding=utf-8
set expandtab ts=4 sw=4 ai
call plug#begin('~/.config/nvim/plugged')

Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-tree/nvim-web-devicons' 
Plug 'MunifTanjim/nui.nvim' 
Plug 'junegunn/vim-easy-align'
" Plug 'scrooloose/nerdtree'
Plug 'tpope/vim-fugitive'
Plug 'nvim-neo-tree/neo-tree.nvim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
" Plug 'tpope/vim-fugitive'
" Plug 'sheerun/vim-polyglot'
" Plug 'dense-analysis/ale'
" Plug 'junegunn/fzf', {'do': { -> fzf#install() }}
" Plug 'BurntSushi/ripgrep'
" Plug 'vim-airline/vim-airline'
Plug 'tpope/vim-commentary'
Plug 'catppuccin/nvim', { 'as': 'catppuccin' }
Plug 'ellisonleao/glow.nvim'

call plug#end()

" autocmd VimEnter * if argc() == 0 && !exists("s:std_in") | NERDTree | endif
autocmd BufWinEnter * Neotree 
autocmd VimEnter * Neotree 
autocmd StdinReadPre * let s:std_in=1
" autocmd VimEnter,BufWinEnter * NerdTreeToggle
" let NERDTreeMapOpenInTab='\t'
" let g:NERDTreeMapOpenInTab='\<CR>'
" let NERDTreeQuitOnOpen = 0
" let g:NERDTreeAutoCloseOnSingleFile = 1
" let g:NERDTreeRespectAutoClose = 0

set number
" enable tab complete
inoremap <silent><expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <silent><expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" set keyboard SHORTCUTS  """"""""""""""""""""""""""""""
inoremap <silent><expr> <CR> pumvisible() ? coc#_select_confirm() : "\<CR>"
nnoremap <C-j> :vertical resize +10<CR>
nnoremap <C-h> :vertical resize -10<CR>
nnoremap <C-l> :resize +10<CR>
nnoremap <C-k> :resize -10<CR>
nnoremap <C-Left> :tabprevious<CR>
nnoremap <C-Right> :tabnext<CR>
nnoremap <C-c> :tabclose<CR>
nnoremap <C-t> :term<CR>
nnoremap <C-s> :new<CR>
nnoremap <C-v> :vnew<CR>

nnoremap <C-n> :Neotree<CR>

""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" lua code""""""""""""""""""""""""""""""""""
" require("catppuccin").setup()
" vim.cmd [[colorscheme catppuccin-mocha]]

""""""""""""""""""

""""""""""""" Set with lua """""""""""""""""""""
lua << EOF
vim.g.catppuccin_flavour = "latte" -- "mocha", "macchiato", "frappe"

require("catppuccin").setup({
    flavour = "frappe", -- latte, frappe, macchiato, mocha
    transparent_background = true,
    term_colors = true,
    no_italic = true,
    no_bold = false,

    styles = {
        comments = { "italic" },
        keywords = {},
        functions = {},
        strings = {},
        variables = {},
    },

    color_overrides = {
        frappe = {
            base = "#1b1f1f",
            mantle = "#1b1f1f",
            crust = "#151818",
            text = "#d3d1c8",
            subtext1 = "#c0ba9f",
            overlay2 = "#928e78",
            surface2 = "#706c54",
            surface1 = "#5f5b47",
            surface0 = "#49473a",
            lavender = "#8dbf27", -- cursor highlight-ish tone
            rosewater = "#a37d2e",
            peach = "#c48b33",
            green = "#789d22",
            teal = "#4c8a7a",
            sky = "#5ea19c",
        },
    },
    custom_highlights = function(colors)
        return {
            Cursor = { bg = "#8dbf27", fg = "#1b1f1f" },
            Visual = { bg = "#3b4737" },
            LineNr = { fg = "#5e5e56" },
            CursorLineNr = { fg = "#c9c9b2", bold = true },
            Comment = { fg = "#A8A8A8", italic = true },
            Function = { fg = "#a37d2e" },
            Keyword = { fg = "#ba8f6a", bold = true },
            String = { fg = "#8ea56b" },
        }
    end,
})

vim.cmd.colorscheme("catppuccin")

require("neo-tree").setup({
  window = {
    width = 30,
    mappings = {
      ["t"] = function(state)
        local node = state.tree:get_node()
        if node.type ~= "file" then
          print("select file")
          return
        end

        local current_tab = vim.api.nvim_get_current_tabpage()
        vim.cmd("tabnew")
        vim.cmd("edit " .. node.path)
        vim.api.nvim_set_current_tabpage(current_tab)
        vim.cmd("Neotree focus")
      end,
    },
  },
  filesystem = {
    filtered_items = {
      visible = true,
    },
  },

  default_component_configs = {
    icon = {
      folder_closed = "",
      folder_open = "",
      folder_empty = "",
      folder_empty_open = "",
    },
  },
  highlight_groups = {
    NeoTreeDirectoryIcon = { fg = "#8dbf27" },
    NeoTreeDirectoryName = { fg = "#8dbf27" },
    NeoTreeDirectoryOpenedName = { fg = "#a2d846" },
    NeoTreeRootName = { fg = "#c0ba9f", bold = true },
  }
})

vim.api.nvim_set_hl(0, "NeoTreeDirectoryIcon", { fg = "#ba8f6a"})
vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { fg = "#d9a77c" , bold = true })

-- vim.api.nvim_set_hl(0, "NeoTreeDirectoryIconNormal", { fg = "#8dbf27" })
-- vim.api.nvim_set_hl(0, "NeoTreeDirectoryIconVisible", { fg = "#8dbf27" })
-- vim.api.nvim_set_hl(0, "NeoTreeDirectoryIconOpened", { fg = "#a2d846" })
-- vim.api.nvim_set_hl(0, "NeoTreeDirectoryNameOpened", { fg = "#a2d846" })
vim.api.nvim_set_hl(0, "NeoTreeRootName", { fg = "#c0ba9f", bold = true })

EOF
"""""""""""""""""""""""""""""""""""""""""""""

noremap <silent><expr> <CR> pumvisible() ? coc#_select_confirm() : "\<CR>"

