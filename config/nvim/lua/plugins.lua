-- Build hooks (must be registered before vim.pack.add)
vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('MyPackHooks', { clear = true }),
  callback = function(ev)
    local name, kind, path = ev.data.spec.name, ev.data.kind, ev.data.path
    if kind ~= 'install' and kind ~= 'update' then
      return
    end
    if name == 'fzf' then
      vim.system({ 'bash', 'install', '--bin' }, { cwd = path }):wait()
    end
  end,
})

local gh = function(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  gh('editorconfig/editorconfig-vim'),
  gh('vim-airline/vim-airline'),
  gh('vim-airline/vim-airline-themes'),
  gh('tomasiser/vim-code-dark'),
  { src = gh('neoclide/coc.nvim'), version = 'release' },
  gh('neoclide/coc-pairs'),
  gh('clangd/coc-clangd'),
  gh('airblade/vim-gitgutter'),
  gh('tpope/vim-fugitive'),
  gh('Shougo/defx.nvim'),
  gh('kristijanhusak/defx-git'),
  gh('kristijanhusak/defx-icons'),
  gh('tpope/vim-surround'),
  gh('elzr/vim-json'),
  gh('preservim/nerdcommenter'),
  gh('junegunn/fzf'),
  { src = gh('yuki-yano/fzf-preview.vim'), version = 'release/rpc' },
  gh('terryma/vim-expand-region'),
  gh('nvim-tree/nvim-web-devicons'),
  gh('romgrk/barbar.nvim'),
  gh('dstein64/nvim-scrollview'),
  gh('machakann/vim-highlightedyank'),
  gh('akinsho/toggleterm.nvim'),
})

--- vim-airline ---
vim.g.airline_powerline_fonts = 1
vim.g.airline_theme = 'deus'
vim.g.airline_symbols = {
  branch = '\u{f418}',
  dirty = '\u{00b1}',
}

--- colorscheme ---
vim.cmd.colorscheme('codedark')

--- coc.nvim ---
vim.cmd.source(vim.fn.stdpath('config') .. '/coc.vim')

--- defx.nvim ---
vim.cmd [[
function! s:defx_my_settings() abort
    nnoremap <silent><buffer><expr> <CR>
        \ !defx#is_directory()
        \   ? defx#do_action('drop')
        \   : defx#do_action('open_or_close_tree')
    nnoremap <silent><buffer><expr> o
        \ !defx#is_directory()
        \   ? defx#do_action('drop')
        \   : defx#is_opened_tree() ? defx#do_action('close_tree') : defx#do_action('open_tree_recursive')
    nnoremap <silent><buffer><expr> h       defx#do_action('close_tree')
    nnoremap <silent><buffer><expr> l       defx#do_action('open_tree')
    nnoremap <silent><buffer><expr> <Left>  defx#do_action('close_tree')
    nnoremap <silent><buffer><expr> <Right> defx#do_action('open_tree')
    nnoremap <silent><buffer><expr> r       defx#do_action('redraw')
    nnoremap <silent><buffer><expr> d       defx#do_action('remove')
    nnoremap <silent><buffer><expr> c       defx#do_action('copy')
    nnoremap <silent><buffer><expr> p       defx#do_action('paste')
    nnoremap <silent><buffer><expr> m       defx#do_action('move')
    nnoremap <silent><buffer><expr> n       defx#do_action('new_file')
    nnoremap <silent><buffer><expr> N       defx#do_action('new_directory')
    nnoremap <silent><buffer><expr> q       defx#do_action('quit')
    nnoremap <silent><buffer><expr> .       defx#do_action('toggle_ignored_files')
endfunction

augroup MyDefx
    autocmd!
    autocmd FileType defx call s:defx_my_settings()
augroup END

call defx#custom#option('_', {
\   'columns': 'space:indent:git:icons:space:filename:type',
\   'direction': 'topleft',
\   'split': 'vertical',
\   'winwidth': 32,
\ })

nnoremap <silent><C-o> <cmd>Defx -toggle -show-ignored-files<CR>
]]

--- vim-json ---
vim.opt.concealcursor = 'niv'
vim.g.vim_json_syntax_conceal = 0

--- nerdcommenter ---
vim.g.NERDSpaceDelims = 1
vim.g.NERDCompactSexyComs = 1
vim.g.NERDDefaultAlign = 'left'
vim.keymap.set('n', '<C-c>', '<Plug>NERDCommenterToggle')
vim.keymap.set('v', '<C-c>', '<Plug>NERDCommenterToggle<CR>gv')

--- fzf-preview.vim ---
vim.keymap.set('n', '//', '<cmd>FzfPreviewLinesRpc<CR>', { silent = true })
vim.keymap.set('n', '<C-f>', '<cmd>FzfPreviewBufferLinesRpc<CR>', { silent = true })
vim.keymap.set('n', '<C-p>', '<cmd>FzfPreviewProjectFilesRpc<CR>', { silent = true })

--- vim-expand-region ---
vim.keymap.set('v', 'v', '<Plug>(expand_region_expand)')
vim.keymap.set('v', 'V', '<Plug>(expand_region_shrink)')

--- barbar.nvim ---
vim.cmd [[
highlight BufferCurrentSign guifg=#5faefe
highlight BufferVisibleSign guifg=#7be4a4
highlight BufferInactive    guifg=#808080 guibg=#262626
highlight BufferTabpageFill guifg=#444444 guibg=#303030
]]

--- toggleterm.nvim ---
require('toggleterm').setup()
