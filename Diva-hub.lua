print("[diva-hub] Carregando...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

local C = {
    Hitbox = false, HitboxVis = true, HitboxSize = 30,
    Aim = false, AimDist = 1000, AimSmooth = 0.45,
    Speed = false, SpeedVal = 60,
    ESP = false, AntiStun = false, WaterWalk = false,
    MaxLevel = 750
}

-- ===== INTERFACE ESTILO DIVA-HUB (ROSA) =====
local PG = LP:WaitForChild("PlayerGui")
local old1 = PG:FindFirstChild("PvPHubONION")
local old2 = PG:FindFirstChild("DivaHub")
if old1 then old1:Destroy() end
if old2 then old2:Destroy() end

local SG = Instance.new("ScreenGui")
SG.Name = "DivaHub"
SG.ResetOnSpawn = false
SG.DisplayOrder = 99999
SG.Parent = PG

local PINK = Color3.fromRGB(255, 75, 165)
local PINK_LIGHT = Color3.fromRGB(255, 115, 185)
local PINK_DARK_BG = Color3.fromRGB(40, 18, 32)
local PINK_BADGE_BG = Color3.fromRGB(38, 18, 30)

local function makeFloatBtn(txt, y, col)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 90, 0, 36)
    b.Position = UDim2.new(0, 12, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
    b.Text = txt
    b.TextColor3 = col
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Active = true
    b.Parent = SG
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end

local MenuBtn = makeFloatBtn("MENU", 70, PINK_LIGHT)
local AimBtn  = makeFloatBtn("AIM OFF", 112, Color3.fromRGB(255, 80, 80))

local Panel = Instance.new("Frame")
Panel.Size = UDim2.new(0, 340, 0, 272)
Panel.Position = UDim2.new(0.5, -170, 0.5, -136)
Panel.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
Panel.Visible = true
Panel.Parent = SG
Instance.new("UICorner", Panel).CornerRadius = UDim.new(0, 10)

local PStroke = Instance.new("UIStroke")
PStroke.Color = Color3.fromRGB(55, 42, 50)
PStroke.Thickness = 1
PStroke.Parent = Panel

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0, 120, 0, 26)
Logo.Position = UDim2.new(0, 14, 0, 7)
Logo.BackgroundTransparency = 1
Logo.Text = "diva-hub"
Logo.TextColor3 = PINK_LIGHT
Logo.Font = Enum.Font.GothamBold
Logo.TextSize = 17
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = Panel

local LogoUnderline = Instance.new("Frame")
LogoUnderline.Size = UDim2.new(0, 68, 0, 3)
LogoUnderline.Position = UDim2.new(0, 14, 0, 31)
LogoUnderline.BackgroundColor3 = PINK
LogoUnderline.BorderSizePixel = 0
LogoUnderline.Parent = Panel
Instance.new("UICorner", LogoUnderline).CornerRadius = UDim.new(0, 2)

local Badge = Instance.new("TextLabel")
Badge.Size = UDim2.new(0, 108, 0, 22)
Badge.Position = UDim2.new(0, 94, 0, 11)
Badge.BackgroundColor3 = PINK_BADGE_BG
Badge.Text = "Blox Fruits PVP"
Badge.TextColor3 = PINK_LIGHT
Badge.Font = Enum.Font.GothamBold
Badge.TextSize = 10
Badge.Parent = Panel
Instance.new("UICorner", Badge).CornerRadius = UDim.new(1, 0)
local BStroke = Instance.new("UIStroke")
BStroke.Color = PINK
BStroke.Thickness = 1
BStroke.Parent = Badge

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -36, 0, 9)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 55, 55)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.Active = true
CloseBtn.Parent = Panel
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, 0, 0, 1)
HeaderLine.Position = UDim2.new(0, 0, 0, 39)
HeaderLine.BackgroundColor3 = Color3.fromRGB(42, 36, 42)
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Panel

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 96, 1, -40)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundTransparency = 1
Sidebar.Parent = Panel

