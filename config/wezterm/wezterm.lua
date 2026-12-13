-- WezTerm (https://wezterm.org). macOS, Linux and Windows.
-- Changes are picked up as soon as this file is saved.
local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

config.color_scheme = 'Dracula (Official)'

-- font: WezTerm bundles JetBrains Mono and Nerd Font symbols, so none is set here
config.font_size = 13

-- tab bar: plain, at the bottom, hidden while there's only one tab
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true

config.window_padding = { left = 6, right = 6, top = 4, bottom = 4 }
config.scrollback_lines = 20000
config.audible_bell = 'Disabled'
config.hide_mouse_cursor_when_typing = true
config.default_cursor_style = 'SteadyBlock'
-- orange block cursor: Dracula's orange, with the background color for the text under it
config.colors = {
  cursor_bg = '#ffb86c',
  cursor_border = '#ffb86c',
  cursor_fg = '#282a36',
}

-- left Option acts as Alt, for the Alt shortcuts in tmux, zellij and the shell;
-- right Option still types special characters
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- copy on select: by default WezTerm only fills the primary selection, which
-- macOS and Windows don't have, so also copy to the system clipboard
config.mouse_bindings = {
  {
    event = { Up = { streak = 1, button = 'Left' } },
    mods = 'NONE',
    action = act.CompleteSelectionOrOpenLinkAtMouseCursor 'ClipboardAndPrimarySelection',
  },
  { -- double-click selects a word
    event = { Up = { streak = 2, button = 'Left' } },
    mods = 'NONE',
    action = act.CompleteSelection 'ClipboardAndPrimarySelection',
  },
  { -- triple-click selects a line
    event = { Up = { streak = 3, button = 'Left' } },
    mods = 'NONE',
    action = act.CompleteSelection 'ClipboardAndPrimarySelection',
  },
}

-- Windows: open Git Bash instead of cmd.exe
if wezterm.target_triple:find('windows') then
  for _, bash in ipairs({
    'C:\\Program Files\\Git\\bin\\bash.exe',
    wezterm.home_dir .. '\\AppData\\Local\\Programs\\Git\\bin\\bash.exe',
  }) do
    local f = io.open(bash, 'r')
    if f then
      f:close()
      config.default_prog = { bash, '--login', '-i' }
      break
    end
  end
end

return config
