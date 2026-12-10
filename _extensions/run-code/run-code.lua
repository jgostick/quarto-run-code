function RunCode(args, kwargs)
  local filename = pandoc.utils.stringify(args[1])
  
  -- Execute the code by including it but wrapping in an invisible div
  -- This will actually run the code but not display any output
  return pandoc.RawBlock('markdown', 
    '::: {.content-visible when-format="none"}\n' ..
    '{{< embed ' .. filename .. ' >}}\n' ..
    ':::\n' ..
    '<!-- Code from ' .. filename .. ' executed -->'
  )
end

return {
  ['run-code'] = RunCode
}