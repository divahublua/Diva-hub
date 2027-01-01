print("[diva-hub] Carregando...")
local P = game:GetService("Players")
local RS = game:GetService("RunService")
local LP = P.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")
for _, n in ipairs({"PvPHubONION","DivaHub"}) do
    local o = PG:FindFirstChild(n); if o then o:Destroy() end
end

local C = {
    Aim=false, AimDist=1000, AimSmooth=0.45,
    Speed=false, SpeedVal=60,
    ESP=false, AntiStun=false, WaterWalk=false, MaxLevel=750
}

local PINK = Color3.fromRGB(255,75,165)
local PINKL = Color3.fromRGB(255,115,185)
local PINKBG = Color3.fromRGB(40,18,32)

local SG = Instance.new("ScreenGui")
SG.Name = "DivaHub"; SG.ResetOnSpawn = false; SG.DisplayOrder = 99999; SG.Parent = PG

local function mkFloat(txt, y, col)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,90,0,36); b.Position = UDim2.new(0,12,0,y)
    b.BackgroundColor3 = Color3.fromRGB(20,20,22); b.Text = txt; b.TextColor3 = col
    b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Active = true; b.Parent = SG
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,7)
    return b
end
local MenuBtn = mkFloat("MENU", 70, PINKL)
local AimBtn = mkFloat("AIM OFF", 112, Color3.fromRGB(255,80,80))

local Panel = Instance.new("Frame")
Panel.Size = UDim2.new(0,340,0,230); Panel.Position = UDim2.new(0.5,-170,0.5,-115)
Panel.BackgroundColor3 = Color3.fromRGB(18,18,21); Panel.Visible = true; Panel.Parent = SG
Instance.new("UICorner", Panel).CornerRadius = UDim.new(0,10)
local ps = Instance.new("UIStroke"); ps.Color = Color3.fromRGB(55,42,50); ps.Parent = Panel

local function lbl(txt, pos, sz, col, parent)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1; l.Text = txt; l.TextColor3 = col
    l.Font = Enum.Font.GothamBold; l.TextSize = sz; l.Position = pos; l.Parent = parent
    return l
end
local Logo = lbl("diva-hub", UDim2.new(0,14,0,7), 17, PINKL, Panel)
Logo.Size = UDim2.new(0,120,0,26); Logo.TextXAlignment = Enum.TextXAlignment.Left
local Under = Instance.new("Frame"); Under.Size = UDim2.new(0,68,0,3); Under.Position = UDim2.new(0,14,0,31)
Under.BackgroundColor3 = PINK; Under.BorderSizePixel = 0; Under.Parent = Panel
Instance.new("UICorner", Under).CornerRadius = UDim.new(0,2)
local Badge = lbl("Blox Fruits PVP", UDim2.new(0,94,0,11), 10, PINKL, Panel)
Badge.Size = UDim2.new(0,108,0,22); Badge.BackgroundColor3 = Color3.fromRGB(38,18,30)
Instance.new("UICorner", Badge).CornerRadius = UDim.new(1,0)
local bst = Instance.new("UIStroke"); bst.Color = PINK; bst.Parent = Badge

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0,26,0,26); CloseBtn.Position = UDim2.new(1,-36,0,9)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220,55,55); CloseBtn.Text = "X"; CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold; CloseBtn.TextSize = 13; CloseBtn.Active = true; CloseBtn.Parent = Panel
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0,6)
local HL = Instance.new("Frame"); HL.Size = UDim2.new(1,0,0,1); HL.Position = UDim2.new(0,0,0,39)
HL.BackgroundColor3 = Color3.fromRGB(42,36,42); HL.BorderSizePixel = 0; HL.Parent = Panel

local Side = Instance.new("Frame"); Side.Size = UDim2.new(0,96,1,-40); Side.Position = UDim2.new(0,0,0,40)
Side.BackgroundTransparency = 1; Side.Parent = Panel
local SL = Instance.new("Frame"); SL.Size = UDim2.new(0,1,1,0); SL.Position = UDim2.new(1,-1,0,0)
SL.BackgroundColor3 = Color3.fromRGB(42,36,42); SL.BorderSizePixel = 0; SL.Parent = Side

