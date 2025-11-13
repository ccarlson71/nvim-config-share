local M = {}

-- Normalize a location to a comparable key
-- Handles both Location and LocationLink formats
local function location_to_key(location)
  local uri, range

  -- LocationLink format
  if location.targetUri then
    uri = location.targetUri
    range = location.targetRange
  -- Location format
  elseif location.uri then
    uri = location.uri
    range = location.range
  else
    return nil
  end

  -- Create a unique key based on file URI and position
  return string.format(
    "%s:%d:%d",
    uri,
    range.start.line,
    range.start.character
  )
end

-- Deduplicate a list of locations
local function deduplicate_locations(locations)
  if not locations or #locations == 0 then
    return {}
  end

  local seen = {}
  local unique = {}

  for _, location in ipairs(locations) do
    local key = location_to_key(location)
    if key and not seen[key] then
      seen[key] = true
      table.insert(unique, location)
    end
  end

  return unique
end

-- Wrapper function that aggregates results from all LSP clients
local function make_aggregating_wrapper(original_fn, method_name)
  return function(options)
    -- Collect all results from all clients
    local all_results = {}
    local clients_responded = 0
    local total_clients = 0

    -- Get clients that support this method
    local bufnr = vim.api.nvim_get_current_buf()
    local clients = vim.lsp.get_clients({ bufnr = bufnr })
    local supporting_clients = {}

    for _, client in ipairs(clients) do
      if client.supports_method(method_name) then
        table.insert(supporting_clients, client)
        total_clients = total_clients + 1
      end
    end

    if total_clients == 0 then
      vim.notify('No LSP clients support ' .. method_name, vim.log.levels.WARN)
      return
    end

    -- Custom handler that collects results
    local function collecting_handler(err, result, ctx, config)
      clients_responded = clients_responded + 1

      if result then
        if vim.islist(result) then
          vim.list_extend(all_results, result)
        else
          table.insert(all_results, result)
        end
      end

      -- Once all clients have responded, process the aggregated results
      if clients_responded >= total_clients then
        -- Deduplicate
        local unique_results = deduplicate_locations(all_results)

        -- Handle the unique results
        if #unique_results == 0 then
          vim.notify('No locations found', vim.log.levels.INFO)
        elseif #unique_results == 1 then
          -- Jump to single result manually to avoid deprecated function
          local location = unique_results[1]
          local uri = location.uri or location.targetUri
          local range = location.range or location.targetRange

          -- Convert URI to file path
          local filepath = vim.uri_to_fname(uri)

          -- Jump to the file and position
          vim.cmd('edit ' .. vim.fn.fnameescape(filepath))
          vim.api.nvim_win_set_cursor(0, {range.start.line + 1, range.start.character})

          -- Center the screen on the new position
          vim.cmd('normal! zz')
        else
          vim.fn.setqflist({}, ' ', {
            title = 'LSP locations',
            items = vim.lsp.util.locations_to_items(unique_results, 'utf-8')
          })
          vim.api.nvim_command('copen')
        end
      end
    end

    -- Make requests to each client individually with proper encoding
    for _, client in ipairs(supporting_clients) do
      local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
      client.request(method_name, params, collecting_handler, bufnr)
    end
  end
end

-- Setup deduplication for common LSP methods
function M.setup()
  -- Wrap the actual vim.lsp.buf functions
  local original_definition = vim.lsp.buf.definition
  vim.lsp.buf.definition = make_aggregating_wrapper(original_definition, 'textDocument/definition')

  local original_declaration = vim.lsp.buf.declaration
  vim.lsp.buf.declaration = make_aggregating_wrapper(original_declaration, 'textDocument/declaration')

  local original_type_definition = vim.lsp.buf.type_definition
  vim.lsp.buf.type_definition = make_aggregating_wrapper(original_type_definition, 'textDocument/typeDefinition')

  local original_implementation = vim.lsp.buf.implementation
  vim.lsp.buf.implementation = make_aggregating_wrapper(original_implementation, 'textDocument/implementation')
end

return M
