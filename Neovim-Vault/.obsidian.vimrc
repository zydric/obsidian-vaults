" ============================================================
" Obsidian Vimrc (Hyprland-Vault)
" Loaded automatically by obsidian-vimrc-support
" ============================================================

" Use system clipboard for yanks and pastes
set clipboard=unnamed

" Fast escape from Insert mode
imap jk <Esc>

" Move smoothly across wrapped display lines
nmap j gj
nmap k gk
vmap j gj
vmap k gk

" Keep cursor centered when half-page scrolling
nmap <C-d> <C-d>zz
nmap <C-u> <C-u>zz

" ============================================================
" Obsidian GUI Commands (Space Leader + Tab Navigation)
" ============================================================
exmap prevTab obcommand workspace:previous-tab
exmap nextTab obcommand workspace:next-tab
exmap closeTab obcommand workspace:close
exmap quickSwitcher obcommand switcher:open
exmap graphView obcommand graph:open
exmap toggleLeft obcommand app:toggle-left-ribbon
exmap toggleLeftSidebar obcommand app:toggle-left-sidebar
exmap toggleRightSidebar obcommand app:toggle-right-sidebar
exmap toggleMode obcommand markdown:toggle-preview
exmap globalSearch obcommand global-search:open
exmap navBack obcommand app:go-back
exmap navForward obcommand app:go-forward
exmap foldToggle obcommand editor:toggle-fold

" Switch tabs with Shift+H / Shift+L
nmap H :prevTab<CR>
nmap L :nextTab<CR>

" Navigate note history
nmap <C-o> :navBack<CR>
nmap <C-i> :navForward<CR>

" Folding
nmap za :foldToggle<CR>

" Space leader shortcuts (Neovim-style)
unmap <Space>
nmap <Space>f :quickSwitcher<CR>
nmap <Space>g :graphView<CR>
nmap <Space>e :toggleLeftSidebar<CR>
nmap <Space>r :toggleRightSidebar<CR>
nmap <Space>v :toggleMode<CR>
nmap <Space>s :globalSearch<CR>
nmap <Space>w :closeTab<CR>