local SideLine = Instance.new("Frame")
SideLine.Size = UDim2.new(0, 1, 1, 0)
SideLine.Position = UDim2.new(1, -1, 0, 0)
SideLine.BackgroundColor3 = Color3.fromRGB(42, 36, 42)
SideLine.BorderSizePixel = 0
SideLine.Parent = Sidebar

local function makeCatBtn(txt, y, active)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -10, 0, 34)
    row.Position = UDim2.new(0, 5, 0, y)
    row.BackgroundColor3 = active and PINK_DARK_BG or Color3.fromRGB(18, 18, 21)
    row.Parent = Sidebar
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 3, 0, 18)
    bar.Position = UDim2.new(0, 0, 0.5, -9)
    bar.BackgroundColor3 = PINK
    bar.Visible = active
    bar.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt
    lbl.TextColor3 = active and PINK_LIGHT or Color3.fromRGB(190, 190, 200)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Active = false
    lbl.Parent = row

    local hit = Instance.new("TextButton")
    hit.Size = UDim2.new(1, 0, 1, 0)
    hit.BackgroundTransparency = 1
    hit.Text = ""
    hit.Active = true
    hit.ZIndex = 10
    hit.Parent = row

    return row, lbl, bar, hit
end

local CatCombate, CatCombateLbl, CatCombateBar, CatCombateHit = makeCatBtn("Combate", 8, true)
local CatMov, CatMovLbl, CatMovBar, CatMovHit = makeCatBtn("Movimento", 48, false)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -106, 1, -48)
Content.Position = UDim2.new(0, 102, 0, 44)
Content.BackgroundTransparency = 1
Content.Parent = Panel

local CombatePage = Instance.new("Frame")
CombatePage.Size = UDim2.new(1, 0, 1, 0)
CombatePage.BackgroundTransparency = 1
CombatePage.Visible = true
CombatePage.Parent = Content

local MovPage = Instance.new("Frame")
MovPage.Size = UDim2.new(1, 0, 1, 0)
MovPage.BackgroundTransparency = 1
MovPage.Visible = false
MovPage.Parent = Content

local function makeSectionHeader(parent, txt)
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 3, 0, 12)
    bar.Position = UDim2.new(0, 0, 0, 3)
    bar.BackgroundColor3 = PINK
    bar.Parent = parent
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 2)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, 18)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt
    lbl.TextColor3 = Color3.fromRGB(215, 195, 210)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
end

local function makeToggleRow(parent, y, title, sub, getFn, setFn)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.Position = UDim2.new(0, 0, 0, y)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
    local rs = Instance.new("UIStroke")
    rs.Color = Color3.fromRGB(48, 42, 48)
    rs.Thickness = 1
    rs.Parent = row

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(0.7, 0, 0, 16)
    t.Position = UDim2.new(0, 10, 0, 3)
    t.BackgroundTransparency = 1
    t.Text = title
    t.TextColor3 = Color3.fromRGB(240, 240, 245)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 12
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Active = false
    t.Parent = row

    local s = Instance.new("TextLabel")
    s.Size = UDim2.new(0.7, 0, 0, 12)
    s.Position = UDim2.new(0, 10, 0, 19)
    s.BackgroundTransparency = 1
    s.Text = sub
    s.TextColor3 = Color3.fromRGB(135, 125, 135)
    s.Font = Enum.Font.Gotham
    s.TextSize = 9
    s.TextXAlignment = Enum.TextXAlignment.Left
    s.Active = false
    s.Parent = row

    local pill = Instance.new("Frame")
    pill.Size = UDim2.new(0, 40, 0, 20)
    pill.Position = UDim2.new(1, -48, 0.5, -10)
    pill.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    pill.Parent = row
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 16, 0, 16)
    dot.Position = UDim2.new(0, 2, 0.5, -8)
    dot.BackgroundColor3 = Color3.new(1, 1, 1)
    dot.Parent = pill
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local on = getFn()
        pill.BackgroundColor3 = on and PINK or Color3.fromRGB(45, 45, 50)
        dot.Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    end

    local hit = Instance.new("TextButton")
    hit.Size = UDim2.new(1, 0, 1, 0)
    hit.BackgroundTransparency = 1
    hit.Text = ""
    hit.Active = true
    hit.ZIndex = 10
    hit.Parent = row

    hit.MouseButton1Click:Connect(function()
        local ok, err = pcall(function()
            setFn(not getFn())
        end)
        if not ok then warn("[diva-hub] Erro no toggle:", err) end
        refresh()
    end)

    refresh()
    return refresh
