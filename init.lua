
-- Set <space> as the leader key
-- See `:h mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '

-- OPTIONS
--
-- See `:h vim.o`
-- NOTE: You can change these options as you wish!
-- For more options, you can see `:h option-list`
-- To see documentation for an option, you can use `:h 'optionname'`, for example `:h 'number'`
-- (Note the single quotes)

vim.o.number = true -- Show line numbers in a column.

-- Show line numbers relative to where the cursor is.
-- Affects the 'number' option above, see `:h number_relativenumber`.
vim.o.relativenumber = true

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:h 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cursorline = true -- Highlight the line where the cursor is on.
vim.o.scrolloff = 10 -- Keep this many screen lines above/below the cursor.
vim.o.list = true -- Show <tab> and trailing spaces.

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s). See `:h 'confirm'`
vim.o.confirm = true

-- KEYMAPS
--
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`

-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')

-- AUTOCOMMANDS (EVENT HANDLERS)
--
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.on_yank()
  end,
})

-- USER COMMANDS: DEFINE CUSTOM COMMANDS
--
-- See `:h nvim_create_user_command()` and `:h user-commands`

-- Create a command `:GitBlameLine` that print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
  local line_number = vim.fn.line('.') -- Get the current line number. See `:h line()`
  local filename = vim.api.nvim_buf_get_name(0)
  print(vim.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }):wait().stdout)
end, { desc = 'Print the git blame for the current line' })



-- PLUGINS
--
-- See `:h :packadd`, `:h vim.pack`

-- Add the "nohlsearch" package to automatically disable search highlighting after
-- 'updatetime' and when going to insert mode.
vim.cmd('packadd! nohlsearch')

-- Install third-party plugins via "vim.pack.add()".
vim.pack.add({
  -- Quickstart configs for LSP
  'https://github.com/neovim/nvim-lspconfig',
  -- Fuzzy picker
  'https://github.com/ibhagwan/fzf-lua',
  -- Autocompletion
  'https://github.com/nvim-mini/mini.completion',
  -- Enhanced quickfix/loclist
  'https://github.com/stevearc/quicker.nvim',
  -- Git integration
  'https://github.com/lewis6991/gitsigns.nvim',
  -- Git nvim-web-devicons
  'https://github.com/nvim-tree/nvim-web-devicons',
  'Civitasv/cmake-tools.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
})


vim.lsp.enable('clangd')

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    require('nvim-web-devicons').setup({ default = true; })
    require('fzf-lua').setup { fzf_colors = true; }
    require('mini.completion').setup {}
    require('quicker').setup {}
    require('gitsigns').setup {}
    require('cmake-tools').setup({cmake_build_directory = "build", })-- Standard SFML build path
  end,
})

-- ==========================================================================
-- 4. KEYMAPS / SHORTCUTS (Controlling the editor)
-- ==========================================================================
-- 'n' means Normal Mode (when you aren't actively typing text).
-- '<leader>' is your trigger key. By default, it is the Backslash key (\).
-- '<cmd>...<cr>' runs an internal command and presses Enter (<cr>) automatically.

-- Press \ + f + f to open a list of files in your project and fuzzy search them
vim.keymap.set('n', '<leader>ff', '<cmd>FzfLua files<cr>', { desc = 'Fuzzy find files' })

-- Press \ + f + g to search for a specific word across all text in your project
vim.keymap.set('n', '<leader>fg', '<cmd>FzfLua live_grep<cr>', { desc = 'Search text in project' })

-- Press \ + c + g to let CMake scan your project configuration files (Run this first!)
vim.keymap.set('n', '<leader>cg', '<cmd>CMakeGenerate<cr>', { desc = 'CMake: Generate build files' })

-- Press \ + c + b to compile/build your C++ source code into a runnable application
vim.keymap.set('n', '<leader>cb', '<cmd>CMakeBuild<cr>', { desc = 'CMake: Build C++ project' })

-- Press \ + c + r to execute your compiled project and launch your SFML game window
vim.keymap.set('n', '<leader>cr', '<cmd>CMakeRun<cr>', { desc = 'CMake: Run game window' })

-- IA SUGGESTED CONFIG
-- -- ====================================================================
-- Neovim Vanilla Config for C++ / SFML (No Plugin Managers)
-- ====================================================================

-- 1. General Editor Settings
local opt = vim.opt
opt.number = true            -- Show line numbers
opt.relativenumber = true    -- Relative line numbers for easier jumping
opt.tabstop = 4              -- 4 spaces per tab
opt.shiftwidth = 4           -- Indentation width
opt.expandtab = true         -- Turn tabs into spaces
opt.smartindent = true       -- Smart auto-indenting
opt.termguicolors = true     -- Enable 24-bit RGB colours

-- 2. Advanced Code Highlighting (Tree-sitter)
-- Neovim has built-in Tree-sitter support for high-quality syntax coloring
vim.cmd('syntax on')
vim.cmd('filetype plugin indent on')

-- 3. Automatic Formatting on Save (Uses clang-format)
-- This automatically triggers the 'clang-format' tool whenever you save a C++ file
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = { "*.cpp", "*.hpp", "*.h", "*.c" },
    callback = function()
        -- Save current cursor position
        local view = vim.fn.winsaveview()
        
        -- Run clang-format on the entire file silently
        vim.cmd("%!clang-format")
        
        -- Restore cursor position (prevents jumping)
        vim.fn.winrestview(view)
    end,
})

-- 4. Fast Compile & Run SFML Shortcut
-- Pressing F5 saves, splits the window, compiles, and runs your SFML application
vim.api.nvim_set_keymap('n', '<F5>', ':w<CR>:vsplit<CR>:term g++ -std=c++17 % -o %< -lsfml-graphics -lsfml-window -lsfml-system && ./%<<CR>', { noremap = true, silent = true })
