 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#13140d',
    base01 = '#1f2018',
    base02 = '#2a2b22',
    base03 = '#919283',
    base04 = '#c8c7b7',
    base05 = '#e4e3d6',
    base06 = '#e4e3d6',
    base07 = '#e4e3d6',
    base08 = '#ffb4ab',
    base09 = '#a2d0c2',
    base0A = '#c6c9a7',
    base0B = '#c2cd7c',
    base0C = '#a2d0c2',
    base0D = '#c2cd7c',
    base0E = '#c6c9a7',
    base0F = '#e3e5c2',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e4e3d6',          bg = '#13140d' })
  hi('TelescopeBorder',         { fg = '#919283',             bg = '#13140d' })
  hi('TelescopePromptNormal',   { fg = '#e4e3d6',          bg = '#13140d' })
  hi('TelescopePromptBorder',   { fg = '#919283',             bg = '#13140d' })
  hi('TelescopePromptPrefix',   { fg = '#c2cd7c',             bg = '#13140d' })
  hi('TelescopePromptCounter',  { fg = '#c8c7b7',  bg = '#13140d' })
  hi('TelescopePromptTitle',    { fg = '#13140d',             bg = '#c2cd7c' })
  hi('TelescopePreviewTitle',   { fg = '#13140d',             bg = '#c6c9a7' })
  hi('TelescopeResultsTitle',   { fg = '#13140d',             bg = '#a2d0c2' })
  hi('TelescopeSelection',      { fg = '#e4e3d6',          bg = '#2a2b22' })
  hi('TelescopeSelectionCaret', { fg = '#c2cd7c',             bg = '#2a2b22' })
  hi('TelescopeMatching',       { fg = '#c2cd7c',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e4e3d6',          bg = '#13140d' })
  hi('MiniPickBorder',         { fg = '#919283',             bg = '#13140d' })
  hi('MiniPickPrompt',   { fg = '#e4e3d6',          bg = '#13140d' })
  hi('MiniPickPromptPrefix',   { fg = '#c2cd7c',             bg = '#13140d' })
  hi('MiniPickBorderText',    { fg = '#13140d',             bg = '#c2cd7c' })
  hi('MiniPickMatchCurrent',      { fg = '#e4e3d6',          bg = '#2a2b22' })
  hi('MiniPickPromptCaret', { fg = '#c2cd7c',             bg = '#2a2b22' })
  hi('MiniPickMatchRanges',       { fg = '#c2cd7c',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
