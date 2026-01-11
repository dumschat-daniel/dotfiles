local wezterm = require("wezterm")

config = wezterm.config_builder()


config.default_cursor_style = "SteadyBlock"
config.automatically_reload_config = true
config.window_close_confirmation = "NeverPrompt"
config.adjust_window_size_when_changing_font_size = false
config.window_decorations = "RESIZE"
config.check_for_updates = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.font_size = 12.5
config.font = wezterm.font("JetBrains Mono", { weight = "Bold" })
config.enable_tab_bar = false
config.window_padding = {
	left = 15,
	right = 3,
	top = 5,
	bottom = 3,
}

config.background = {
	{
		source = {
			File = "/Users/daniel/.config/img/dark-desert.jpg",
		},
		hsb = {
			hue = 1.0,
			saturation = 1.02,
			brightness = 0.25,
		},
		
		width = "100%",
		height = "100%",
	},
	{
		source = {
			Color = "#282c35",
		},
		width = "100%",
		height = "100%",
		opacity = 0.55,
		-- opacity = 0.75,
		-- opacity = 1,
	},
}

return config