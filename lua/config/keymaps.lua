local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
map({'n', 'v'}, '<;>', ':', { desc = 'Enter command mode' }) 

map({'n', 'i', 'v'}, '<C-s>', '<cmd>write<CR>', { desc = 'Save file' })
map('n', '<C-q>', '<cmd>quit<CR>', { desc = 'Quit' })
map('n', '<C-x>', '<cmd>x<CR>', { desc = 'Save and Quit' })

-- window split & close
map('n', '<Leader>wh', '<cmd>split<CR><C-w>w', { desc = 'Split horizontal' })
map('n', '<Leader>wv', '<cmd>vsplit<CR><C-w>w', { desc = 'Split vertical' })
map('n', '<Leader>wc', '<cmd>close<CR>', { desc = 'Close current window' })

-- resize window
map('n', '<C-Up>', '<cmd>resize -2<CR>', { silent = true, desc = 'Resize window up' })
map('n', '<C-Down>', '<cmd>resize +2<CR>', { silent = true, desc = 'Resize window down' })
map('n', '<C-Left>', '<cmd>vertical resize -2<CR>', { silent = true, desc = 'Resize window left' })
map('n', '<C-Left>', '<cmd>vertical resize +2<CR>', { silent = true, desc = 'Resize window right' })
