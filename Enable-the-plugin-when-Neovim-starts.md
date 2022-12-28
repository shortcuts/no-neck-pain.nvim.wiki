Snippets below allow you to enable the plugin when entering in Neovim.

> ⚠️ `VimEnter` hooks are used by other plugins (e.g. [`nvim-tree`](https://github.com/nvim-tree/nvim-tree.lua), [`dashboard-nvim`](https://github.com/glepnir/dashboard-nvim)). If you don't see the one you are using in this list, please [open an issue to request it](https://github.com/shortcuts/no-neck-pain.nvim/issues/new?assignees=&labels=&template=Feature_request.md)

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