function start()
  vim.lsp.enable({ "pyright", "clangd", "emmet_ls", "lua_ls" })
  
  -- AUTOCOMPLETION
  vim.api.nvim_create_autocmd('LspAttach', {
    callback = function (ev)
      local client = vim.lsp.get_client_by_id(ev.data.client_id)
      if client:supports_method('textDocument/completion') then
        vim.opt.completeopt = { 'menu', 'menuone', 'noinsert', 'popup' }
        
        -- Trigger on each key
        local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
        client.server_capabilities.completionProvider.triggerCharacters = chars       
        
        vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })


      end
    end
  })
  -- DIAGNOSTICS
  vim.diagnostic.config({
    virtual_lines = {
      current_line = true
    }
  })

  -- CONFIGS
  -- vim to lua_ls path
  vim.lsp.config("lua_ls", {
    settings = {
      Lua = {
        workspace = {
          library = vim.api.nvim_get_runtime_file("", true)
        }
      }
    }
  })

end

return {
  start = start
}
