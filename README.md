# tool.io.nvim

The official [tool.io](https://tool.io) Neovim theme with light and dark modes. 😎🦇

> **Pre-release:** Colors and behavior may change before version 1.0.

## Colorschemes

Switch at any time with:

- `:colorscheme tool-io-light`
- `:colorscheme tool-io-dark`

## Configuration

Configuration is optional and must run before selecting the colorscheme:

```lua
require("tool_io").setup({
  highlight_yank = true,
  transparent = false,
  terminal_colors = true,
  yank_highlight_duration = 200,
})
```

## License

[MIT](LICENSE)
