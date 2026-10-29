-- in-process LSP: chezmoi code actions/hover for buffers under a directory with `.chezmoiignore`
local inprocess = require('nvim.lsp.inprocess')

local capabilities = {
  codeActionProvider = true,
  executeCommandProvider = { commands = { 'apply', 'diff' } },
  hoverProvider = true,
}

---@type table<string, function>
local methods = {}

local function chezmoi(args, path, on_exit)
  vim.system(
    vim.list_extend({ 'chezmoi' }, vim.list_extend(args, { path })),
    { text = true },
    vim.schedule_wrap(on_exit)
  )
end

---@param params { textDocument: { uri: string }, range: table, context: { only: table? } }
---@param callback function
methods['textDocument/codeAction'] = function(params, callback)
  if inprocess.only_empty_kind(params, callback) then
    return
  end

  local path = vim.uri_to_fname(params.textDocument.uri)

  local function new_action(title, command)
    return inprocess.action(('%s `%s`'):format(title, vim.fs.basename(path)), command, { path })
  end

  callback(nil, { new_action('Apply', 'apply'), new_action('Diff', 'diff') })
end

local commands = {
  apply = function(path)
    chezmoi({ 'apply', '-v' }, path, function(out)
      if out.code == 0 then
        nv.notify('chezmoi apply: ' .. vim.fs.basename(path))
      else
        nv.notify.error('chezmoi apply failed: ' .. out.stderr)
      end
    end)
  end,
  diff = function(path)
    chezmoi({ 'diff' }, path, function(out)
      if out.stdout == '' then
        nv.notify('chezmoi diff: no changes for ' .. vim.fs.basename(path))
        return
      end
      vim.cmd.vnew()
      vim.bo.filetype, vim.bo.buftype, vim.bo.bufhidden = 'diff', 'nofile', 'wipe'
      vim.api.nvim_buf_set_lines(0, 0, -1, false, vim.split(out.stdout, '\n'))
    end)
  end,
}

---@param params { command: string, arguments: table }
---@param callback function
methods['workspace/executeCommand'] = vim.schedule_wrap(function(params, callback)
  local path = unpack(params.arguments)
  local ok, err = pcall(commands[params.command], path)
  if not ok then
    return callback({ code = 1, message = err }, {})
  end
  callback(nil, {})
end)

---@param params { textDocument: { uri: string } }
---@param callback function
methods['textDocument/hover'] = function(params, callback)
  local path = vim.uri_to_fname(params.textDocument.uri)
  chezmoi({ 'diff' }, path, function(out)
    if out.stdout == '' then
      return callback(nil, nil)
    end
    local markdown = ('```diff\n%s\n```'):format(out.stdout)
    callback(nil, { contents = { kind = vim.lsp.protocol.MarkupKind.Markdown, value = markdown } })
  end)
end

vim.lsp.config('chezmoi_lsp', {
  cmd = inprocess.cmd(methods, capabilities),
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, '.chezmoiignore')
    if root then
      on_dir(root)
    end
  end,
})
vim.lsp.enable('chezmoi_lsp')
