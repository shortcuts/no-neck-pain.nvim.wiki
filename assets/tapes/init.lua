-- Screenshot environment: the plugin under test plus the maintainer's theme stack.
local nnp = os.getenv("NNP_DIR") or vim.fn.expand("~/Documents/no-neck-pain.nvim")
local lazy = os.getenv("LAZY_DIR") or vim.fn.stdpath("data") .. "/lazy"

vim.opt.rtp:prepend(nnp)
for _, p in ipairs({ "github-theme", "lualine.nvim", "barbar.nvim", "nvim-web-devicons" }) do
    vim.opt.rtp:prepend(lazy .. "/" .. p)
end
for _, p in ipairs({ "neo-tree", "nui", "plenary" }) do
    vim.opt.rtp:append(nnp .. "/deps/" .. p)
end

vim.o.termguicolors = true
vim.o.number = true
vim.o.laststatus = 3
vim.o.showmode = false
vim.o.swapfile = false
vim.cmd("colorscheme github_dark_dimmed")

vim.g.barbar_auto_setup = false
require("barbar").setup({ animation = false, clickable = false, icons = { button = "" } })
require("lualine").setup({
    options = {
        theme = "github_dark_dimmed",
        globalstatus = true,
        component_separators = "",
        section_separators = "",
    },
    sections = {
        lualine_a = { { "filename", path = 1 } },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {},
    },
})

-- Each tape passes its own setup table through NNP_SETUP.
local setup = os.getenv("NNP_SETUP")
require("no-neck-pain").setup(setup and assert(loadstring("return " .. setup))() or {})

-- A narrow tree leaves room for both side buffers at the default screenshot size.
if os.getenv("NNP_NEOTREE") then
    require("neo-tree").setup({ window = { width = 30 } })
end
