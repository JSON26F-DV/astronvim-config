-- AstroVim Mappings Configuration
-- Add this to your user/mappings.lua file or in your main config

return {
  -- Normal mode mappings
  n = {
    -- NAVIGATION
    ["w"] = { "k", desc = "Move up" },
    ["s"] = { "j", desc = "Move down" },

    -- Focus change (window navigation)
    ["<leader>a"] = { "<C-w>h", desc = "Move to left window" },
    ["<leader>s"] = { "<C-w>j", desc = "Move to bottom window" },
    ["<leader>w"] = { "<C-w>k", desc = "Move to top window" },
    ["<leader>d"] = { "<C-w>l", desc = "Move to right window" },

    -- Q as backcursor
    ["q"] = { "b", desc = "Move backward by word" },

    -- 2 and 3 as Home and End
    ["2"] = { "0", desc = "Go to beginning of line" },
    ["3"] = { "$", desc = "Go to end of line" },

    -- Buffer switching
    ["<S-h>"] = { ":bprevious<CR>", desc = "Previous buffer" },
    ["<S-l>"] = { ":bnext<CR>", desc = "Next buffer" },

    -- Splits
    ["<leader>v"] = { ":vsplit<CR>", desc = "Vertical split" },
    ["<leader>b"] = { ":split<CR>", desc = "Horizontal split" },

    -- Nice to have
    ["<leader>k"] = { ":w!<CR>", desc = "Force write" },
    ["<leader>q"] = { ":q!<CR>", desc = "Force quit" },
    ["<leader>x"] = { ":x!<CR>", desc = "Force save and quit" },

    -- Markers (like errors/warnings)
    ["[d"] = { ":cprev<CR>", desc = "Previous quickfix item" },
    ["]d"] = { ":cnext<CR>", desc = "Next quickfix item" },

    -- Undo
    ["1"] = { "u", desc = "Undo" },

    -- Quick fix
    ["<leader>ca"] = { ":copen<CR>", desc = "Open quickfix list" },

    -- Format entire file
    ["<leader>p"] = { "gg=G", desc = "Format entire file" },

    -- File finding (AstroVim has Telescope configured by default)
    -- ["<leader>f"] = { "<cmd>Telescope find_files<CR>", desc = "Find files" },

    -- Clipboard
    ["<C-c>"] = { '"+y', desc = "Copy to system clipboard" },
    ["<C-v>"] = { '"+p', desc = "Paste from system clipboard" },

    -- Terminal
    -- ["<leader>t"] = { ":botright 11split | terminal<CR>", desc = "Open terminal" },

    -- Mason and Lazy shortcuts
     ["<leader>m"] = { ":Mason<CR>", desc = "Open Mason" },
    -- ["<leader>l"] = { ":Lazy<CR>", desc = "Open Lazy" },

    -- Clear search highlights
    -- ["<Esc>"] = { "<cmd>nohlsearch<CR>", desc = "Clear search highlights" },

    -- Prettier formatting (uncomment if you want this)
    -- ["<leader>p"] = { ":!prettier --write %<CR>", desc = "Format with Prettier" },
  },

  -- Insert mode mappings
  i = {
    -- Exit insert mode
    ["jk"] = { "<Esc>", desc = "Exit insert mode" },

    -- Clipboard
    ["<C-c>"] = { '<C-O>"+y', desc = "Copy to system clipboard" },
    ["<C-v>"] = { "<C-R>+", desc = "Paste from system clipboard" },

    -- Backspace word (uncomment if needed)
    -- ["<C-H>"] = { "<C-w>", desc = "Delete word backward" },
  },

  -- Visual mode mappings
  v = {
    -- Stay in visual mode while indenting
    ["<"] = { "<gv", desc = "Indent left and stay in visual mode" },
    [">"] = { ">gv", desc = "Indent right and stay in visual mode" },

    -- Move selected lines
    ["J"] = { ":m '>+1<CR>gv=gv", desc = "Move selection down" },
    ["K"] = { ":m '<-2<CR>gv=gv", desc = "Move selection up" },

    -- Clipboard
    ["<C-c>"] = { '"+y', desc = "Copy selection to system clipboard" },
    ["<C-v>"] = { '"+p', desc = "Paste from system clipboard" },

    -- Toggle comment (AstroVim has Comment.nvim configured by default)
    -- ["<leader>c"] = { "<Plug>(comment_toggle_linewise_visual)", desc = "Toggle comment" },
  },

  -- Terminal mode mappings (optional)
  t = {
    -- Exit terminal mode easily
    ["<Esc>"] = { "<C-\\><C-n>", desc = "Exit terminal mode" },
  },
}
