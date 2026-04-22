-- Read the docs: https://www.lunarvim.org/docs/configuration
-- Example configs: https://github.com/LunarVim/starter.lvimjj
-- Video Tutorials: https://www.youtube.com/watch?v=sFA9kX-Ud_c&list=PLhoH5vyxr6QqGu0i7tt_XoVK9v-KvZ3m6
-- Forum: https://www.reddit.com/r/lunarvim/
-- Discord: https://discord.com/invite/Xb9B4Ny

vim.o.guifont = "Source Code Pro:h14"

vim.opt.relativenumber = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.autoindent= true;
vim.opt.cindent = true;
vim.opt.formatoptions = "jcq"

lvim.plugins = {
  'Mofiqul/vscode.nvim'
}

-- Define a function to toggle auto-save
function ToggleAutoSave()
  if vim.g.auto_save_enabled == nil then
    vim.g.auto_save_enabled = false
  end

  if vim.g.auto_save_enabled then
    -- Disable auto-save
    vim.cmd("autocmd! TextChanged,TextChangedI")
    vim.g.auto_save_enabled = false
    print("Auto-save disabled")
  else
    -- Enable auto-save
    vim.cmd("autocmd TextChanged,TextChangedI * silent write")
    vim.g.auto_save_enabled = true
    print("Auto-save enabled")
  end
end

-- Create a command to toggle auto-save
vim.api.nvim_create_user_command('AS', ToggleAutoSave, {})


lvim.colorscheme = "vscode"
-- Settings in LunarVim configuration
vim.opt.timeoutlen = 100 -- Faster key repeat for movements
vim.opt.ttimeoutlen = 0  -- Disable terminal key sequence delay

lvim.lsp.automatic_servers_installation = false
-- lvim.lsp.automatic_configuration.skipped_servers /
--
-- add `pyright` to `skipped_servers` list
vim.list_extend(lvim.lsp.automatic_configuration.skipped_servers, { "tsserver", "typescript-language-server" })
-- remove `jedi_language_server` from `skipped_servers` lis


lvim.keys.insert_mode["<C-l>"] = "<cmd>lua vim.lsp.buf.signature_help()<CR>"

-- In lv-config.lua
-- lvim.keys.normal_mode["<leader>r"] = ":w<CR>:!g++ % -o %< && ./%<<CR>"
--
-- leader r to run the build command
lvim.keys.normal_mode["<leader>r"] =
":w<CR>:!./build.sh<CR>"
-- ":w<CR>:!cd .. && mkdir -p build && gcc -Iinclude -o build/out $(find src/ -name '*.c') && ./build/out && cd ./src<CR>"

-- Create a variable to store the command
-- vim.g.my_stored_command = ""

-- Create a command to set the command
-- vim.api.nvim_create_user_command("SetR",
--   function(opts)
--     vim.g.my_stored_command = opts.args
--     print("(spacja + r) : " .. vim.g.my_stored_command)
--   end,
--   { nargs = 1, desc = "Store a command to run with <leader>r" }
-- )

-- lvim.builtin.telescope.defaults = {
--   layout_strategy = "vertical", -- or "horizontal"
--   layout_config = {
--     vertical = {
--       width = 0.9,
--       height = 0.9,
--       preview_height = 0.4,
--     },
--     horizontal = {
--       preview_width = 0.9,
--     },
--   },
-- }
-- lvim.builtin.telescope.defaults.layout_config.width = 0.1
-- lvim.builtin.telescope.defaults.layout_config.preview_cutoff = 75
lvim.builtin.telescope.pickers = {
  diagnostics = {
    previewer = false, -- disables preview pane for diagnostics
  },
}

lvim.keys.normal_mode["gl"] = "<cmd>LspLog<CR>"
lvim.keys.normal_mode["<leader>ga"] = "<cmd>lua vim.lsp.buf.code_action()<CR>"