local Content = Instance.new("Frame"); Content.Size = UDim2.new(1,-106,1,-48); Content.Position = UDim2.new(0,102,0,44)
Content.BackgroundTransparency = 1; Content.Parent = Panel
local CP = Instance.new("Frame"); CP.Size = UDim2.new(1,0,1,0); CP.BackgroundTransparency = 1; CP.Parent = Content
local MP = Instance.new("Frame"); MP.Size = UDim2.new(1,0,1,0); MP.BackgroundTransparency = 1; MP.Visible = false; MP.Parent = Content

local function mkCat(txt, y, on)
    local r = Instance.new("Frame"); r.Size = UDim2.new(1,-10,0,34); r.Position = UDim2.new(0,5,0,y)
    r.BackgroundColor3 = on and PINKBG or Color3.fromRGB(18,18,21); r.Parent = Side
    Instance.new("UICorner", r).CornerRadius = UDim.new(0,6)
    local bar = Instance.new("Frame"); bar.Size = UDim2.new(0,3,0,18); bar.Position = UDim2.new(0,0,0.5,-9)
    bar.BackgroundColor3 = PINK; bar.Visible = on; bar.Parent = r
    local l = lbl(txt, UDim2.new(0,10,0,0), 12, on and PINKL or Color3.fromRGB(190,190,200), r)
    l.Size = UDim2.new(1,-12,1,0); l.TextXAlignment = Enum.TextXAlignment.Left
    local h = Instance.new("TextButton"); h.Size = UDim2.new(1,0,1,0); h.BackgroundTransparency = 1; h.Text = ""; h.ZIndex = 10; h.Parent = r
    return r, l, bar, h
end
local CC, CCL, CCB, CCH = mkCat("Combate", 8, true)
local CM, CML, CMB, CMH = mkCat("Movimento", 48, false)

local function sec(p, txt)
    local b = Instance.new("Frame"); b.Size = UDim2.new(0,3,0,12); b.Position = UDim2.new(0,0,0,3); b.BackgroundColor3 = PINK; b.Parent = p
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,2)
    local l = lbl(txt, UDim2.new(0,8,0,0), 11, Color3.fromRGB(215,195,210), p); l.Size = UDim2.new(1,-10,0,18); l.TextXAlignment = Enum.TextXAlignment.Left
end

local function toggle(p, y, title, sub, get, set)
    local r = Instance.new("Frame"); r.Size = UDim2.new(1,0,0,36); r.Position = UDim2.new(0,0,0,y)
    r.BackgroundColor3 = Color3.fromRGB(28,28,32); r.Parent = p
    Instance.new("UICorner", r).CornerRadius = UDim.new(0,7)
    local t = lbl(title, UDim2.new(0,10,0,3), 12, Color3.fromRGB(240,240,245), r); t.Size = UDim2.new(0.7,0,0,16); t.TextXAlignment = Enum.TextXAlignment.Left
    local s = lbl(sub, UDim2.new(0,10,0,19), 9, Color3.fromRGB(135,125,135), r); s.Size = UDim2.new(0.7,0,0,12); s.TextXAlignment = Enum.TextXAlignment.Left
    local pill = Instance.new("Frame"); pill.Size = UDim2.new(0,40,0,20); pill.Position = UDim2.new(1,-48,0.5,-10)
    pill.BackgroundColor3 = Color3.fromRGB(45,45,50); pill.Parent = r; Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)
    local dot = Instance.new("Frame"); dot.Size = UDim2.new(0,16,0,16); dot.Position = UDim2.new(0,2,0.5,-8)
    dot.BackgroundColor3 = Color3.new(1,1,1); dot.Parent = pill; Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
    local function ref()
        local on = get(); pill.BackgroundColor3 = on and PINK or Color3.fromRGB(45,45,50)
        dot.Position = on and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8)
    end
    local h = Instance.new("TextButton"); h.Size = UDim2.new(1,0,1,0); h.BackgroundTransparency = 1; h.Text = ""; h.ZIndex = 10; h.Parent = r
    h.MouseButton1Click:Connect(function()
        pcall(function() set(not get()) end); ref()
    end)
    ref(); return ref
end

