-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- Theme
config.window_decorations = 'NONE'

config.font = wezterm.font 'GohuFont uni14 Nerd Font Mono'
-- This is where you actually apply your config choices.

-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28
-- config.initial_cols = 1000
-- config.initial_rows = 1000

-- or, changing the font size and color scheme.
config.font_size = 10.4


config.color_scheme = "AdventureTime"
local mythemes = {
"Bamboo Multiplex",
"Atlas (base16)",
"VWbug (terminal.sexy)",
"VisiBlue (terminal.sexy)",
"Batman" ,
"Bitmute (terminal.sexy)",
"Black Metal (base16)",
"Black Metal (Bathory) (base16)",
"Black Metal (Burzum) (base16)",
"Breath (Gogh)",
"Broadcast",
"Catch Me If You Can (terminal.sexy)",
"Canvased Pastel (terminal.sexy)",
"Chalk",
"Ciapre",
"Color Star (terminal.sexy)",
"City Streets (terminal.sexy)",
"darkmatrix",
"darkermatrix",
"Darktooth (base16)",
"Deafened (terminal.sexy)",
"Default (dark) (terminal.sexy)",
"Derp (terminal.sexy)",
"DjangoRebornAgain",
}

config.color_scheme = mythemes[math.random(#mythemes)]
config.adjust_window_size_when_changing_font_size = false


-- no sounds please
config.audible_bell = "Disabled"

config.animation_fps = 24 
config.cursor_blink_rate = 500 
config.default_cursor_style = 'BlinkingBlock'

-- Finally, return the configuration to wezterm:
config.enable_tab_bar = false
config.default_prog = { "bash", "-l", "-c", "zellij" }
config.window_close_confirmation = "NeverPrompt"

config.enable_kitty_graphics = true

local mux = wezterm.mux

wezterm.on('gui-startup', function(cmd)
  local tab, pane, window = mux.spawn_window(cmd or {})
  window:gui_window():maximize()
end)

return config