end

local function makeValueRow(parent, y, title, sub, initVal, maxVal, onChanged)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.Position = UDim2.new(0, 0, 0, y)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
    local rs = Instance.new("UIStroke")
    rs.Color = Color3.fromRGB(48, 42, 48)
    rs.Thickness = 1
    rs.Parent = row

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(0.65, 0, 0, 16)
    t.Position = UDim2.new(0, 10, 0, 3)
    t.BackgroundTransparency = 1
    t.Text = title
    t.TextColor3 = Color3.fromRGB(240, 240, 245)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 12
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Active = false
    t.Parent = row

    local s = Instance.new("TextLabel")
    s.Size = UDim2.new(0.65, 0, 0, 12)
    s.Position = UDim2.new(0, 10, 0, 19)
    s.BackgroundTransparency = 1
    s.Text = sub
    s.TextColor3 = Color3.fromRGB(135, 125, 135)
    s.Font = Enum.Font.Gotham
    s.TextSize = 9
    s.TextXAlignment = Enum.TextXAlignment.Left
    s.Active = false
    s.Parent = row

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 48, 0, 24)
    box.Position = UDim2.new(1, -56, 0.5, -12)
    box.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
    box.Text = tostring(initVal)
    box.TextColor3 = PINK_LIGHT
    box.Font = Enum.Font.GothamBold
    box.TextSize = 12
    box.Active = true
    box.ZIndex = 15
    box.Parent = row
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 5)
    local bs = Instance.new("UIStroke")
    bs.Color = Color3.fromRGB(55, 45, 55)
    bs.Thickness = 1
    bs.Parent = box

    box.FocusLost:Connect(function()
        local n = tonumber(box.Text)
        if n then
            n = math.clamp(n, 1, maxVal)
            onChanged(n)
            box.Text = tostring(n)
        else
            box.Text = tostring(initVal)
        end
    end)
end

-- ===== LOGICA DO JOGO =====
local hbData = {}
local espData = {}
local locked = nil

local function refreshHB() end
local function refreshESP() end
local function updateHitboxForPlayer() end
local function removeHB() end
local function applyESP() end
local function removeESP() end
local function pickTarget() return nil end

local function validTarget(p)
    if not p or p == LP or not p.Character then return false end
    local h = p.Character:FindFirstChild("Head")
    local r = p.Character:FindFirstChild("HumanoidRootPart")
    local u = p.Character:FindFirstChildOfClass("Humanoid")
    if not h or not r or not u or u.Health <= 0 then return false end
    local myR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not myR then return false end
    return (r.Position - myR.Position).Magnitude <= C.AimDist
end

function pickTarget()
    local myR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not myR then return nil end
    local best, bd = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if validTarget(p) then
            local d = (p.Character.HumanoidRootPart.Position - myR.Position).Magnitude
            if d < bd then bd = d; best = p end
        end
    end
    return best
end

-- ===== HITBOX =====
function removeHB(p)
    local d = hbData[p]
    if not d then return end
    if d.conn then d.conn:Disconnect() end
    if d.head and d.head.Parent then
        pcall(function()
            d.head.Size = d.oSize
            d.head.Transparency = d.oTrans
            d.head.CanCollide = d.oCan
            d.head.Massless = d.oMass
        end)
    end
    if d.adorn then d.adorn:Destroy() end
    hbData[p] = nil
