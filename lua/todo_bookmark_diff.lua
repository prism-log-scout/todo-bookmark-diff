local dry = arg[1] == "-n"
local glob = arg[dry and 2 or 1] or "*.lua"
local p = io.popen("ls -1 " .. glob .. " 2>/dev/null")
for path in p:lines() do
  print("--- a/" .. path .. "\n+++ b/" .. path)
  for line in io.lines(path) do
    if line:match("TODO") then print((dry and "+" or " ") .. line) end
  end
end
p:close()