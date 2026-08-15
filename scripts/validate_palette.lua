local light = require("tool_io.palette")
local dark = require("tool_io.palette_dark")

local expected = {
  ["DEFAULT"] = "#1F1F28",
  ["white"] = "#FEFEFF",
  ["body.light"] = "#EAEAEF",
  ["body.dark"] = "#040010",
  ["steel.50"] = "#F8F8FF",
  ["steel.100"] = "#E7E7FF",
  ["steel.200"] = "#D8D8DE",
  ["steel.300"] = "#C8C8D0",
  ["steel.400"] = "#A8A8BD",
  ["steel.500"] = "#8E8EA9",
  ["steel.600"] = "#4A4A65",
  ["steel.700"] = "#2A2A55",
  ["steel.800"] = "#1F1F28",
  ["steel.850"] = "#1D1D2A",
  ["steel.900"] = "#14141A",
  ["steel.950"] = "#040010",
  ["blue.300"] = "#6AB8FE",
  ["blue.400"] = "#42A2F7",
  ["blue.500"] = "#2788E2",
  ["magenta.500"] = "#DE4368",
  ["green.400"] = "#E8FEE5",
  ["green.500"] = "#7FE5AE",
  ["yellow.400"] = "#F5E762",
  ["yellow.500"] = "#E0C154",
  ["red.500"] = "#FD9FB6",
}

local function lookup(value, path)
  for key in path:gmatch("[^.]+") do
    value = value[tonumber(key) or key]
  end
  return value
end

local light_approved = {}
for path, value in pairs(expected) do
  assert(lookup(light.official, path) == value, string.format("official palette mismatch at %s", path))
  light_approved[value] = true
end

local editor = {
  green = "#3F957E",
  yellow = "#EBD82B",
}

for name, value in pairs(editor) do
  assert(light[name] == value, string.format("editor palette mismatch at %s", name))
  light_approved[value] = true
end

local function validate(value, path, approved)
  if type(value) == "table" then
    for key, entry in pairs(value) do
      validate(entry, string.format("%s.%s", path, key), approved)
    end
  elseif type(value) == "string" and value:match("^#%x%x%x%x%x%x$") then
    assert(approved[value], string.format("unapproved color at %s: %s", path, value))
  end
end

validate(light, "light", light_approved)

local dark_expected = {
  bg = "#15101A",
  fg = "#8E8EA9",
  bright_fg = "#ACB0D0",
  accent = "#2788E2",
  selection = "#6AB8FE",
  urgent = "#DE4368",
  red = "#FD9FB6",
  blue = "#42A2F7",
  background = "#15101A",
  foreground = "#8E8EA9",
  cursor = "#E7E7FF",
  selection_background = "#2788E2",
  selection_foreground = "#D8D8DE",
  color0 = "#2A2A55",
  color1 = "#FD9FB6",
  color2 = "#E8FEE5",
  color3 = "#E0C154",
  color4 = "#2788E2",
  color5 = "#DE4368",
  color6 = "#42A2F7",
  color7 = "#8E8EA9",
  color8 = "#4A4A65",
  color9 = "#DE4368",
  color10 = "#7FE5AE",
  color11 = "#F5E762",
  color12 = "#6AB8FE",
  color13 = "#BD88E7",
  color14 = "#E8FEE5",
  color15 = "#D8D8DE",
}

local dark_approved = {}
for name, value in pairs(dark_expected) do
  assert(dark.source[name] == value, string.format("dark palette mismatch at %s", name))
  dark_approved[value] = true
end

validate(dark, "dark", dark_approved)

assert(light.mode == "light" and light.name == "tool-io-light", "invalid light variant metadata")
assert(dark.mode == "dark" and dark.name == "tool-io-dark", "invalid dark variant metadata")
assert(#light.terminal == 16 and #dark.terminal == 16, "terminal palettes must contain 16 colors")

print("tool.io Neovim light and dark palette validation passed")
