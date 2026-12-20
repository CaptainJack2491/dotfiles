vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2


-- Persistent undo
local undodir = vim.fn.stdpath('data') .. '/undo'
if vim.fn.isdirectory(undodir) == 0 then
    vim.fn.mkdir(undodir, 'p')
end

vim.opt.undodir = undodir
vim.opt.undofile = true

-- Prose mode: a buffer-local writing toggle.
--
--   <leader>w  or  :ProseMode  (aliases: :ToggleWrap)
--
-- Turning it on gives the buffer: spell checking, an 80-column text width
-- with a matching guide line, soft wrapping with logical j/k movement and a
-- calmer view (no line numbers, cursor line highlighted). Turning it off
-- restores every option the buffer had beforehand, so nothing leaks into
-- your code buffers.

-- Options that prose mode changes and must put back when it is turned off.
local prose_options = {
  'wrap', 'linebreak', 'breakindent', 'showbreak',
  'spell', 'textwidth', 'colorcolumn', 'formatoptions',
  'number', 'relativenumber', 'cursorline',
}

-- 'formatoptions' comes back from vim.opt as a set table in nvim 0.12, which
-- does not round-trip cleanly, so read and write that one through vim.bo.
local function get_local(name)
  if name == 'formatoptions' then
    return vim.bo.formatoptions
  end
  return vim.opt_local[name]:get()
end

local function set_local(name, value)
  if name == 'formatoptions' then
    vim.bo.formatoptions = value
  else
    vim.opt_local[name] = value
  end
end

local function prose_enable()
  -- Remember the buffer's current values before touching anything.
  local saved = {}
  for _, name in ipairs(prose_options) do
    saved[name] = get_local(name)
  end
  vim.b.prose_saved = saved

  -- 80 columns: hard-wrap what you type, with a guide at the same spot.
  vim.opt_local.textwidth = 80
  vim.opt_local.colorcolumn = '80'

  -- formatoptions is edited as a string: ':append()' chokes on it in 0.12.
  --   t: wrap text as you type, c: wrap comments, q: format with gq,
  --   j: drop the comment leader when joining, l: never rewrap long lines.
  local fo = vim.bo.formatoptions or ''
  fo = fo:gsub('l', '')
  for _, flag in ipairs({ 't', 'c', 'q', 'j' }) do
    if not fo:find(flag, 1, true) then
      fo = fo .. flag
    end
  end
  vim.bo.formatoptions = fo

  -- Spelling (nvim may offer to download spell files the first time).
  vim.opt_local.spell = true

  -- Soft wrapping that reads like a paragraph instead of a terminal.
  vim.opt_local.wrap = true
  vim.opt_local.linebreak = true
  vim.opt_local.breakindent = true
  vim.opt_local.showbreak = '↪ '

  -- Calmer view: no line numbers, highlight the line being written.
  vim.opt_local.number = false
  vim.opt_local.relativenumber = false
  vim.opt_local.cursorline = true

  -- Move by display lines so wrapped text behaves like one line.
  vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'",
    { buffer = true, expr = true, silent = true, desc = 'Prose: down a display line' })
  vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'",
    { buffer = true, expr = true, silent = true, desc = 'Prose: up a display line' })
end

local function prose_disable()
  local saved = vim.b.prose_saved
  if not saved then
    return
  end

  for name, value in pairs(saved) do
    set_local(name, value)
  end
  vim.b.prose_saved = nil

  pcall(vim.keymap.del, 'n', 'j', { buffer = true })
  pcall(vim.keymap.del, 'n', 'k', { buffer = true })
end

local function toggle_prose()
  if vim.b.prose_saved then
    prose_disable()
    vim.notify('Prose mode off — logical lines (code mode)', vim.log.levels.INFO)
  else
    prose_enable()
    vim.notify('Prose mode on — spell + 80 columns', vim.log.levels.INFO)
  end
end

vim.api.nvim_create_user_command('ProseMode', toggle_prose, {
  desc = 'Toggle buffer-local prose writing mode',
})
-- Kept so old muscle memory for :ToggleWrap keeps working.
vim.api.nvim_create_user_command('ToggleWrap', toggle_prose, {
  desc = 'Alias of :ProseMode',
})

vim.keymap.set('n', '<leader>w', toggle_prose, { silent = true, desc = 'Toggle prose mode' })