end

function updateHitboxForPlayer(p)
    if p == LP or not p.Character then return end
    local head = p.Character:FindFirstChild("Head")
    local hum = p.Character:FindFirstChildOfClass("Humanoid")
    if not head or not hum or hum.Health <= 0 then
        removeHB(p)
        return
    end

    local d = hbData[p]
    if not d then
        d = {
            head = head,
            oSize = head.Size,
            oTrans = head.Transparency,
            oCan = head.CanCollide,
            oMass = head.Massless,
            adorn = nil,
            conn = nil
        }
        hbData[p] = d
    end

    local sizeStuds
    if C.Hitbox then
        sizeStuds = math.clamp(C.HitboxSize / 6, 1.5, 10)
        pcall(function()
            head.Size = Vector3.new(sizeStuds, sizeStuds, sizeStuds)
            head.Transparency = 1
            head.CanCollide = false
            head.Massless = true
        end)
    else
        pcall(function()
            head.Size = d.oSize
            head.Transparency = d.oTrans
            head.CanCollide = d.oCan
            head.Massless = d.oMass
        end)
        sizeStuds = d.oSize.X
    end

    if C.HitboxVis or C.Hitbox then
        if not d.adorn or not d.adorn.Parent then
            local ad = Instance.new("BoxHandleAdornment")
            ad.Name = "HitboxBox"
            ad.Adornee = head
            ad.AlwaysOnTop = true
            ad.Color3 = Color3.fromRGB(255, 255, 255)
            ad.Transparency = 0.8
            ad.Size = Vector3.new(sizeStuds, sizeStuds, sizeStuds)
            ad.Parent = head
            d.adorn = ad
        else
            d.adorn.Size = Vector3.new(sizeStuds, sizeStuds, sizeStuds)
            d.adorn.Transparency = 0.8
            d.adorn.Enabled = true
        end
    else
        if d.adorn then d.adorn:Destroy(); d.adorn = nil end
    end

    if not d.conn then
        d.conn = RunService.Heartbeat:Connect(function()
            if not p.Character or not head.Parent or hum.Health <= 0 then
                if d.conn then d.conn:Disconnect(); d.conn = nil end
                return
            end
            if C.Hitbox then
                local ns = math.clamp(C.HitboxSize / 6, 1.5, 10)
                pcall(function()
                    head.Size = Vector3.new(ns, ns, ns)
                    head.Transparency = 1
                end)
                if d.adorn and d.adorn.Parent then
                    d.adorn.Size = Vector3.new(ns, ns, ns)
                end
            end
            if d.adorn and d.adorn.Parent then
                d.adorn.Enabled = (C.HitboxVis or C.Hitbox)
            end
        end)
    end
end

function refreshHB()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            if C.Hitbox or C.HitboxVis then
                updateHitboxForPlayer(p)
            else
                removeHB(p)
            end
        end
    end
end

local function scanLevel(root)
    if not root then return nil end
    for _, obj in ipairs(root:GetDescendants()) do
        local n = string.lower(obj.Name)
        if n == "level" or n == "lvl" then
            local v = obj.Value
            local num = tonumber(v) or tonumber(string.match(tostring(v), "%d+"))
            if num then return num end
        end
    end
    return nil
end

local function getLevel(p)
    local ls = p:FindFirstChild("leaderstats")
    if ls then
        for _, v in ipairs(ls:GetChildren()) do
            local n = string.lower(v.Name)
            if n == "level" or n == "lvl" then
                local num = tonumber(v.Value)
                if num then return num end
            end
        end
    end
    local a = p:GetAttribute("Level") or p:GetAttribute("level") or p:GetAttribute("Lv")
    if a then return tonumber(a) end
    return scanLevel(p)
end

function removeESP(p)
    local d = espData[p]
    if not d then return end
    if d.hl then d.hl:Destroy() end
    if d.bb then d.bb:Destroy() end
    espData[p] = nil