local function valRow(p, y, title, sub, init, maxv, cb)
    local r = Instance.new("Frame"); r.Size = UDim2.new(1,0,0,36); r.Position = UDim2.new(0,0,0,y)
    r.BackgroundColor3 = Color3.fromRGB(28,28,32); r.Parent = p; Instance.new("UICorner", r).CornerRadius = UDim.new(0,7)
    local t = lbl(title, UDim2.new(0,10,0,3), 12, Color3.fromRGB(240,240,245), r); t.Size = UDim2.new(0.65,0,0,16); t.TextXAlignment = Enum.TextXAlignment.Left
    local s = lbl(sub, UDim2.new(0,10,0,19), 9, Color3.fromRGB(135,125,135), r); s.Size = UDim2.new(0.65,0,0,12); s.TextXAlignment = Enum.TextXAlignment.Left
    local box = Instance.new("TextBox"); box.Size = UDim2.new(0,52,0,24); box.Position = UDim2.new(1,-58,0.5,-12)
    box.BackgroundColor3 = Color3.fromRGB(14,14,16); box.Text = tostring(init); box.TextColor3 = PINKL
    box.Font = Enum.Font.GothamBold; box.TextSize = 12; box.Active = true; box.ZIndex = 15; box.Parent = r
    Instance.new("UICorner", box).CornerRadius = UDim.new(0,5)
    box.FocusLost:Connect(function()
        local n = tonumber(box.Text)
        if n then n = math.clamp(n, 1, maxv); cb(n); box.Text = tostring(n) else box.Text = tostring(init) end
    end)
end

-- ===== LOGICA =====
local espData, locked, waterPlate = {}, nil, nil

local function valid(p)
    if not p or p == LP or not p.Character then return false end
    local h, r, u = p.Character:FindFirstChild("Head"), p.Character:FindFirstChild("HumanoidRootPart"), p.Character:FindFirstChildOfClass("Humanoid")
    if not h or not r or not u or u.Health <= 0 then return false end
    local mr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    return mr ~= nil and (r.Position - mr.Position).Magnitude <= C.AimDist
end

local function pick()
    local mr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not mr then return nil end
    local best, bd = nil, math.huge
    for _, p in ipairs(P:GetPlayers()) do
        if valid(p) then
            local d = (p.Character.HumanoidRootPart.Position - mr.Position).Magnitude
            if d < bd then bd = d; best = p end
        end
    end
    return best
end

local function getLvl(p)
    local ls = p:FindFirstChild("leaderstats")
    if ls then
        for _, v in ipairs(ls:GetChildren()) do
            local n = string.lower(v.Name)
            if n == "level" or n == "lvl" then local num = tonumber(v.Value); if num then return num end end
        end
    end
    local a = p:GetAttribute("Level") or p:GetAttribute("level") or p:GetAttribute("Lv")
    if a then return tonumber(a) end
    for _, obj in ipairs(p:GetDescendants()) do
        local n = string.lower(obj.Name)
        if (n == "level" or n == "lvl") and obj.Value ~= nil then
            local num = tonumber(obj.Value) or tonumber(string.match(tostring(obj.Value), "%d+"))
            if num then return num end
        end
    end
end

local function rmESP(p)
    local d = espData[p]; if not d then return end
    pcall(function() if d.hl then d.hl:Destroy() end end)
    pcall(function() if d.bb then d.bb:Destroy() end end)
    espData[p] = nil
end

local function applyESP(p)
    if p == LP or not p.Character then return end
    local ch, h, u = p.Character, p.Character:FindFirstChild("Head"), p.Character:FindFirstChildOfClass("Humanoid")
    if not h or not u or u.Health <= 0 then return end
    rmESP(p)
    local hl = Instance.new("Highlight"); hl.Adornee = ch; hl.FillColor = PINK; hl.OutlineColor = Color3.new(1,1,1)
    hl.FillTransparency = 0.85; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent = ch
    local bb = Instance.new("BillboardGui"); bb.Adornee = h; bb.Size = UDim2.new(0,160,0,56); bb.StudsOffset = Vector3.new(0,2,0); bb.AlwaysOnTop = true; bb.Parent = h
    local nl = lbl(p.Name, UDim2.new(0,0,0,0), 13, Color3.new(1,1,1), bb); nl.Size = UDim2.new(1,0,0,18); nl.TextStrokeTransparency = 0
    local lv = lbl("Nivel ?", UDim2.new(0,0,0,19), 12, Color3.fromRGB(255,220,80), bb); lv.Size = UDim2.new(1,0,0,18); lv.TextStrokeTransparency = 0
    local dl = lbl("0m", UDim2.new(0,0,0,38), 11, PINKL, bb); dl.Size = UDim2.new(1,0,0,18); dl.TextStrokeTransparency = 0
    espData[p] = {hl=hl, bb=bb, dl=dl, lv=lv, ch=ch, h=h}
