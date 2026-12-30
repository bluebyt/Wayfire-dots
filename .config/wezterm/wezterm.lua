local wezterm = require 'wezterm'
local act = wezterm.action

return {
  -- Smart tab bar [distraction-free mode]
  hide_tab_bar_if_only_one_tab = true,

  -- Color scheme
  -- https://wezfurlong.org/wezterm/config/appearance.html
  color_scheme = 'Tokyo Night',
  window_background_opacity = 1,
   initial_cols = 70,
   initial_rows = 20,
   
   enable_wayland = false,

  default_cursor_style = 'SteadyUnderline',
  -- Font configuration
  -- https://wezfurlong.org/wezterm/config/fonts.html
  font = wezterm.font('CaskaydiaCove Nerd Font'),
  font_size = 14.0,

  -- Disable ligatures
  -- https://wezfurlong.org/wezterm/config/font-shaping.html
  harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' },

  leader = { key = 'a', mods = 'CMD', timeout_milliseconds = 1000 },
  keys = {
    {
      key = '|',
      mods = 'LEADER|SHIFT',
      action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
    },
    {
      key = '-',
      mods = 'LEADER',
      action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
    },
{
    key = 'c',
    mods = 'CTRL',
    action = wezterm.action_callback(function(window, pane)
        if window:get_selection_text_for_pane(pane) then
            window:perform_action(act.CopyTo('Clipboard'), pane)
        else
            window:perform_action(act.SendKey { key = 'c', mods = 'CTRL' }, pane)
        end
    end),
},
    { 
      key = 'v', 
      mods = 'CTRL',  
      action = act.PasteFrom('Clipboard') 
    },
},
  
}
