local p = game:GetService("Players").LocalPlayer
local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { firePrompt = type(fireproximityprompt), prompts = {}, near = {}, stations = {}, drops = {} }
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") then
    local par = d.Parent
    local model = par and (par:IsA("Model") and par or par.Parent)
    local pos = d.Parent and d.Parent:IsA("BasePart") and d.Parent.Position or (d.Parent and d.Parent:IsA("Attachment") and d.Parent.WorldPosition)
    local dist = root and pos and math.floor((pos - root.Position).Magnitude) or -1
    if #out.prompts < 40 then
      out.prompts[#out.prompts + 1] = string.format("%s|%s|%s|dist=%d|obj=%s|parent=%s", d.Name, tostring(d.ActionText), tostring(d.ObjectText), dist, tostring(par and par.Name), tostring(model and model.Name))
    end
    if dist >= 0 and dist < 150 then
      local attrs = {}
      if model then
        for k, v in pairs(model:GetAttributes()) do attrs[#attrs + 1] = k .. "=" .. tostring(v) end
      end
      out.near[#out.near + 1] = string.format("PROMPT %s act=%s obj=%s dist=%d parent=%s model=%s attrs={%s}", d.Name, tostring(d.ActionText), tostring(d.ObjectText), dist, tostring(par and par.Name), tostring(model and model.Name), table.concat(attrs, ","))
    end
  end
end
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("Model") and (d:GetAttribute("Level") ~= nil or string.find(string.lower(d.Name), "bench") or string.find(string.lower(d.Name), "table") or string.find(string.lower(d.Name), "forge") or string.find(string.lower(d.Name), "smith") or string.find(string.lower(d.Name), "anvil")) then
    if #out.stations < 20 then
      local attrs = {}
      for k, v in pairs(d:GetAttributes()) do attrs[#attrs + 1] = k .. "=" .. tostring(v) end
      out.stations[#out.stations + 1] = d.Name .. " {" .. table.concat(attrs, ",") .. "}"
    end
  end
end
local drops = workspace:FindFirstChild("Drops")
if drops then
  for _, d in ipairs(drops:GetChildren()) do
    if #out.drops < 15 then out.drops[#out.drops + 1] = d.Name .. ":" .. d.ClassName end
  end
end
if root then out.pos = tostring(root.Position) end
out.fps = math.floor(1 / game:GetService("RunService").RenderStepped:Wait() + 0.5)
out.carry = tostring(p.Character and p.Character:GetAttribute("Carrying")) .. " held=" .. tostring(p.Character and p.Character:GetAttribute("Held"))
return out