end

function applyESP(p)
    if p == LP or not p.Character then return end
    local head = p.Character:FindFirstChild("Head")
    if not head then return end
    removeESP(p)

    local hl = Instance.new("Highlight")
    hl.Adornee = p.Character
    hl.FillColor = PINK
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.FillTransparency = 0.85
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = p.Character

    local bb = Instance.new("BillboardGui")
    bb.Adornee = head
    bb.Size = UDim2.new(0, 160, 0, 56)
    bb.StudsOffset = Vector3.new(0, 2, 0)
    bb.AlwaysOnTop = true
    bb.Parent = head

    local nl = Instance.new("TextLabel")
    nl.Size = UDim2.new(1, 0, 0, 18)
    nl.BackgroundTransparency = 1
    nl.Text = p.Name
    nl.TextColor3 = Color3.new(1, 1, 1)
    nl.TextStrokeTransparency = 0
    nl.Font = Enum.Font.GothamBold
    nl.TextSize = 13
    nl.Parent = bb

    local lv = Instance.new("TextLabel")
    lv.Size = UDim2.new(1, 0, 0, 18)
    lv.Position = UDim2.new(0, 0, 0, 19)
    lv.BackgroundTransparency = 1
    lv.Text = "Nivel ?"
    lv.TextColor3 = Color3.fromRGB(255, 220, 80)
    lv.TextStrokeTransparency = 0
    lv.Font = Enum.Font.GothamBold
    lv.TextSize = 12
    lv.Parent = bb

    local dl = Instance.new("TextLabel")
    dl.Size = UDim2.new(1, 0, 0, 18)
    dl.Position = UDim2.new(0, 0, 0, 38)
    dl.BackgroundTransparency = 1
    dl.Text = "0m"
    dl.TextColor3 = PINK_LIGHT
    dl.TextStrokeTransparency = 0
    dl.Font = Enum.Font.Gotham
    dl.TextSize = 11
    dl.Parent = bb

    espData[p] = { hl = hl, bb = bb, dl = dl, lv = lv }
end

function refreshESP()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            if C.ESP then applyESP(p) else removeESP(p) end
        end
    end
end

local STUN_KWS = {
    "stun", "freeze", "frozen", "root", "rooted", "slow",
    "web", "ice", "paralyze", "paralyzed", "sleep", "trapped",
    "bind", "chained", "ragdoll", "downed", "knocked", "busy",
    "tased", "shocked", "immobilize"
}

local function clearStun()
    local ch = LP.Character
    if not ch then return end
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    local hum = ch:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    pcall(function()
        hrp.Anchored = false
        hum.PlatformStand = false
        hum.Sit = false
    end)

    for _, obj in ipairs(ch:GetDescendants()) do
        local nm = string.lower(obj.Name)
        for _, kw in ipairs(STUN_KWS) do
            if string.find(nm, kw, 1, true) then
                pcall(function()
                    if obj:IsA("BoolValue") then obj.Value = false
                    elseif obj:IsA("NumberValue") then obj.Value = 0
                    elseif obj:IsA("StringValue") then obj.Value = ""
                    elseif obj:IsA("Part") then obj.CanCollide = false end
                end)
                break
            end
        end
        pcall(function()
            if obj:IsA("AlignPosition") or obj:IsA("AlignOrientation")
               or obj:IsA("RopeConstraint") or obj:IsA("SpringConstraint") then
                obj.Enabled = false
            end
        end)
    end

    pcall(function()
        hum.WalkSpeed = C.Speed and C.SpeedVal or 16
        hum.JumpPower = 50
        hum.JumpHeight = 7.2
    end)

    pcall(function()
        local s = hum:GetState()
        if s == Enum.HumanoidStateType.Physics or s == Enum.HumanoidStateType.FallingDown or s == Enum.HumanoidStateType.GettingUp then
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
    end)
end

