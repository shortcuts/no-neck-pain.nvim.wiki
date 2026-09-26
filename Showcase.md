Each section shows one option: the `setup()` call, then the result. The screen is 160 columns wide and `width` keeps its default of `100`, unless the snippet says otherwise.

## Default layout

```lua
require("no-neck-pain").setup()
```

Run `:NoNeckPain`. The focused window keeps a width of 100 columns, and two empty windows fill the space left and right of it.

![Default layout](assets/default.png)

## One side only

Disable a side to keep all the padding on the other side.

### Left padding only

```lua
require("no-neck-pain").setup({
    buffers = {
        right = { enabled = false },
    },
})
```

![Left padding only](assets/left-only.png)

### Right padding only

```lua
require("no-neck-pain").setup({
    buffers = {
        left = { enabled = false },
    },
})
```

![Right padding only](assets/right-only.png)

## Side buffer colors

`colors.background` takes a hex code (`#1e1e2e`) or one of the theme names in the [README option list](https://github.com/shortcuts/no-neck-pain.nvim#-configuration). To add a theme, [open an issue](https://github.com/shortcuts/no-neck-pain.nvim/issues/new).

### Same color on both sides

```lua
require("no-neck-pain").setup({
    buffers = {
        colors = { background = "tokyonight-night" },
    },
})
```

![Same color on both sides](assets/colors-common.png)

### One color per side

```lua
require("no-neck-pain").setup({
    buffers = {
        left = { colors = { background = "catppuccin-frappe" } },
        right = { colors = { background = "tokyonight-storm" } },
    },
})
```

![One color per side](assets/colors-per-side.png)

### Darken or brighten

`blend` changes `colors.background` by a factor between `-1` (darker) and `1` (brighter). It has no effect when `colors.background` is not set: the plugin does not read the color of your current theme.

```lua
require("no-neck-pain").setup({
    buffers = {
        colors = {
            background = "github-nvim-theme-dimmed",
            blend = -0.3,
        },
    },
})
```

![Darkened side buffers](assets/blend-darken.png)

```lua
require("no-neck-pain").setup({
    buffers = {
        colors = {
            background = "github-nvim-theme-dimmed",
            blend = 0.1,
        },
    },
})
```

![Brightened side buffers](assets/blend-brighten.png)

## Side buffers as scratch pads

With `scratchPad.enabled`, each side buffer loads the file at `pathToFile` and saves every change to it. `:NoNeckPainScratchPad` turns the feature on and off at runtime.

```lua
require("no-neck-pain").setup({
    buffers = {
        scratchPad = { enabled = true },
        bo = { filetype = "markdown" },
        left = { scratchPad = { pathToFile = "~/notes/todo.md" } },
        right = { scratchPad = { pathToFile = "~/notes/scratch.md" } },
    },
})
```

![Scratch pads on both sides](assets/scratchpad.png)

`pathToFile` accepts `~` and environment variables. Set it on `left` and `right` to keep one file per side.

## Hide end-of-buffer characters

The plugin keeps your theme's window options. If your theme shows `~` on empty lines, the side buffers show them too. Set `fillchars` to hide them:

```lua
require("no-neck-pain").setup({
    buffers = {
        wo = { fillchars = "eob: " },
    },
})
```

## Splits

### Horizontal split

A `:split` or a help window opens inside the centered column. The side buffers stay where they are.

![Help window in a horizontal split](assets/split.png)

### Vertical split

After a `:vsplit`, the plugin shrinks the side buffers to make room for the new split. When there is not enough room, it closes the side buffers and opens them again when you close the split. This screenshot uses `width = 60`.

```lua
require("no-neck-pain").setup({ width = 60 })
```

![Two vertical splits with side buffers](assets/vsplit.png)

## Resize at runtime

`:NoNeckPainWidthUp` and `:NoNeckPainWidthDown` change `width` by 5 columns. `:NoNeckPainResize 70` sets it to 70. The side buffers follow terminal resizes and tmux panes without extra configuration.

![Toggle, split, and resize](assets/hero.gif)
