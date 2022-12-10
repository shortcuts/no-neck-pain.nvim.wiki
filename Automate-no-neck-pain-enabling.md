This section provides snippet on how to enable the plugin automatically.

> **Note**:
> Make sure to `require` no-neck-pain **before** adding the below snippet.

### When entering nvim: `VimEnter`

```lua
vim.api.nvim_create_augroup("OnVimEnter", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter" }, {
	group = "OnVimEnter",
	pattern = "*",
	callback = function()
		vim.schedule(function()
			require("no-neck-pain").enable()
		end)
	end,
})
```

### With [`dashboard-nvim`](https://github.com/glepnir/dashboard-nvim) support

```lua
vim.api.nvim_create_augroup("OnVimEnter", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter" }, {
	group = "OnVimEnter",
	pattern = "*",
	callback = function()
		vim.schedule(function()
			-- do not trigger when opening dashboard (e.g. dashboard-nvim)
			if vim.bo.filetype == "dashboard" then
				return
			end

			-- enable NNP on VimEnter
			require("no-neck-pain").enable()
		end)
	end,
})

vim.api.nvim_create_augroup("OnBufWinEnter", { clear = true })
vim.api.nvim_create_autocmd({ "BufWinEnter" }, {
	group = "OnBufWinEnter",
	pattern = "*",
	callback = function()
		vim.schedule(function()
			-- do not trigger when opening dashboard (e.g. dashboard-nvim)
			if vim.bo.filetype == "dashboard" then
				return
			end

			-- ensure NNP is loaded and not already started
			if _G.NoNeckPainLoaded and _G.NoNeckPain.state == nil then
				require("no-neck-pain").enable()
			end
		end)
	end,
})
```