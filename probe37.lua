local ws = workspace
local out = {}
local b = ws:FindFirstChild("Buildings")
if b then
  local sb = b:FindFirstChild("StorageBox135")
  if not sb then for _, c in ipairs(b:GetChildren()) do if string.find(c.Name, "StorageBox") then sb = c break end end end
  if sb then
    out.sb_name = sb.Name
    out.sb_attrs = {}
    for k, v in pairs(sb:GetAttributes()) do out.sb_attrs[#out.sb_attrs + 1] = k .. "=" .. tostring(v) end
  end
  local forge = b:FindFirstChild("Forge27")
  if forge then
    out.forge_attrs = {}
    for k, v in pairs(forge:GetAttributes()) do out.forge_attrs[#out.forge_attrs + 1] = k .. "=" .. tostring(v) end
  end
end
for _, d in ipairs(ws:GetDescendants()) do
  if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add materials") then
    out.prompt_obj = tostring(d.ObjectText)
    local anc = d
    out.anc = {}
    for i = 1, 5 do
      anc = anc.Parent
      if not anc then break end
      local a = {}
      for k, v in pairs(anc:GetAttributes()) do a[#a + 1] = k .. "=" .. tostring(v) end
      out.anc[#out.anc + 1] = anc.ClassName .. ":" .. anc.Name .. " {" .. table.concat(a, ",") .. "}"
    end
    break
  end
end
return out
