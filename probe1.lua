local p = game:GetService("Players").LocalPlayer
local c = p.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
local out = {}
out.ws = h and h.WalkSpeed
out.jump = h and h.JumpPower
out.ujp = h and h.UseJumpPower
local cm = c and c:FindFirstChild("ControllerManager")
if cm then
  out.cm = {}
  for _, x in ipairs(cm:GetChildren()) do out.cm[#out.cm + 1] = x.ClassName .. ":" .. x.Name end
end
out.tools = {}
if c then for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") then out.tools[#out.tools + 1] = t.Name end end end
out.bp = {}
local bp = p:FindFirstChild("Backpack")
if bp then for _, t in ipairs(bp:GetChildren()) do out.bp[#out.bp + 1] = t.ClassName .. ":" .. t.Name end end
out.ps = {}
local ps = p:FindFirstChild("PlayerScripts")
if ps then for _, x in ipairs(ps:GetChildren()) do out.ps[#out.ps + 1] = x.ClassName .. ":" .. x.Name end end
out.ws_children = {}
for _, x in ipairs(workspace:GetChildren()) do
  out.ws_children[#out.ws_children + 1] = x.ClassName .. ":" .. x.Name
  if #out.ws_children >= 30 then break end
end
local acts = {}
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") then
    local a = tostring(d.ActionText or "") .. "|" .. tostring(d.ObjectText or "")
    if not acts[a] and #acts < 30 then acts[#acts + 1] = a end
  end
end
out.prompts = acts
if h then h.WalkSpeed = 80 end
task.wait(0.6)
out.ws_after = h and h.WalkSpeed
if h then h.WalkSpeed = 16 end
if h then h.UseJumpPower = true; h.JumpPower = 200 end
task.wait(0.4)
out.jump_after = h and h.JumpPower
if h then h.JumpPower = 50 end
return out
