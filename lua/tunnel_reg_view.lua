local regs = os.getenv("NVIM_REGS")
if not regs or regs == "" then os.exit(2) end
print("| Register | Value |")
print("| --- | --- |")
for pair in regs:gmatch("[^;]+") do
  local k, v = pair:match("([^=]+)=(.*)")
  if k and v then print(string.format("| %s | %s |", k, v)) end
end
os.exit(0)