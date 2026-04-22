-- nnoremap <leader>w :silent w \| silent !pkill waybar; waybar &<CR>

vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
  vim.lsp.handlers.hover,
  { border = "rounded" }
)

vim.g.mapleader = " " 
vim.g.maplocalleader = "\\" 
vim.opt.clipboard = "unnamedplus"
vim.opt.formatoptions = "jcq"
vim.o.swapfile = false

vim.keymap.set('t', '<Esc>', [[<c-\><C-n>]])
-- tnoremap <Esc> <C-\><C-n>

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- General settings
vim.opt.number = true -- show line numbers
vim.opt.relativenumber = true -- show relative line numbers
vim.opt.wrap = false -- disable line wrapping
vim.opt.linebreak = true -- wrap at word boundaries if wrapping is on
vim.opt.scrolloff = 5 -- keep 5 lines visible above/below cursor

-- Tabs and indentation 
vim.opt.tabstop = 2 -- number of spaces per TAB 
vim.opt.shiftwidth = 2 -- spaces per indentation level 
vim.opt.expandtab = true -- convert tabs to space
vim.opt.smartindent = true -- smart autoindenting
vim.opt.autoindent = true

-- Search
vim.opt.ignorecase = true -- ignore case when searching
vim.opt.smartcase = true -- but make search case-sensitive if uppercase present
vim.opt.incsearch = true -- incremental search

-- UI
vim.opt.cursorline = true -- highlight current line
vim.opt.termguicolors = true -- enable 24-bit colors
vim.opt.signcolumn = "yes" -- always show sign column
vim.opt.hidden = true -- always show sign column
vim.opt.helpheight = 0 -- this set to zero moves it into a tab

-- xnoremap y y:let @0=@0<CR>


-- Force visual-mode yanks to always be characterwise
vim.keymap.set("x", "y", function()
  -- Perform normal yank
  vim.cmd('normal! y')

  -- Force current register to characterwise
  local reg = vim.v.register
  local val = vim.fn.getreg(reg)
  vim.fn.setreg(reg, val, "v")
end, { noremap = true, silent = true })


-- VIMENTER MEANING THIS WILL EXEC UPON OPENIG NVIM
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		-- silent! avoids spam messages if no doc folders exist
		vim.cmd("silent! helptags ALL")
	end,
})
--
-- vim.g.clipboard = {
-- 	name = "wl-clipboard",
-- 	copy = {
-- 		["+"] = "wl-copy",
-- 		["*"] = "wl-copy",
-- 	},
-- 	paste = {
-- 		["+"] = "wl-paste",
-- 		["*"] = "wl-paste",
-- 	},
-- }


