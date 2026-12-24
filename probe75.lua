local p = game:GetService("Players").LocalPlayer
local out = { steps = {} }
local function norm(s) return string.upper((string.gsub(tostring(s or ""), "%s+", ""))) end
local function log(...) out.steps[#out.steps + 1] = table.concat({ ... }, " ") end
local pg = p:FindFirstChild("PlayerGui")
local mm = pg and pg:FindFirstChild("MainMenu")
local function findBtn(want, visOnly)
  local w = norm(want)
  if not mm then return nil end
  for _, d in ipairs(mm:GetDescendants()) do
    if d:IsA("TextButton") and ((not visOnly) or d.Visible) and norm(d.Text) == w then return d end
  end
end
local nation = tonumber(p:GetAttribute("Nation")) or 1
local nf = game:GetService("ReplicatedStorage"):FindFirstChild("Nations")
local nn = nf and nf:FindFirstChild(tostring(nation)) and tostring(nf:FindFirstChild(tostring(nation)):GetAttribute("Name") or "") or ""
log("nation", tostring(nation), nn)
local play = findBtn("PLAY", true)
log("play", play and "found" or "nil")
if play then pcall(firesignal, play.Activated) task.wait(1.0) end
-- find seat whose labels contain nation name
local seats = {}
for _, d in ipairs((mm and mm:GetDescendants()) or {}) do
  if d:IsA("TextButton") and d.Visible and d.Size.X.Offset == 205 and d.Size.Y.Offset == 330 then
    local texts = {}
    for _, lab in ipairs(d:GetDescendants()) do
      if lab:IsA("TextLabel") then local t = string.gsub(tostring(lab.Text or ""), "%s+", " "); texts[#texts + 1] = t end
    end
    seats[#seats + 1] = { b = d, texts = texts, x = d.AbsolutePosition.X }
  end
end
table.sort(seats, function(a, b) return a.x < b.x end)
local target = nil
for _, s in ipairs(seats) do
  for _, t in ipairs(s.texts) do if norm(t) == norm(nn) then target = s break end end
  if target then break end
end
if not target then target = seats[nation] end
if target then
  local status = target.texts[#target.texts] or ""
  log("seat status", status)
  for _, t in ipairs(target.texts) do if string.find(string.lower(t), "open to you in") then
    local secs = tonumber(string.match(t, "(%d+)%s*s"))
    if secs then log("waiting", tostring(secs)); task.wait(secs + 1.5) end
  end end
  pcall(firesignal, target.b.Activated)
  task.wait(0.7)
end
local enter = findBtn("ENTER")
local enterAny = nil
for _, d in ipairs((mm and mm:GetDescendants()) or {}) do
  if d:IsA("TextButton") and norm(d.Text) == "ENTER" then enterAny = d end
end
log("enter", enter and "visible" or (enterAny and "hidden" or "nil"))
local eb = enter or enterAny
if eb then pcall(firesignal, eb.Activated) end
for i = 1, 20 do task.wait(0.5); if p.Character and not p:GetAttribute("InMenu") then break end end
out.inmenuAfter = tostring(p:GetAttribute("InMenu"))
out.hasChar = p.Character ~= nil
out.reason = tostring(p:GetAttribute("PickRefusedWhy"))
return out