-- WATERWALK
local waterPlate = nil

local function setWaterWalk(on)
    if on then
        local ch = LP.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            end)
        end
        if not waterPlate or not waterPlate.Parent then
            waterPlate = Instance.new("Part")
            waterPlate.Name = "HugeInvisibleWaterPlate"
            waterPlate.Size = Vector3.new(2000, 2, 2000)
            waterPlate.Position = Vector3.new(hrp and hrp.Position.X or 0, -1, hrp and hrp.Position.Z or 0)
            waterPlate.Anchored = true
            waterPlate.CanCollide = true
            waterPlate.Transparency = 1
            waterPlate.Massless = true
            waterPlate.CastShadow = false
            waterPlate.Material = Enum.Material.SmoothPlastic
            waterPlate.Parent = workspace
        end
        if hrp and hrp.Position.Y < 2.8 then
            hrp.CFrame = CFrame.new(hrp.Position.X, 3.4, hrp.Position.Z)
        end
    else
        if waterPlate then waterPlate:Destroy(); waterPlate = nil end
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            end)
        end
    end
end

local function updateWaterWalk()
    local ch = LP.Character
    if not ch then return end
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    local hum = ch:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    if not waterPlate or not waterPlate.Parent then
        setWaterWalk(true)
    end

    waterPlate.CFrame = CFrame.new(hrp.Position.X, -1, hrp.Position.Z)

    pcall(function()
        hrp.Anchored = false
        hum.PlatformStand = false
        hum.Sit = false
        hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
        if hum:GetState() == Enum.HumanoidStateType.Swimming then
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
        if hum.JumpPower < 50 then hum.JumpPower = 50 end
        if hum.JumpHeight < 7.2 then hum.JumpHeight = 7.2 end
        if not C.Speed and hum.WalkSpeed < 16 then
            hum.WalkSpeed = 16
        end
    end)

    local SURFACE_HRP_Y = 3.2
    local v = hrp.AssemblyLinearVelocity

    if hrp.Position.Y < SURFACE_HRP_Y then
        if v.Y < 0 then
            hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
        end
        if hrp.Position.Y < 2.2 then
            hrp.CFrame = CFrame.new(hrp.Position.X, SURFACE_HRP_Y, hrp.Position.Z)
        end
    end
end

-- ===== ABAS =====
makeSectionHeader(CombatePage, "COMBATE / HITBOX")
makeToggleRow(CombatePage, 20, "Hitbox Expander", "Expand target head (M1/Gun)",
    function() return C.Hitbox end,
    function(v) C.Hitbox = v; refreshHB() end)

makeToggleRow(CombatePage, 58, "Hitbox Visual", "Outline on heads",
    function() return C.HitboxVis end,
    function(v) C.HitboxVis = v; refreshHB() end)

makeValueRow(CombatePage, 96, "Hitbox Size", "Head expansion (1-50)", C.HitboxSize, 50,
    function(n) C.HitboxSize = n; refreshHB() end)

makeToggleRow(CombatePage, 134, "Anti-Stun", "Remove state / ragdoll",
    function() return C.AntiStun end,
    function(v) C.AntiStun = v end)

makeToggleRow(CombatePage, 172, "Spy (ESP)", "Ver jogadores + nivel",
    function() return C.ESP end,
    function(v) C.ESP = v; refreshESP() end)

makeSectionHeader(MovPage, "MOVIMENTO")
makeToggleRow(MovPage, 20, "Speed", "WalkSpeed boost",
    function() return C.Speed end,
    function(v) C.Speed = v end)

makeToggleRow(MovPage, 58, "WaterWalk", "Andar na agua",
    function() return C.WaterWalk end,
    function(v) C.WaterWalk = v; setWaterWalk(v) end)

