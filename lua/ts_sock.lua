local counts = {}
local f = assert(io.open(arg[1], "r"))
for line in f:lines() do
  local kind = line:match("^([%w_]+)")
  if kind then
    counts[kind] = (counts[kind] or 0) + 1
  end
end
f:close()
for k, v in pairs(counts) do
  io.write(string.format("%s %d\n", k, v))
end