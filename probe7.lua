local names = {"getscriptbytecode","decompile","getsource","firesignal","getconnections","fireproximityprompt","firetouchinterest","hookmetamethod","hookfunction","getnilinstances","gethui","setclipboard","keypress","keyrelease","mouse1click","mouse1press","mouse1release","mousemoverel","mousemoveabs","isreadonly","setreadonly","getrawmetatable","setrawmetatable","identifyexecutor","syn","fluxus","krnl","request","http_request","writefile","readfile"}
local env = getfenv()
local out = {}
for _, n in ipairs(names) do if env[n] ~= nil then out[#out + 1] = n end end
local g = (type(getgenv) == "function" and getgenv()) or {}
for _, n in ipairs(names) do if g[n] ~= nil and env[n] == nil then out[#out + 1] = "G:" .. n end end
return out
