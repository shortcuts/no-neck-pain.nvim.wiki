Output ../hero.gif
Source common.tape
Set Width 1400
Set Height 800
Set FontSize 14
Hide
Type `cd $NNP_DIR && NNP_SETUP='{ width = 90, buffers = { colors = { background = "github-nvim-theme-dimmed", blend = -0.2 } } }' nvim -u $TAPES/init.lua lua/no-neck-pain/colors.lua` Enter
Sleep 1.5s
Show
Sleep 1s
Type ":NoNeckPain" Sleep 300ms Enter
Sleep 1.5s
Type ":vsplit lua/no-neck-pain/state.lua" Sleep 300ms Enter
Sleep 1.5s
Type ":split lua/no-neck-pain/ui.lua" Sleep 300ms Enter
Sleep 1.5s
Type ":only" Sleep 300ms Enter
Sleep 1.5s
Type ":NoNeckPainWidthUp" Enter
Sleep 400ms
Type ":NoNeckPainWidthUp" Enter
Sleep 400ms
Type ":NoNeckPainWidthUp" Enter
Sleep 1.2s
Type ":NoNeckPainResize 70" Sleep 300ms Enter
Sleep 1.5s
Type ":NoNeckPain" Sleep 300ms Enter
Sleep 1.5s
