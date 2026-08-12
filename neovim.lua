local theme_file = vim.fn.expand("~/.config/omarchy/current/theme/colors.toml")
local palette = {}

local handle = io.open(theme_file, "r")
if handle then
  for line in handle:lines() do
    local key, value = line:match("^%s*([%w_]+)%s*=%s*[\"']([^\"']+)[\"']")
    if key and value then
      palette[key] = value
    end
  end
  handle:close()
end

local function color(key, fallback)
  return palette[key] or fallback
end

local is_light = palette.mode == "light"

return {
  {
    "bjarneo/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = color("bg", color("background", "#1a1d24")),
        dark_bg = color("dark_bg", color("background", "#13161c")),
        darker_bg = color("darker_bg", color("background", "#0e1015")),
        lighter_bg = color("lighter_bg", color("color8", "#242830")),
        fg = color("fg", color("foreground", "#a2aebb")),
        dark_fg = color("dark_fg", color("color8", "#6b7688")),
        light_fg = color("light_fg", color("foreground", "#c0ccd5")),
        bright_fg = color("bright_fg", color("color15", "#dfe6eb")),
        muted = color("muted", color("color8", "#4a5366")),
        red = color("red", color("color1", "#ad523c")),
        yellow = color("yellow", color("color3", "#d4a05a")),
        orange = color("orange", color("color3", "#c47a4e")),
        green = color("green", color("color2", "#5e9a7e")),
        cyan = color("cyan", color("color6", "#5b9ea0")),
        blue = color("blue", color("color4", "#5a8faa")),
        purple = color("magenta", color("color5", "#8b6e9e")),
        brown = color("brown", color("color1", "#7d5440")),
        bright_red = color("bright_red", color("color9", "#c46e5a")),
        bright_yellow = color("bright_yellow", color("color11", "#e0b87a")),
        bright_green = color("bright_green", color("color10", "#7eb89a")),
        bright_cyan = color("bright_cyan", color("color14", "#7ebcbe")),
        bright_blue = color("bright_blue", color("color12", "#7aaac2")),
        bright_purple = color("bright_magenta", color("color13", "#a68eba")),
        accent = color("accent", color("color4", "#ad523c")),
        cursor = color("cursor", color("foreground", "#a2aebb")),
        foreground = color("foreground", "#a2aebb"),
        background = color("background", "#1a1d24"),
        selection = color("selection", color("selection_background", "#2c3040")),
        selection_foreground = color("selection_foreground", "#dfe6eb"),
        selection_background = color("selection_background", "#4a5366"),
      },
    },
    config = function(_, opts)
      vim.opt.background = is_light and "light" or "dark"
      require("aether").setup(opts)
      vim.cmd.colorscheme("aether")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
