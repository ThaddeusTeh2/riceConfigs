local wezterm = require("wezterm")

wezterm.on("gui-startup", function(cmd)
  local mux = wezterm.mux

  local tab1, pane1, window1 = mux.spawn_window{}
  pane1:send_text("fastfetch\n")

  local tab2, pane2, window2 = mux.spawn_window{}
  pane2:send_text("htop\n")

  local tab3, pane3, window3 = mux.spawn_window{}
  pane3:send_text("tty-clock -c -s -C 7\n")
end)

return {
  font = wezterm.font("JetBrainsMono Nerd Font"),
  font_size = 13.5,
  color_scheme = "Builtin Solarized Dark",
  window_background_opacity = 0.50,
  macos_window_background_blur = 30,
  enable_tab_bar = false,
  colors = {
    background = "#000000",
    foreground = "#F8C8DC",
  },
}