-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim PLUGINS
require("lazy").setup({
	spec = {
		------------------------------------
		{
			"hrsh7th/nvim-cmp",
			dependencies = {
				"hrsh7th/cmp-nvim-lsp",
				"hrsh7th/cmp-buffer",
				"hrsh7th/cmp-path",
				"hrsh7th/cmp-cmdline",
				"L3MON4D3/LuaSnip",
				"saadparwaiz1/cmp_luasnip",
			},
			config = function()
				local cmp = require("cmp")
				cmp.setup({
					snippet = {
						expand = function(args)
							require("luasnip").lsp_expand(args.body)
						end,
					},
					mapping = cmp.mapping.preset.insert({
						["<C-Space>"] = cmp.mapping.complete(),
						["<CR>"] = cmp.mapping.confirm({ select = true }),
						["<Tab>"] = cmp.mapping.select_next_item(),
						["<S-Tab>"] = cmp.mapping.select_prev_item(),
					}),
					sources = cmp.config.sources({
						{ name = "nvim_lsp" },
						{ name = "luasnip" },
					}, {
						{ name = "buffer" },
						{ name = "path" },
					}),
				})
			end,
		},
		------------------------------------

		{
			"nvim-tree/nvim-tree.lua",
			opts = {
				sort = { sorter = "case_sensitive" },
				view = { width = 30 },
				renderer = { group_empty = true },
				filters = { dotfiles = true },
			},
		},
		------------------------------------
		{
			"Mofiqul/vscode.nvim",
			lazy = false,
			priority = 1000,
			config = function()
				vim.cmd([[colorscheme vscode]])
			end,
		},
		------------------------------------
		{
			"numToStr/Comment.nvim",
			lazy = false,
			opts = {
				padding = true, ---Add a space b/w comment and the line
				sticky = true, ---Whether the cursor should stay at its position
				ignore = nil, ---Lines to be ignored while (un)commen
				toggler = { ---LHS of toggle mappings in NORMAL mod
					line = "<leader>/", ---Line-comment toggle keymap
					block = "gbc", ---Block-comment toggle keymap
				},
				opleader = { ---LHS of operator-pending mappings in NORMAL and VISUAL mode
					line = "<leader>/", ---Line-comment keymap
					block = "gb", ---Block-comment keymap
				},
				extra = { ---LHS of extra mappings
					above = "gcO", ---Add comment on the line above
					below = "gco", ---Add comment on the line below
					eol = "gcA", ---Add comment at the end of line
				},
				---Enable keyindings
				---NOTE: If given `false` then the plugin won't create any mappings
				mappings = {
					basic = true, ---Operator-pending mapping; `gcc` `gbc` `gc[count]{motion}` `gb[count]{motion}`
					extra = true, ---Extra mapping; `gco`, `gcO`, `gcA`
				},
				pre_hook = nil, ---Function to call before (un)comment
				post_hook = nil, ---Function to call after (un)comment
			},
		},
		------------------------------------
		{
			"windwp/nvim-autopairs",
			event = "InsertEnter",
			config = true,
			opts = {
				enabled = function(bufnr)
					return true
				end, -- control if auto-pairs should be enabled when attaching t
				disable_filetype = { "TelescopePrompt", "spectre_panel", "snacks_picker_input" },
				disable_in_macro = true, -- disable when recording or executing a macro
				disable_in_visualblock = false, -- disable when insert after visual block mode
				disable_in_replace_mode = true,
				ignored_next_char = [=[[%w%%%'%[%"%.%`%$]]=],
				enable_moveright = true,
				enable_afterquote = true, -- add bracket pairs after quote
				enable_check_bracket_line = true, --- check bracket in same line
				enable_bracket_in_quote = true, --
				enable_abbr = false, -- trigger abbreviation
				break_undo = true, -- switch for basic rule break undo sequence
				check_ts = false,
				map_cr = true,
				map_bs = true, -- map the <BS> key
				map_c_h = false, -- Map the <C-h> key to delete a pair
				map_c_w = false, -- map <c-w> to delete a pair if possible
			},
		},
		------------------------------------
		{
			"akinsho/toggleterm.nvim",
			lazy = true,
			config = true,
			opts = {
				active = true,
				on_config_done = nil,
				-- size can be a number or function which is passed the current terminal
				size = 20,
				open_mapping = [[<c-\>]],
				hide_numbers = true, -- hide the number column in toggleterm buffers
				shade_filetypes = {},
				shade_terminals = true,
				shading_factor = 2, -- the degree by which to darken to terminal colour, default: 1 for dark backgrounds, 3 for light
				start_in_insert = true,
				insert_mappings = true, -- whether or not the open mapping applies in insert mode
				persist_size = false,
				-- direction = 'vertical' | 'horizontal' | 'window' | 'float',
				direction = "float",
				close_on_exit = true, -- close the terminal window when the process exits
				auto_scroll = true, -- automatically scroll to the bottom on terminal output
				shell = nil, -- change the default shell
				-- This field is only relevant if direction is set to 'float'
				float_opts = {
					-- The border key is *almost* the same as 'nvim_win_open'
					-- see :h nvim_win_open for details on borders however
					-- the 'curved' border is a custom border typ
					-- not natively supported but implemented in this plugin.
					-- border = 'single' | 'double' | 'shadow' | 'curved' | ... other options supported by win open
					border = "shadow",
					-- width = <value>,
					-- height = <value>,
					winblend = 0,
					highlights = {
						border = "Normal",
						background = "Normal",
					},
				},
			},
		},
		------------------------------------
    {
      "ErichDonGubler/lsp_lines.nvim",
      opts = {
        max_length = vim.api.nvim_win_get_width(0),
      }
    },
		------------------------------------
		{
			"folke/which-key.nvim",
			event = "VeryLazy",
			opts = {
				preset = "helix", -- your configuration comes here
				-- or leave it empty to use the default settings
				-- refer to the configuration section below
				icons = {
					keys = {
						w = "󰽂",
					},
				},
			},
			-- bind, map
			keys = {
				{ "<leader>w", "<cmd>w!<CR>", desc = "write" },
				{ "<leader>q", "<cmd>q!<CR>", desc = "quit" },
				{ "<leader>c", "<cmd>bd!<cr>", desc = "close current buffer" },
        
				{ "<leader>t", "<cmd>botright split | terminal<cr><cmd>startinsert<cr>", desc = "terminal" },


				{ "<leader>n", "<cmd>bnext<CR>", desc = "next buffer" },
				{ "<leader>N", "<cmd>bNext<CR>", desc = "prev buffer" },

				{ "<leader>h", "<C-w>h", desc = "go left" },
				{ "<leader>l", "<C-w>l", desc = "go right" },
				{ "<leader>k", "<C-w>k", desc = "go up" },
				{ "<leader>j", "<C-w>j", desc = "go down" },

				{ "<leader>H", "<C-w>H", desc = "move left" },
				{ "<leader>L", "<C-w>L", desc = "move right" },
				{ "<leader>K", "<C-w>K", desc = "move up" },
				{ "<leader>J", "<C-w>J", desc = "move down" },
				-- { "<leader>r", "<cmd>!./build.sh<CR>", desc = "build and run" },
				{ "<leader>r", "<cmd>!gcc %:p -o %:t.o; ./t.o<CR>", desc = "build and run" },



				{ "<leader>Nc", "<cmd>edit $MYVIMRC<CR>", desc = "edit init.lua" },
				{ "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "files" },
				-- { "<leader>ll", require("lsp_lines.").toggle, desc = "toggle inline lsp" },


				{ "gm", "%", desc = "go matching pair" },


        -- lsp
        
			},
			---
			---
			-- { "<leader>w", "<cmd>w!<CR>", desc = "write", icon = "󰽂" },
			-- { "<leader>n", "<cmd>bnext<CR>", desc = "next buffer", icon = "󰮱" },
			-- { "<leader>N", "<cmd>bNext<CR>", desc = "prev buffer", icon = "󰮳" },

			plugins = {
				marks = true, -- shows a list of your marks on ' and `
				presets = {
					operators = true, -- adds help for operators like d, y, ...
					motions = true, -- adds help for motions
					text_objects = true, -- help for text objects triggered after entering an operator
					windows = true, -- default bndings on <c-w>
					nav = true, -- misc bindings to work with windows
					z = true, -- bindings for folds, spelling and others prefixed with z
					g = true, -- bindings for prefixed with g
				},
			},
		},
		------------------------------------
		{
			-- TODO: CONFIG IT --
			"akinsho/bufferline.nvim",
			lazy = false,
			opts = {
				options = {
					active = true,

					themable = true, -- whether or not bufferline highlights can be overridden externally
					-- style_preset = preset,
					get_element_icon = nil,
					show_duplicate_prefix = true,
					duplicates_across_groups = true,
					auto_toggle_bufferline = true,
					move_wraps_at_ends = false,
					groups = { items = {}, options = { toggle_hidden_on_enter = true } },
					mode = "buffers", -- set to "tabs" to only show tabpages instead
					numbers = "none", -- can be "none" | "ordinal" | "buffer_id" | "both" | function
					close_command = function(bufnr) -- can be a string | function, see "Mouse actions"
						M.buf_kill("bd", bufnr, false)
					end,
					right_mouse_command = "vert sbuffer %d", -- can be a string | function, see "Mouse actions"
					left_mouse_command = "buffer %d", -- can be a string | function, see "Mouse actions"
					middle_mouse_command = nil, -- can be a string | function, see "Mouse actions"
					indicator = {
						style = "icon", -- can also be 'underline'|'none',
					},
					--- name_formatter can be used to change the buffer's label in the bufferline.
					--- Please note some names can/will break the
					--- bufferline so use this at your discretion knowing that it has
					--- some limitations that will *NOT* be fixed.
					name_formatter = function(buf) -- buf contains a "name", "path" and "bufnr"
						-- remove extension from markdown files for example
						if buf.name:match("%.md") then
							return vim.fn.fnamemodify(buf.name, ":t:r")
						end
					end,
					max_name_length = 18,
					max_prefix_length = 15, -- prefix used when a buffer is de-duplicated
					truncate_names = true, -- whether or not tab names should be truncated
					tab_size = 18,
					diagnostics = "nvim_lsp",
					diagnostics_update_in_insert = false,
					diagnostics_indicator = diagnostics_indicator,
					-- NOTE: this will be called a lot so don't do any heavy processing here
					custom_filter = custom_filter,
					offsets = {
						{
							filetype = "undotree",
							text = "Undotree",
							highlight = "PanelHeading",
							padding = 1,
						},
						{
							filetype = "NvimTree",
							text = "Explorer",
							highlight = "PanelHeading",
							padding = 1,
						},
						{
							filetype = "DiffviewFiles",
							text = "Diff View",
							highlight = "PanelHeading",
							padding = 1,
						},
						{
							filetype = "flutterToolsOutline",
							text = "Flutter Outline",
							highlight = "PanelHeading",
						},
						{
							filetype = "lazy",
							text = "Lazy",
							highlight = "PanelHeading",
							padding = 1,
						},
					},
					color_icons = true, -- whether or not to add the filetype icon highlights
					show_close_icon = false,
					show_tab_indicators = true,
					persist_buffer_sort = true, -- whether or not custom sorted buffers should persist
					-- can also be a table containing 2 custom separators
					-- [focused and unfocused]. eg: { '|', '|' }
					separator_style = "thin",
					enforce_regular_tabs = false,
					always_show_bufferline = false,
					hover = {
						enabled = false, -- requires nvim 0.8+
						delay = 200,
						reveal = { "close" },
					},
					sort_by = "id",
					debug = { logging = false },
				},
			},
		},
		------------------------------------
		{
			"ckipp01/stylua-nvim",
		},
		------------------------------------

		{
			"nvim-lualine/lualine.nvim",
			requires = { "nvim-tree/nvim-web-devicons" },
			opts = {
				options = {
					icons_enabled = true,
					theme = "auto",
					component_separators = { left = "", right = "" },
					section_separators = { left = "", right = "" },

					disabled_filetypes = {
						statusline = {},
						winbar = {},
					},

					ignore_focus = {},
					always_divide_middle = true,
					always_show_tabline = true,
					globalstatus = false,
					refresh = {
						statusline = 1000,
						tabline = 1000,
						winbar = 1000,
						refresh_time = 16, -- ~60fps

						events = {
							"WinEnter",
							"BufEnter",
							"BufWritePost",
							"SessionLoadPost",
							"FileChangedShellPost",
							"VimResized",
							"Filetype",
							"CursorMoved",
							"CursorMovedI",
							"ModeChanged",
						},
					},
				},

				sections = {
					lualine_a = { "mode" },
					lualine_b = { "branch", "diff", "diagnostics" },
					lualine_c = { "filename" },
					lualine_x = { "encoding", "fileformat", "filetype" },
					lualine_y = { "progress" },
					lualine_z = { "location" },
				},

				inactive_sections = {
					lualine_a = {},
					lualine_b = {},
					lualine_c = { "filename" },
					lualine_x = { "location" },
					lualine_y = {},
					lualine_z = {},
				},

				tabline = {},
				winbar = {},
				inactive_winbar = {},
				extensions = {},
			},
    },		
		------------------------------------
	},

	checker = { 
    enabled = true,
    notify = false,
  },
})

-- require("lspconfig").lua_ls.setup({
--   cmd = { "lua-language-server" },  -- Nix puts it in PATH, so this works
--   filetypes = { "lua" },
--   settings = {
--     Lua = {
--       runtime = { version = "LuaJIT" },
--       workspace = { checkThirdParty = false },
--       diagnostics = { globals = { "vim" } },
--     },
--   },
-- })

if vim.fn.executable("clangd") == 1 then
	vim.lsp.config["clangd"] = {
		cmd = { "clangd" },
		filetypes = { "c", "cpp" },
	}
	vim.lsp.enable("clangd")

	-- optional: minimal keymaps for LSP actions
	local opts = { noremap = true, silent = true }
	-- TODO: to trzeba przenieść do wchichkey na global nie tylko do clangd
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
	vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
	vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
	vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, opts)
	vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, opts)
	vim.keymap.set("n", "<leader>lo", vim.lsp.buf.implementation, opts)
end

if vim.fn.executable("lua-language-server") == 1 then
	vim.lsp.start({
		name = "lua-language-server",
		cmd = { "lua-language-server" },
		root_dir = vim.fs.dirname(vim.fs.find({ ".git", ".luarc.json", ".luacheckrc" }, { upward = true })[1]),
		filetypes = { "lua" },


	})
end

-- vim.diagnostic.config({
-- 	virtual_text = true,
-- 	signs = true,
-- 	underline = true,
-- 	update_in_insert = false,
-- })

--
-- vim.diagnostic.config({
--   virtual_text = {
--     prefix = "●",  -- or some icon
--     spacing = 2,
--   },
--   signs = true,
--   underline = true,
--   update_in_insert = false,
--   severity_sort = true,
-- })
--
--
--
--

-- weź to na góre ładnie daj potem
vim.keymap.set(
  "",
  "<Leader>ll",
  require("lsp_lines").toggle,
  { desc = "Toggle lsp_lines" }
)


vim.api.nvim_create_user_command("Help", function(opts)
  vim.cmd("tab help " .. opts.args)
end, { nargs = "*" })

-- Replace :help with :Help
vim.cmd("cabbrev help Help")


-- custom lua fucntions
function gcc()
    vim.cmd("!gcc -o out " .. vim.api.nvim_buf_get_name(0))
end

