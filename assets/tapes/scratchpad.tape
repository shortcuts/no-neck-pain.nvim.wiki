Output ../.scratchpad.gif
Source common.tape
Hide
Type `cd $NNP_DIR && NNP_SETUP='{ buffers = { colors = { background = "github-nvim-theme-dimmed", blend = -0.2 }, scratchPad = { enabled = true }, bo = { filetype = "markdown" }, left = { scratchPad = { pathToFile = os.getenv("TAPES") .. "/notes-left.md" } }, right = { scratchPad = { pathToFile = os.getenv("TAPES") .. "/notes-right.md" } } } }' nvim -u $TAPES/init.lua lua/no-neck-pain/colors.lua -c NoNeckPain` Enter
Sleep 1.5s
Sleep 700ms
Type ":echo" Enter
Sleep 700ms
Show
Sleep 300ms
Screenshot ../scratchpad.png
