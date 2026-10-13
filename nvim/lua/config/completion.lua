-- ============================================================
-- LSP-only completion: fires on server trigger chars + your
-- extensions + a dedicated "invoke and delete" character
-- ============================================================

local ns = vim.api.nvim_create_namespace("special-trigger-strip")
local trigger_mark = {} -- bufnr -> extmark id

-- characters you want to ADD on top of whatever each server declares
local extra_triggers = { ".", ":", "/" }

-- dedicated character(s) for "invoke completion from scratch, then delete
-- this once I've picked something" -- also gets registered as a real
-- trigger character so native autotrigger fires on it
local special_trigger = "¶"

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-only-completion", {}),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not (client and client:supports_method("textDocument/completion")) then
      return
    end

    client.server_capabilities.completionProvider =
      client.server_capabilities.completionProvider or {}
    local triggers = client.server_capabilities.completionProvider.triggerCharacters or {}

    local seen = {}
    for _, t in ipairs(triggers) do seen[t] = true end
    for _, t in ipairs(extra_triggers) do
      if not seen[t] then
        table.insert(triggers, t)
        seen[t] = true
      end
    end
    if not seen[special_trigger] then
      table.insert(triggers, special_trigger)
    end

    client.server_capabilities.completionProvider.triggerCharacters = triggers

    vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
  end,
})

-- ============================================================
-- Track the special_trigger so we can strip it after selection.
-- We do NOT call completion.get() here -- native autotrigger
-- already fires because special_trigger is a registered trigger char.
-- ============================================================

vim.api.nvim_create_autocmd("TextChangedI", {
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local line = vim.api.nvim_get_current_line()
    local before_cursor = line:sub(1, col)

    if before_cursor:sub(-#special_trigger) == special_trigger then
      local start_col = col - #special_trigger
      trigger_mark[bufnr] = vim.api.nvim_buf_set_extmark(bufnr, ns, row - 1, start_col, {
        end_row = row - 1,
        end_col = col,
        end_right_gravity = false, -- keep the end pinned so inserted text lands outside the mark
      })
    end
  end,
})

vim.api.nvim_create_autocmd("CompleteDone", {
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local id = trigger_mark[bufnr]
    if not id then return end

    -- nothing was actually selected yet (spurious/intermediate event) --
    -- keep tracking, wait for the real CompleteDone
    if not (vim.v.completed_item and not vim.tbl_isempty(vim.v.completed_item)) then
      return
    end

    trigger_mark[bufnr] = nil
    vim.schedule(function()
      local ok, mark = pcall(vim.api.nvim_buf_get_extmark_by_id, bufnr, ns, id, { details = true })
      if ok and mark and not vim.tbl_isempty(mark) then
        local srow, scol, edetails = mark[1], mark[2], mark[3]
        vim.api.nvim_buf_set_text(bufnr, srow, scol, edetails.end_row, edetails.end_col, {})
      end
      pcall(vim.api.nvim_buf_del_extmark, bufnr, ns, id)
    end)
  end,
})

-- safety net: if you back out of insert mode without ever confirming
-- (e.g. <Esc> after a spurious CompleteDone left the mark dangling),
-- don't let a stale extmark linger for next time
vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local id = trigger_mark[bufnr]
    if id then
      pcall(vim.api.nvim_buf_del_extmark, bufnr, ns, id)
      trigger_mark[bufnr] = nil
    end
  end,
})

