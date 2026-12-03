vim.opt.completeopt = {"menu", "menuone", "noselect", "popup"}

vim.opt.pumheight = 10
vim.o.autocomplete = true
vim.o.autocompletedelay=50
vim.opt.complete = "o"

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspCompletion", {clear = true}),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf, {autotrigger = true})
    end
  end
})

vim.keymap.set({"i", "s"}, "<C-j>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-n>"
  elseif vim.snippet.active({ direction = 1 }) then
    return "<Cmd>lua vim.snippet.jump(1)<CR>"
  else
    return "<C-j>"
  end 
end, { expr = true, silent = true})

vim.keymap.set({ "i", "s" }, "<C-k>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-p>"
  elseif vim.snippet.active({ direction = -1 }) then
    return "<Cmd>lua vim.snippet.jump(-1)<CR>"
  else
    return "<C-k>"
  end
end, { expr = true, silent = true })

vim.keymap.set("i", "<CR>", function()
  if vim.fn.pumvisible() == 1 then
    if vim.fn.complete_info({ "selected" }).selected ~= -1 then
      return vim.api.nvim_replace_termcodes("<C-y>", true, false, true)
    end
    return vim.api.nvim_replace_termcodes("<C-e>", true, false, true)
      .. require("nvim-autopairs").autopairs_cr()
  end
  return require("nvim-autopairs").autopairs_cr()
end, { expr = true, replace_keycodes = false, silent = true })

vim.keymap.set("i", "<C-Space>", function()
  if vim.lsp.completion then
    vim.lsp.completion.get()
  else
    return "<C-x><C-o>"
  end
end, { expr = true, silent = true})
