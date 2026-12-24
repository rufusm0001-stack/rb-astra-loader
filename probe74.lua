local p = game:GetService("Players").LocalPlayer
local out = { steps = {} }
local function norm(s) return string.upper((string.gsub(tostring(s or ""), "%s+", ""))) end
local pg = p:FindFirstChild("PlayerGui")
local mm = pg and pg:FindFirstChild("MainMenu")
local function log(...) out.steps[#out.steps + 1] = table.concat({ ... }, " ") end
local function allBtns()
  local t = {}
  if mm then for _, d in ipairs(mm:GetDescendants()) do if d:IsA("TextButton") and d.Visible then t[#t + 1] = d end end end
  return t
end
local function findTextButton(want)
  local w = norm(want)
  for _, d in ipairs(allBtns()) do if norm(d.Text) == w then return d end end
end
local function seatName(n)
  local nf = game:GetService("ReplicatedStorage"):FindFirstChild("Nations")
  local x = nf and nf:FindFirstChild(tostring(n))
  return x and tostring(x:GetAttribute("Name") or "") or ""
end
local nation = tonumber(p:GetAttribute("Nation")) or 1
local nn = seatName(nation)
log("inmenu", tostring(p:GetAttribute("InMenu")), "nation", tostring(nation), "name", nn)
local play = findTextButton("PLAY")
log("play", play and "found" or "nil")
if play then pcall(function() firesignal(play.Activated) end) task.wait(1.1) end
-- list seat cards
local seats = {}
for _, d in ipairs(allBtns()) do
  if d.Size.X.Offset == 205 and d.Size.Y.Offset == 330 then
    local label = ""
    for _, lab in ipairs(d:GetDescendants()) do if lab:IsA("TextLabel") then local t = norm(lab.Text); if #t > 3 and t ~= "LEADER" and t ~= "PEOPLE" and t ~= "FULL" and t ~= "CHOSEN" then label = tostring(lab.Text) end end end
    seats[#seats + 1] = { b = d, x = d.AbsolutePosition.X, label = label }
  end
end
table.sort(seats, function(a, b) return a.x < b.x end)
for i, s in ipairs(seats) do log("seat" .. i, s.label, tostring(math.floor(s.x))) end
local target = nil
for _, s in ipairs(seats) do if norm(s.label) == norm(nn) then target = s end end
if not target then target = seats[nation] end
log("target", target and target.label or "nil")
if target then pcall(function() firesignal(target.b.Activated) end) task.wait(0.5) end
local enter = findTextButton("ENTER")
log("enter", enter and "found" or "nil")
if enter then pcall(function() firesignal(enter.Activated) end) end
for i = 1, 16 do task.wait(0.5); if p.Character and not p:GetAttribute("InMenu") then break end end
out.inmenuAfter = tostring(p:GetAttribute("InMenu"))
out.hasChar = p.Character ~= nil
out.transition = tostring(p:GetAttribute("Transition"))
out.pickRefusedWhy = tostring(p:GetAttribute("PickRefusedWhy"))
out.pickRefused = tostring(p:GetAttribute("PickRefused"))
return out