end

local function refreshESP()
    for _, p in ipairs(P:GetPlayers()) do
        if p ~= LP then if C.ESP then applyESP(p) else rmESP(p) end end
    end
end

local STUN = {"stun","freeze","frozen","root","rooted","slow","web","ice","paralyze","paralyzed","sleep","trapped","bind","chained","ragdoll","downed","knocked","busy","tased","shocked","immobilize"}
local function antiStun()
    local ch = LP.Character; if not ch then return end
    local hrp, hum = ch:FindFirstChild("HumanoidRootPart"), ch:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    pcall(function() hrp.Anchored = false; hum.PlatformStand = false; hum.Sit = false end)
    for _, o in ipairs(ch:GetDescendants()) do
        local nm = string.lower(o.Name)
        for _, kw in ipairs(STUN) do
            if string.find(nm, kw, 1, true) then
                pcall(function()
                    if o:IsA("BoolValue") then o.Value = false
                    elseif o:IsA("NumberValue") then o.Value = 0
                    elseif o:IsA("StringValue") then o.Value = ""
                    elseif o:IsA("Part") then o.CanCollide = false end
                end)
                break
            end
        end
        pcall(function()
            if o:IsA("AlignPosition") or o:IsA("AlignOrientation") or o:IsA("RopeConstraint") or o:IsA("SpringConstraint") then o.Enabled = false end
        end)
    end
    pcall(function()
        hum.WalkSpeed = C.Speed and C.SpeedVal or 16; hum.JumpPower = 50; hum.JumpHeight = 7.2
        local s = hum:GetState()
        if s == Enum.HumanoidStateType.Physics or s == Enum.HumanoidStateType.FallingDown or s == Enum.HumanoidStateType.GettingUp then
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
    end)
end

local function setWater(on)
    if on then
        local ch = LP.Character; local hrp, hum = ch and ch:FindFirstChild("HumanoidRootPart"), ch and ch:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        end) end
        if not waterPlate or not waterPlate.Parent then
            waterPlate = Instance.new("Part"); waterPlate.Name = "WaterPlate"; waterPlate.Size = Vector3.new(2000,2,2000)
            waterPlate.Position = Vector3.new(hrp and hrp.Position.X or 0, -1, hrp and hrp.Position.Z or 0)
            waterPlate.Anchored = true; waterPlate.CanCollide = true; waterPlate.Transparency = 1; waterPlate.Massless = true
            waterPlate.CastShadow = false; waterPlate.Parent = workspace
        end
        if hrp and hrp.Position.Y < 2.8 then hrp.CFrame = CFrame.new(hrp.Position.X, 3.4, hrp.Position.Z) end
    else
        if waterPlate then waterPlate:Destroy(); waterPlate = nil end
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        end) end
    end
end

-- ===== UI CONEXOES =====
sec(CP, "COMBATE")
toggle(CP, 20, "Anti-Stun", "Remove state / ragdoll", function() return C.AntiStun end, function(v) C.AntiStun = v end)
toggle(CP, 62, "Spy (ESP)", "Ver jogadores + nivel", function() return C.ESP end, function(v) C.ESP = v; refreshESP() end)

sec(MP, "MOVIMENTO")
toggle(MP, 20, "Speed", "WalkSpeed boost", function() return C.Speed end, function(v) C.Speed = v end)
toggle(MP, 58, "WaterWalk", "Andar na agua", function() return C.WaterWalk end, function(v) C.WaterWalk = v; setWater(v) end)
local aimRef = toggle(MP, 96, "Aimbot Lock", "Trava em 1 alvo", function() return C.Aim end, function(v)
    C.Aim = v; locked = v and pick() or nil
    AimBtn.Text = v and "AIM ON" or "AIM OFF"
    AimBtn.TextColor3 = v and PINKL or Color3.fromRGB(255,80,80)
end)
valRow(MP, 134, "Aim Distance", "Max range (50-5000)", C.AimDist, 5000, function(n) C.AimDist = n end)

