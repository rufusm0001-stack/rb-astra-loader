local shared = game:GetService("ReplicatedStorage"):FindFirstChild("Shared")
local out = { mods = {} }
for _, c in ipairs(shared:GetChildren()) do
  if c:IsA("ModuleScript") and (#out.mods < 30) then out.mods[#out.mods + 1] = c.Name end
end
local ok, Items = pcall(require, shared:FindFirstChild("Items"))
out.items_ok = ok
if ok and type(Items) == "table" then
  out.keys = {}
  for k in pairs(Items) do if #out.keys < 14 then out.keys[#out.keys + 1] = tostring(k) end end
  out.defs = {}
  for k, v in pairs(Items.def or Items) do
    if type(v) == "table" and #out.defs < 40 then
      out.defs[#out.defs + 1] = tostring(k) .. ":" .. tostring(v.name or v.id or "?")
    end
  end
end
return out
