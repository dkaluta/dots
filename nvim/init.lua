local vim = vim
local g = vim.g
local wo = vim.wo
local set = vim.opt

require("config.lazy")

g.neovide_cursor_animation_lenght = 0.0
g.neovide_cursor_trail_size = 0
g.neovide_cursor_animate_in_insert_mode = false

g.neovide_scroll_animation_length = 0.0
g.neovide_scroll_animation_far_lines = 0

g.neovide_position_animation_length = 0.0

set.termguicolors = true
set.tabstop = 4
set.shiftwidth = 4
set.softtabstop = 4
set.expandtab = true
set.autoindent = true
wo.number = true
set.colorcolumn = "80"
vim.o.mouse = "a"
set.cursorline = true
set.ttyfast = true

vim.cmd [[colorscheme monokai-pro]]
