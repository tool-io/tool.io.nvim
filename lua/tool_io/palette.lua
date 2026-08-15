local official = {
  transparent = "transparent",
  current = "currentColor",
  DEFAULT = "#1F1F28",
  white = "#FEFEFF",

  body = {
    light = "#EAEAEF",
    dark = "#040010",
  },

  steel = {
    [50] = "#F8F8FF",
    [100] = "#E7E7FF",
    [200] = "#D8D8DE",
    [300] = "#C8C8D0",
    [400] = "#A8A8BD",
    [500] = "#8E8EA9",
    [600] = "#4A4A65",
    [700] = "#2A2A55",
    [800] = "#1F1F28",
    [850] = "#1D1D2A",
    [900] = "#14141A",
    [950] = "#040010",
  },

  blue = {
    [300] = "#6AB8FE",
    [400] = "#42A2F7",
    [500] = "#2788E2",
  },

  magenta = {
    [500] = "#DE4368",
  },

  green = {
    [400] = "#E8FEE5",
    [500] = "#7FE5AE",
  },

  yellow = {
    [400] = "#F5E762",
    [500] = "#E0C154",
  },

  red = {
    [500] = "#FD9FB6",
  },
}

local editor = {
  green = "#3F957E",
  yellow = "#EBD82B",
}

return {
  official = official,
  mode = "light",
  name = "tool-io-light",
  none = "NONE",

  background = official.white,
  white = official.white,
  cursor_background = official.steel[950],
  cursor_foreground = official.white,
  canvas = official.steel[50],
  surface = official.body.light,
  surface_blue = official.steel[100],
  border = official.steel[200],
  border_strong = official.steel[300],
  text = official.steel[600],
  text_muted = official.steel[500],
  text_strong = official.steel[700],
  ink = official.steel[950],

  blue = official.blue[500],
  cyan = official.blue[300],
  green = editor.green,
  yellow = editor.yellow,
  orange = editor.yellow,
  red = official.red[500],
  pink = official.magenta[500],
  magenta = official.magenta[500],

  accent = official.blue[500],
  accent_foreground = official.steel[950],
  danger = official.red[500],
  diff_add_background = official.green[400],
  diff_text_background = official.steel[100],
  yank = official.blue[400],
  visual_background = official.steel[100],

  terminal = {
    official.steel[950],
    official.red[500],
    editor.green,
    editor.yellow,
    official.blue[500],
    official.magenta[500],
    official.blue[300],
    official.steel[600],
    official.steel[500],
    official.red[500],
    editor.green,
    editor.yellow,
    official.blue[400],
    official.magenta[500],
    official.blue[300],
    official.steel[950],
  },
}
