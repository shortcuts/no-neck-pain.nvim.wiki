<div align="center">

## Default configuration with split/vsplit showcase

![Preview](https://user-images.githubusercontent.com/20689156/208265904-e0b510a8-350a-45d8-8e87-6321ee36c65d.gif)

</div>

***

## Side buffers options

### Single side padding

<div align="center">

<table width="100%"><tbody><tr><td width="400px" valign="center">

#### Left padding only

```lua
require("no-neck-pain").setup({
    buffers = {
        right = {
            enabled = false,
	},
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2022-12-28 at 18 49 49" src="https://user-images.githubusercontent.com/20689156/209852460-3c99b596-4524-487c-9efb-b0de5712d6ff.png">

_[GIF demo](https://i.imgur.com/usykPP2.gif)_

</td></tr><tr><td width="400px" valign="center">

#### Right padding only

```lua
require("no-neck-pain").setup({
    buffers = {
        left = {
            enabled = false,
	},
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2022-12-28 at 18 53 50" src="https://user-images.githubusercontent.com/20689156/209852876-b6537b28-3eac-473d-bce4-252345e29e40.png">

_[GIF demo](https://i.imgur.com/zYhBx0U.gif)_

</td></tr></tbody></table>

</div>

***

### Side buffer as scratch pad

> 💡 The plugin provides a built-in way to leverage the buffers as scratch pads, with auto-saving features!

<div align="center">

<table width="100%"><tbody><tr><td width="400px" valign="center">

#### Snippet

```lua
require("no-neck-pain").setup({
    buffers = {
        scratchPad = {
            -- set to `false` to
            -- disable auto-saving
            enabled = true,
            -- set to `nil` to default 
            -- to current working directory
            location = "~/Documents/",
        },
        bo = {
            filetype = "md"
        },
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2023-01-14 at 22 47 26" src="https://user-images.githubusercontent.com/20689156/212498498-06c9eb57-8521-4792-86d4-f057e99607e8.png">

</td></tr></tbody></table>

</div>

***

### Hide end of buffers (eob) characters in side buffers

> 💡 The plugin doesn't override default theme options, so it's intentional to see eob characters (nvim defaults to `~`) if it's enabled in your current theme.

<div align="center">

<table width="100%"><tbody><tr><td width="400px" valign="center">

#### Snippet

```lua
require("no-neck-pain").setup({
    buffers = {
        wo = {
            fillchars = "eob: ",
        },
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2023-01-14 at 22 47 26" src="https://user-images.githubusercontent.com/24460484/260330733-784ea022-065b-4fc8-835c-4487601db8a2.png">

</td></tr></tbody></table>

</div>

***

### Custom background color

> 💡 The `backgroundColor` option accepts hexadecimal color codes starting with a `#`, but also popular theme names, you can find an exhaustive list [on the README](https://github.com/shortcuts/no-neck-pain.nvim#configuration) or in Neovim `:h NoNeckPain.bufferOptions`. Want to add your theme to the list? [open an issue](https://github.com/shortcuts/no-neck-pain.nvim/issues/new?assignees=&labels=&template=Feature_request.md)

<div align="center">

<table width="100%"><tbody><tr><td width="400px" valign="center">

#### Common to both buffers

```lua
require("no-neck-pain").setup({
    buffers = {
        backgroundColor = "catppuccin-frappe",
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2022-12-28 at 19 02 18" src="https://user-images.githubusercontent.com/20689156/209853804-7b4ac111-81dd-4182-a06e-aefd74f63226.png">

</td></tr><tr><td width="400px" valign="center">

#### Scoped to each buffer

```lua
require("no-neck-pain").setup({
    buffers = {
        left = {
            backgroundColor = "catppuccin-frappe",
	},
        right = {
	    backgroundColor = "tokyonight-moon",
        }
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2022-12-28 at 19 08 17" src="https://user-images.githubusercontent.com/20689156/209854477-9eb22b0f-62a0-4031-9824-2db0e6aa9716.png">

</td></tr></tbody></table>

</div>

***

### Blend background color

> 💡 If a `backgroundColor` is not provided, we will blend the background color of your current theme.

<div align="center">

<table width="100%"><tbody><tr><td width="400px" valign="center">

#### Darken

```lua
require("no-neck-pain").setup({
    buffers = {
        blend = -0.2,
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2022-12-28 at 22 41 25" src="https://user-images.githubusercontent.com/20689156/209875176-9384e121-be11-4396-b5a6-773d3e238285.png">

</td></tr><tr><td width="400px" valign="center">

#### Brighten

```lua
require("no-neck-pain").setup({
    buffers = {
        blend = 0.3,
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2022-12-28 at 22 42 26" src="https://user-images.githubusercontent.com/20689156/209875269-72d4b364-8856-463a-9387-7577669e7505.png">

</td></tr></tbody></table>

</div>

***

## Window layout support

<div align="center">

<table width="100%"><tbody><tr><td width="400px" valign="center">

### Split

Side buffers are left in place when opening a split or help window

_snippet used for the screenshot_

```lua
require("no-neck-pain").setup({
    width = 80,
    buffers = {
        backgroundColor = "onedark",
        blend = -0.1,
        scratchPad = {
            enabled = true,
            fileName = "notes",
            location = "~/",
        },
        bo = {
            filetype = "md",
        },
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2023-01-29 at 17 02 49" src="https://user-images.githubusercontent.com/20689156/215338843-302abdd9-e7fe-408c-b78c-d9d3ff709a6c.png">

</td></tr><tr><td width="400px" valign="center">

### Vertical split

> 💡 If there's enough space, side buffers are resized after opening a vsplit, otherwise, they are killed and automatically reopened when possible.

_snippet used for the screenshot_

```lua
require("no-neck-pain").setup({
    width = 80,
    buffers = {
        backgroundColor = "onedark",
        blend = -0.1,
        scratchPad = {
            enabled = true,
            fileName = "notes",
            location = "~/",
        },
        bo = {
            filetype = "md",
        },
    },
})
```

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2023-01-29 at 17 05 41" src="https://user-images.githubusercontent.com/20689156/215338988-5de09784-d09a-4f65-8efc-960a4a73deac.png">

</td></tr><tr><td width="400px" valign="center">

### Resize / small window

Works out of the box when resizing your terminal, opening tmux panes, having multiple small windows, etc.

</td><td align="center" width="600px">

<img width="1280" alt="Screenshot 2022-12-28 at 19 15 09" src="https://user-images.githubusercontent.com/20689156/209855121-315edf57-f755-43f4-beab-eecaa2938e49.png">

_[GIF demo](https://i.imgur.com/xxfMuOq.gif)_

</td></tr></tbody></table>

</div>