local wezterm = require 'wezterm'
local act = wezterm.action

local config = {}

config.initial_cols = 117  -- number of columns (width)
config.initial_rows = 27   -- number of rows (height)


config.font = wezterm.font_with_fallback {
  'JetBrains Mono',
  'SF Mono',
}
config.font_size = 9.5
config.line_height = 1.0

config.color_scheme = 'OneDark (base16)'

config.window_background_opacity = 0.90
config.text_background_opacity = 1.0

config.window_close_confirmation = 'NeverPrompt'


config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = true
config.tab_bar_at_bottom = false

config.inactive_pane_hsb = {
  saturation = 0.8,
  brightness = 0.7,
}

config.tab_max_width = 28
config.show_new_tab_button_in_tab_bar = true


config.window_padding = {
  left = 10,
  right = 10,
  top = 8,
  bottom = 6,
}


config.launch_menu = {
  {
    label = 'Local Bash',
    args = { 'bash', '-l' },
  },
  {
    label = 'SSH',
    args = { 'ssh', 'root@yourDomain.com' },
  },
}


config.default_prog = { 'bash', '-l' }


config.keys = {
  { key = 'Tab', mods = 'NONE', action = act.SendKey { key = 'i', mods = 'CTRL' } },

  -- New tab
  { key = 't', mods = 'CTRL|SHIFT', action = act.SpawnTab 'CurrentPaneDomain' },

  -- Tab switching
  { key = 'Tab', mods = 'CTRL', action = act.ActivateTabRelative(1) },
  { key = 'Tab', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },

  -- Close tab
  { key = 'w', mods = 'CTRL|SHIFT', action = act.CloseCurrentTab { confirm = true } },

  -- Split panes
  { key = 'd', mods = 'CTRL|SHIFT', action = act.SplitHorizontal },
  { key = 'D', mods = 'CTRL|SHIFT', action = act.SplitVertical },

  -- SSH shortcut
  {
    key = 's',
    mods = 'CTRL|SHIFT',
    action = act.SpawnCommandInNewTab {
      args = { 'ssh', 'root@yourDomain.com' },
    },
  },
}


table.insert(config.keys, {
  key = 'n',
  mods = 'CTRL|SHIFT',
  action = act.SwitchToWorkspace {
    name = 'default',
  },
})

table.insert(config.keys, {
  key = 'p',
  mods = 'CTRL|SHIFT',
  action = act.PromptInputLine {
    description = 'Workspace name',
    action = wezterm.action_callback(function(window, pane, line)
      if line then
        window:perform_action(
          act.SwitchToWorkspace { name = line },
          pane
        )
      end
    end),
  },
})



wezterm.on('format-tab-title', function(tab)
  local title = tab.active_pane.title
  local bg = '#282c34'
  local fg = '#abb2bf'

  if title:match('ssh') or title:match('panel') then
    bg = '#3e4451'
  end

  return {
    { Background = { Color = bg } },
    { Foreground = { Color = fg } },
    { Text = ' ' .. title .. ' ' },
  }
end)


wezterm.on('format-tab-title', function(tab)
  local pane = tab.active_pane
  local title = pane.title
  local bg = '#282c34'
  local fg = '#abb2bf'

  if pane.domain_name ~= 'local' then
    bg = '#3e2a2a'
    fg = '#e06c75'
  end

  return {
    { Background = { Color = bg } },
    { Foreground = { Color = fg } },
    { Text = ' ' .. title .. ' ' },
  }
end)





return config