local function setTab(comb)
    CP.Visible = comb; MP.Visible = not comb
    CC.BackgroundColor3 = comb and PINKBG or Color3.fromRGB(18,18,21); CCL.TextColor3 = comb and PINKL or Color3.fromRGB(190,190,200); CCB.Visible = comb
    CM.BackgroundColor3 = (not comb) and PINKBG or Color3.fromRGB(18,18,21); CML.TextColor3 = (not comb) and PINKL or Color3.fromRGB(190,190,200); CMB.Visible = not comb
end
CCH.MouseButton1Click:Connect(function() setTab(true) end)
CMH.MouseButton1Click:Connect(function() setTab(false) end)
MenuBtn.MouseButton1Click:Connect(function() Panel.Visible = not Panel.Visible end)
CloseBtn.MouseButton1Click:Connect(function() Panel.Visible = false end)
AimBtn.MouseButton1Click:Connect(function()
    C.Aim = not C.Aim; locked = C.Aim and pick() or nil
    AimBtn.Text = C.Aim and "AIM ON" or "AIM OFF"
    AimBtn.TextColor3 = C.Aim and PINKL or Color3.fromRGB(255,80,80)
    aimRef()
end)

-- ===== LOOP PRINCIPAL UNICO =====
RS.RenderStepped:Connect(function(dt)
    local ch = LP.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")

    if C.Speed and hum then hum.WalkSpeed = C.SpeedVal end
    if C.AntiStun then antiStun() end

    if C.WaterWalk and hrp and hum then
        if not waterPlate or not waterPlate.Parent then setWater(true) end
        waterPlate.CFrame = CFrame.new(hrp.Position.X, -1, hrp.Position.Z)
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
            if hum:GetState() == Enum.HumanoidStateType.Swimming then hum:ChangeState(Enum.HumanoidStateType.Running) end
            if hum.JumpPower < 50 then hum.JumpPower = 50 end
        end)
        if hrp.Position.Y < 3.2 then
            local v = hrp.AssemblyLinearVelocity
            if v.Y < 0 then hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z) end
            if hrp.Position.Y < 2.2 then hrp.CFrame = CFrame.new(hrp.Position.X, 3.2, hrp.Position.Z) end
        end
    end

    if C.Aim then
        if not locked or not valid(locked) then locked = pick() end
        if locked and locked.Character then
            local h = locked.Character:FindFirstChild("Head")
            if h then
                local cam = workspace.CurrentCamera
                cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, h.Position), C.AimSmooth)
            end
        end
    else locked = nil end

    if C.ESP then
        for _, p in ipairs(P:GetPlayers()) do
            if p ~= LP then
                local pc = p.Character; local ph = pc and pc:FindFirstChild("Head"); local pu = pc and pc:FindFirstChildOfClass("Humanoid")
                local d = espData[p]
                if pc and ph and pu and pu.Health > 0 then
                    if not d or d.ch ~= pc or d.h ~= ph or not d.hl or not d.hl.Parent or not d.bb or not d.bb.Parent then applyESP(p) end
                elseif d then rmESP(p) end
            end
        end
        if hrp then
            for p, d in pairs(espData) do
                local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                if r then
                    d.dl.Text = string.format("%dm", math.floor((r.Position - hrp.Position).Magnitude))
                    local l = getLvl(p)
                    if l then
                        d.lv.Text = l >= C.MaxLevel and string.format("Nivel %d (MAX)", l) or string.format("Nivel %d", l)
                        d.lv.TextColor3 = l >= C.MaxLevel and Color3.fromRGB(255,80,80) or Color3.fromRGB(255,220,80)
                    else
                        d.lv.Text = "Nivel ?"; d.lv.TextColor3 = Color3.fromRGB(160,160,160)
                    end
                end
            end
        end
    end
end)

P.PlayerRemoving:Connect(function(p) rmESP(p) end)
LP.CharacterAdded:Connect(function() task.wait(1); if C.ESP then refreshESP() end end)
print("[diva-hub] Carregado com sucesso!")
