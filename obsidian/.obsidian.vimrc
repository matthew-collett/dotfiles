set clipboard=unnamed

unmap <Space>

nnoremap J mzJ`z
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzz
nnoremap N Nzz
nnoremap <Space>d "_d
vnoremap <Space>d "_d
vnoremap < <gv
vnoremap > >gv

exmap linedown obcommand editor:swap-line-down
exmap lineup obcommand editor:swap-line-up
vmap J :linedown<CR>
vmap K :lineup<CR>

exmap findfile obcommand switcher:open
exmap grep obcommand global-search:open
nmap <Space>pf :findfile<CR>
nmap <Space>pg :grep<CR>

exmap followlink obcommand editor:follow-link
exmap reveal obcommand file-explorer:reveal-active-file
exmap rename obcommand workspace:edit-file-title
exmap copypath obcommand workspace:copy-path
exmap preview obcommand markdown:toggle-preview
exmap closetab obcommand workspace:close
exmap back obcommand app:go-back
exmap forward obcommand app:go-forward
nmap gd :followlink<CR>
nmap <C-o> :back<CR>
nmap <C-i> :forward<CR>
nmap - :reveal<CR>
nmap <Space>- :reveal<CR>
nmap <Space>cr :rename<CR>
nmap <Space>cp :copypath<CR>
nmap <Space>e :preview<CR>
nmap <Space>bd :closetab<CR>

exmap comment jscommand { editor.setSelection(selection.anchor, selection.head); app.commands.executeCommandById('tandem-comments:add-comment'); }
exmap comments obcommand tandem-comments:open-sidebar
exmap notecomment obcommand tandem-comments:add-note-comment
nmap <Space>rn V:comment<CR>
vmap <Space>rn :comment<CR>
nmap <Space>rf :notecomment<CR>
nmap <Space>rr :comments<CR>

exmap splitv obcommand workspace:split-vertical
exmap splith obcommand workspace:split-horizontal
exmap focusleft obcommand editor:focus-left
exmap focusdown obcommand editor:focus-bottom
exmap focusup obcommand editor:focus-top
exmap focusright obcommand editor:focus-right
nmap <C-h> :focusleft<CR>
nmap <C-j> :focusdown<CR>
nmap <C-k> :focusup<CR>
nmap <C-l> :focusright<CR>
nmap <C-w>h :focusleft<CR>
nmap <C-w>j :focusdown<CR>
nmap <C-w>k :focusup<CR>
nmap <C-w>l :focusright<CR>
nmap <C-w>v :splitv<CR>
nmap <C-w>s :splith<CR>
nmap <C-w>q :closetab<CR>
nmap <Space>w| :splitv<CR>
nmap <Space>w- :splith<CR>
nmap <Space>wx :closetab<CR>