local aimRowRefresh = makeToggleRow(MovPage, 96, "Aimbot Lock", "Trava em 1 alvo",
    function() return C.Aim end,
    function(v)
        C.Aim = v
        locked = C.Aim and pickTarget() or nil
        AimBtn.Text = C.Aim and "AIM ON" or "AIM OFF"
        AimBtn.TextColor3 = C.Aim and PINK_LIGHT or Color3.fromRGB(255, 80, 80)
    end)

makeValueRow(MovPage, 134, "Aim Distance", "Max lock range (50-5000)", C.AimDist, 5000,
    function(n) C.AimDist = n end)

-- ===== TROCA DE ABAS =====
local function setTab(combate)
    CombatePage.Visible = combate
    MovPage.Visible = not combate

    CatCombate.BackgroundColor3 = combate and PINK_DARK_BG or Color3.fromRGB(18, 18, 21)
    CatCombateLbl.TextColor3 = combate and PINK_LIGHT or Color3.fromRGB(190, 190, 200)
    CatCombateBar.Visible = combate

    CatMov.BackgroundColor3 = (not combate) and PINK_DARK_BG or Color3.fromRGB(18, 18, 21)
    CatMovLbl.TextColor3 = (not combate) and PINK_LIGHT or Color3.fromRGB(190, 190, 200)
    CatMovBar.Visible = not combate
end

CatCombateHit.MouseButton1Click:Connect(function() setTab(true) end)
CatMovHit.MouseButton1Click:Connect(function() setTab(false) end)

MenuBtn.MouseButton1Click:Connect(function()
    Panel.Visible = not Panel.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    Panel.Visible = false
end)

AimBtn.MouseButton1Click:Connect(function()
    C.Aim = not C.Aim
    locked = C.Aim and pickTarget() or nil
    AimBtn.Text = C.Aim and "AIM ON" or "AIM OFF"
    AimBtn.TextColor3 = C.Aim and PINK_LIGHT or Color3.fromRGB(255, 80, 80)
    if aimRowRefresh then aimRowRefresh() end
end)

-- ===== LOOPS =====
RunService.Stepped:Connect(function()
    if C.WaterWalk then updateWaterWalk() end
end)

RunService.Heartbeat:Connect(function()
    if C.AntiStun then clearStun() end
    if C.WaterWalk then updateWaterWalk() end
end)

RunService.RenderStepped:Connect(function()
    if C.Speed then
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = C.SpeedVal end
    end

    if C.Aim then
        if not locked or not validTarget(locked) then
            locked = pickTarget()
        end
        if locked and locked.Character then
            local h = locked.Character:FindFirstChild("Head")
            if h then
                local cam = workspace.CurrentCamera
                local desired = CFrame.new(cam.CFrame.Position, h.Position)
                cam.CFrame = cam.CFrame:Lerp(desired, C.AimSmooth)
            end
        end
    else
        locked = nil
    end

    if C.ESP then
        local myR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if myR then
            for p, d in pairs(espData) do
                local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                if r then
                    if d.dl then
                        d.dl.Text = string.format("%dm", math.floor((r.Position - myR.Position).Magnitude))
                    end
                    if d.lv then
                        local l = getLevel(p)
                        if l then
                            if l >= C.MaxLevel then
                                d.lv.Text = string.format("Nivel %d (MAX)", l)
                                d.lv.TextColor3 = Color3.fromRGB(255, 80, 80)
                            else
                                d.lv.Text = string.format("Nivel %d", l)
                                d.lv.TextColor3 = Color3.fromRGB(255, 220, 80)
                            end
                        else
                            d.lv.Text = "Nivel ?"
                            d.lv.TextColor3 = Color3.fromRGB(160, 160, 160)
                        end
                    end
                end
            end
        end
    end
end)

LP.CharacterAdded:Connect(function()
    task.wait(1)
    refreshHB()
    refreshESP()
end)

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function()
        task.wait(1)
        if C.Hitbox or C.HitboxVis then updateHitboxForPlayer(p) end
        if C.ESP then applyESP(p) end
    end)
end)

print("[diva-hub] Carregado com sucesso!")
