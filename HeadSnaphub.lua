--========================================
-- HEAD SNAP HUB - PRO COMPACT MOBILE UI
-- 260x280px | Translucent Pro Theme
--========================================

local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local RunService       = game:GetService("RunService")
local player           = Players.LocalPlayer
local Camera           = workspace.CurrentCamera

--================ SETTINGS =================
local ESP_ENABLED       = true
local ESP_COLOR         = Color3.fromRGB(0, 255, 140)
local ESP_THICKNESS     = 1.5
local FOV_ENABLED       = true
local FOV_RADIUS        = 300
local FOV_COLOR         = Color3.fromRGB(255, 45, 55)
local WALLCHECK_ENABLED = true
local TEAMCHECK_ENABLED = true
local aimbot            = false
local ESP_Boxes         = {}

--================ THEME =================
local THEME = {
    Bg        = Color3.fromRGB(14, 16, 23),
    Header    = Color3.fromRGB(20, 23, 33),
    Card      = Color3.fromRGB(22, 25, 36),
    CardHover = Color3.fromRGB(30, 34, 48),
    Stroke    = Color3.fromRGB(44, 50, 70),
    Accent    = Color3.fromRGB(0, 160, 255),
    Accent2   = Color3.fromRGB(0, 225, 255),
    TextMain  = Color3.fromRGB(240, 244, 255),
    TextMuted = Color3.fromRGB(142, 150, 175),
    OffSwitch = Color3.fromRGB(52, 57, 78),
    StatusOn  = Color3.fromRGB(16, 235, 165),
    StatusOff = Color3.fromRGB(239, 68, 68),
}

local TWEEN_FAST = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TWEEN_UI   = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

--================ UI ROOT =================
local playerGui = player:WaitForChild("PlayerGui")
local oldGui = playerGui:FindFirstChild("HeadSnapHubGui")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HeadSnapHubGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

--================ FOV GUI =================
local FOVFrame = Instance.new("Frame", ScreenGui)
FOVFrame.Size = UDim2.fromOffset(FOV_RADIUS * 2, FOV_RADIUS * 2)
FOVFrame.BackgroundTransparency = 1
FOVFrame.Visible = FOV_ENABLED
FOVFrame.ZIndex = 1e6
FOVFrame.AnchorPoint = Vector2.new(0.5, 0.5)
FOVFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

local FOVStroke = Instance.new("UIStroke", FOVFrame)
FOVStroke.Color = FOV_COLOR
FOVStroke.Thickness = 2
FOVStroke.Transparency = 0.1
Instance.new("UICorner", FOVFrame).CornerRadius = UDim.new(1, 0)

--================ MAIN UI (260x280) =================
local EXPANDED_SIZE  = UDim2.new(0, 260, 0, 280)
local COLLAPSED_SIZE = UDim2.new(0, 260, 0, 36)

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = EXPANDED_SIZE
MainFrame.Position = UDim2.new(0.5, -130, 0.5, -140)
MainFrame.BackgroundColor3 = THEME.Bg
MainFrame.BackgroundTransparency = 0.22
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.ClipsDescendants = true
MainFrame.Visible = false
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.new(1, 1, 1)
MainStroke.Thickness = 1.8
local StrokeGradient = Instance.new("UIGradient", MainStroke)
StrokeGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   THEME.Accent),
    ColorSequenceKeypoint.new(0.5, THEME.Accent2),
    ColorSequenceKeypoint.new(1,   THEME.Accent),
})
StrokeGradient.Rotation = 45

--================ HEADER (36px) =================
local Header = Instance.new("Frame", MainFrame)
Header.Size = UDim2.new(1, 0, 0, 36)
Header.BackgroundColor3 = THEME.Header
Header.BackgroundTransparency = 0.25
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local HeaderLine = Instance.new("Frame", Header)
HeaderLine.Size = UDim2.new(1, 0, 0, 1)
HeaderLine.Position = UDim2.new(0, 0, 1, -1)
HeaderLine.BackgroundColor3 = THEME.Stroke
HeaderLine.BackgroundTransparency = 0.3
HeaderLine.BorderSizePixel = 0

local StatusDot = Instance.new("Frame", Header)
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, 12, 0.5, -4)
StatusDot.BackgroundColor3 = THEME.StatusOff
StatusDot.BorderSizePixel = 0
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(0, 110, 1, 0)
Title.Position = UDim2.new(0, 26, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "HEAD SNAP"
Title.TextColor3 = THEME.TextMain
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left

local HubBadge = Instance.new("TextLabel", Header)
HubBadge.Size = UDim2.new(0, 36, 0, 16)
HubBadge.Position = UDim2.new(0, 112, 0.5, -8)
HubBadge.BackgroundColor3 = THEME.Accent
HubBadge.BackgroundTransparency = 0.15
HubBadge.BorderSizePixel = 0
HubBadge.Text = "PRO"
HubBadge.TextColor3 = Color3.new(1, 1, 1)
HubBadge.Font = Enum.Font.GothamBold
HubBadge.TextSize = 10
Instance.new("UICorner", HubBadge).CornerRadius = UDim.new(0, 5)

local CollapseBtn = Instance.new("TextButton", Header)
CollapseBtn.Size = UDim2.new(0, 28, 0, 24)
CollapseBtn.Position = UDim2.new(1, -35, 0.5, -12)
CollapseBtn.BackgroundColor3 = THEME.Card
CollapseBtn.BackgroundTransparency = 0.3
CollapseBtn.BorderSizePixel = 0
CollapseBtn.AutoButtonColor = false
CollapseBtn.Text = "−"
CollapseBtn.TextColor3 = THEME.TextMuted
CollapseBtn.Font = Enum.Font.GothamBold
CollapseBtn.TextSize = 16
Instance.new("UICorner", CollapseBtn).CornerRadius = UDim.new(0, 6)

--================ CONTENT =================
local Content = Instance.new("Frame", MainFrame)
Content.Size = UDim2.new(1, 0, 1, -36)
Content.Position = UDim2.new(0, 0, 0, 36)
Content.BackgroundTransparency = 1

-- Helper tạo Toggle Row (34px height)
local function MakeToggle(labelText, y, initialState)
    local btn = Instance.new("TextButton", Content)
    btn.Size = UDim2.new(1, -20, 0, 34)
    btn.Position = UDim2.new(0, 10, 0, y)
    btn.BackgroundColor3 = THEME.Card
    btn.BackgroundTransparency = 0.3
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Text = ""
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

    local stroke = Instance.new("UIStroke", btn)
    stroke.Thickness = 1
    stroke.Color = initialState and THEME.Accent or THEME.Stroke

    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, -64, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = initialState and THEME.TextMain or THEME.TextMuted
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local track = Instance.new("Frame", btn)
    track.Size = UDim2.new(0, 38, 0, 20)
    track.Position = UDim2.new(1, -48, 0.5, -10)
    track.BackgroundColor3 = initialState and THEME.Accent or THEME.OffSwitch
    track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", track)
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = initialState and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function setVisual(isOn)
        TweenService:Create(track, TWEEN_FAST, {
            BackgroundColor3 = isOn and THEME.Accent or THEME.OffSwitch
        }):Play()
        TweenService:Create(knob, TWEEN_FAST, {
            Position = isOn and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        }):Play()
        TweenService:Create(stroke, TWEEN_FAST, {
            Color = isOn and THEME.Accent or THEME.Stroke
        }):Play()
        lbl.TextColor3 = isOn and THEME.TextMain or THEME.TextMuted
    end

    return btn, setVisual
end

-- Rows: y = 8, 46, 84, 122 (FOV +/-), 160, 198
local AimBtn, SetAimVisual        = MakeToggle("AIMBOT", 8, aimbot)
local EspBtn, SetEspVisual        = MakeToggle("ESP BOX", 46, ESP_ENABLED)
local FovBtn, SetFovVisual        = MakeToggle("FOV CIRCLE", 84, FOV_ENABLED)
local WallCheckBtn, SetWallVisual = MakeToggle("WALL CHECK", 160, WALLCHECK_ENABLED)
local TeamCheckBtn, SetTeamVisual = MakeToggle("TEAM CHECK", 198, TEAMCHECK_ENABLED)

--================ FOV ROW (Minus | Label | Plus) =================
local FovRow = Instance.new("Frame", Content)
FovRow.Size = UDim2.new(1, -20, 0, 34)
FovRow.Position = UDim2.new(0, 10, 0, 122)
FovRow.BackgroundColor3 = THEME.Card
FovRow.BackgroundTransparency = 0.3
FovRow.BorderSizePixel = 0
Instance.new("UICorner", FovRow).CornerRadius = UDim.new(0, 9)

local FovRowStroke = Instance.new("UIStroke", FovRow)
FovRowStroke.Thickness = 1
FovRowStroke.Color = THEME.Stroke

local function makeStepBtn(text, pos)
    local b = Instance.new("TextButton", FovRow)
    b.Size = UDim2.new(0, 34, 0, 26)
    b.Position = pos
    b.BackgroundColor3 = THEME.Header
    b.BackgroundTransparency = 0.25
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Text = text
    b.TextColor3 = THEME.TextMain
    b.Font = Enum.Font.GothamBold
    b.TextSize = 16
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

    b.MouseEnter:Connect(function()
        TweenService:Create(b, TWEEN_FAST, { BackgroundColor3 = THEME.CardHover }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TWEEN_FAST, { BackgroundColor3 = THEME.Header }):Play()
    end)
    return b
end

local FovMinus = makeStepBtn("−", UDim2.new(0, 4, 0.5, -13))
local FovPlus  = makeStepBtn("+", UDim2.new(1, -38, 0.5, -13))

local FOVValueLabel = Instance.new("TextLabel", FovRow)
FOVValueLabel.Size = UDim2.new(1, -84, 1, 0)
FOVValueLabel.Position = UDim2.new(0, 42, 0, 0)
FOVValueLabel.BackgroundTransparency = 1
FOVValueLabel.Text = "FOV RADIUS : " .. FOV_RADIUS
FOVValueLabel.TextColor3 = THEME.Accent2
FOVValueLabel.Font = Enum.Font.GothamBold
FOVValueLabel.TextSize = 12

--================ BUTTON EVENTS =================
local function UpdateStatusDot()
    TweenService:Create(StatusDot, TWEEN_FAST, {
        BackgroundColor3 = aimbot and THEME.StatusOn or THEME.StatusOff
    }):Play()
end

FovBtn.MouseButton1Click:Connect(function()
    FOV_ENABLED = not FOV_ENABLED
    SetFovVisual(FOV_ENABLED)
    FOVFrame.Visible = FOV_ENABLED
end)

WallCheckBtn.MouseButton1Click:Connect(function()
    WALLCHECK_ENABLED = not WALLCHECK_ENABLED
    SetWallVisual(WALLCHECK_ENABLED)
end)

--================ FOV +/- =================
local FOV_MIN, FOV_MAX, FOV_STEP = 50, 600, 25

FovPlus.MouseButton1Click:Connect(function()
    FOV_RADIUS = math.clamp(FOV_RADIUS + FOV_STEP, FOV_MIN, FOV_MAX)
    FOVValueLabel.Text = "FOV RADIUS : " .. FOV_RADIUS
    FOVFrame.Size = UDim2.fromOffset(FOV_RADIUS * 2, FOV_RADIUS * 2)
end)

FovMinus.MouseButton1Click:Connect(function()
    FOV_RADIUS = math.clamp(FOV_RADIUS - FOV_STEP, FOV_MIN, FOV_MAX)
    FOVValueLabel.Text = "FOV RADIUS : " .. FOV_RADIUS
    FOVFrame.Size = UDim2.fromOffset(FOV_RADIUS * 2, FOV_RADIUS * 2)
end)

--================ DRAG =================
local dragging, dragInput, dragStart, startPos = false, nil, nil, nil

local function updateDrag(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(
        startPos.X.Scale, startPos.X.Offset + delta.X,
        startPos.Y.Scale, startPos.Y.Offset + delta.Y
    )
end

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        if input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end
end)

Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updateDrag(input)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input == dragInput then
        dragging = false
    end
end)

--================ COLLAPSE (280px) =================
local collapsed = false
CollapseBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    Content.Visible = not collapsed
    HeaderLine.Visible = not collapsed
    CollapseBtn.Text = collapsed and "+" or "−"
    TweenService:Create(MainFrame, TWEEN_UI, {
        Size = collapsed and COLLAPSED_SIZE or EXPANDED_SIZE
    }):Play()
end)

--================ TEAM CHECK =================
local function IsSameTeam(plr)
    if not TEAMCHECK_ENABLED then return false end
    local myTeam, theirTeam = player.Team, plr.Team
    return myTeam and theirTeam and myTeam == theirTeam
end

TeamCheckBtn.MouseButton1Click:Connect(function()
    TEAMCHECK_ENABLED = not TEAMCHECK_ENABLED
    SetTeamVisual(TEAMCHECK_ENABLED)
end)

--================ AIMBOT =================
local function GetClosestTarget()
    local closest, shortest = nil, FOV_RADIUS
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and not IsSameTeam(plr) and plr.Character then
            local hum  = plr.Character:FindFirstChild("Humanoid")
            local head = plr.Character:FindFirstChild("Head")
            if hum and hum.Health > 0 and head then
                local pos, onscreen = Camera:WorldToViewportPoint(head.Position)
                if onscreen then
                    local dist = (Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                        - Vector2.new(pos.X, pos.Y)).Magnitude
                    if FOV_ENABLED and dist <= FOV_RADIUS and dist < shortest then
                        local canAim = true
                        if WALLCHECK_ENABLED then
                            local origin = Camera.CFrame.Position
                            local direction = (head.Position - origin).Unit * (head.Position - origin).Magnitude
                            local params = RaycastParams.new()
                            params.FilterDescendantsInstances = { player.Character, Camera }
                            params.FilterType = Enum.RaycastFilterType.Blacklist
                            local result = workspace:Raycast(origin, direction, params)
                            if result and not result.Instance:IsDescendantOf(head.Parent) then
                                canAim = false
                            end
                        end
                        if canAim then shortest, closest = dist, head end
                    end
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if aimbot and FOV_ENABLED then
        local t = GetClosestTarget()
        if t then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, t.Position)
        end
    end
end)

AimBtn.MouseButton1Click:Connect(function()
    aimbot = not aimbot
    SetAimVisual(aimbot)
    UpdateStatusDot()
end)

--================ ESP =================
local function CreateESP_Player(plr)
    if plr == player then return end
    local char = plr.Character
    local retry = 0
    while not char and retry < 10 do task.wait(0.2); char = plr.Character; retry += 1 end
    if not char then return end

    local hrp = char:FindFirstChild("HumanoidRootPart")
    retry = 0
    while not hrp and retry < 10 do task.wait(0.2); hrp = char:FindFirstChild("HumanoidRootPart"); retry += 1 end
    if not hrp then return end

    local hum = char:FindFirstChild("Humanoid")
    if not hum then return end

    local boxWidth  = hrp.Size.X + 2
    local boxHeight = hrp.Size.Y * 2.5

    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "ESP_" .. plr.Name
    Billboard.AlwaysOnTop = true
    Billboard.LightInfluence = 0
    Billboard.Size = UDim2.fromScale(boxWidth, boxHeight)
    Billboard.StudsOffset = Vector3.new(0, hrp.Size.Y * 0.5, 0)
    Billboard.Adornee = hrp
    Billboard.Enabled = hum.Health > 0

    local Box = Instance.new("Frame", Billboard)
    Box.Name = "Box"
    Box.BackgroundColor3 = ESP_COLOR
    Box.BackgroundTransparency = 1
    Box.BorderSizePixel = 0
    Box.Size = UDim2.new(1, 0, 1, 0)

    local Stroke = Instance.new("UIStroke", Box)
    Stroke.Color = ESP_COLOR
    Stroke.Thickness = ESP_THICKNESS
    Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 4)

    plr.CharacterAdded:Connect(function(newChar)
        task.wait(0.5)
        local newHrp = newChar:FindFirstChild("HumanoidRootPart")
        if newHrp then Billboard.Adornee = newHrp end
    end)

    ESP_Boxes[plr] = Billboard
    Billboard.Parent = game:GetService("CoreGui")
end

local function RemoveESP_Player(plr)
    if ESP_Boxes[plr] then ESP_Boxes[plr]:Destroy(); ESP_Boxes[plr] = nil end
end

for _, plr in ipairs(Players:GetPlayers()) do task.spawn(CreateESP_Player, plr) end
Players.PlayerAdded:Connect(function(plr) task.spawn(CreateESP_Player, plr) end)
Players.PlayerRemoving:Connect(RemoveESP_Player)

RunService.RenderStepped:Connect(function()
    for plr, billboard in pairs(ESP_Boxes) do
        if billboard and billboard.Parent then
            local box = billboard:FindFirstChild("Box")
            local stroke = box and box:FindFirstChildOfClass("UIStroke")
            if not ESP_ENABLED then
                if stroke then stroke.Transparency = 1 end
                billboard.Enabled = false
            else
                local hum = plr.Character and plr.Character:FindFirstChild("Humanoid")
                if hum and hum.Health > 0 then
                    if stroke then stroke.Transparency = 0; stroke.Color = ESP_COLOR end
                    billboard.Enabled = true
                else
                    billboard.Enabled = false
                end
            end
        end
    end
end)

EspBtn.MouseButton1Click:Connect(function()
    ESP_ENABLED = not ESP_ENABLED
    SetEspVisual(ESP_ENABLED)
    for _, billboard in pairs(ESP_Boxes) do
        if billboard then
            local box = billboard:FindFirstChild("Box")
            local stroke = box and box:FindFirstChildOfClass("UIStroke")
            if stroke then stroke.Transparency = ESP_ENABLED and 0 or 1 end
        end
    end
end)

--================ LOADING =================
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "HeadSnapLoading"
LoadingGui.ResetOnSpawn = false
LoadingGui.IgnoreGuiInset = true
LoadingGui.Parent = playerGui

local LoadingFrame = Instance.new("Frame", LoadingGui)
LoadingFrame.Size = UDim2.new(0, 280, 0, 160)
LoadingFrame.Position = UDim2.new(0.5, -140, 0.5, -80)
LoadingFrame.BackgroundColor3 = THEME.Bg
LoadingFrame.BackgroundTransparency = 0.2
LoadingFrame.BorderSizePixel = 0
Instance.new("UICorner", LoadingFrame).CornerRadius = UDim.new(0, 14)

local LoadingStroke = Instance.new("UIStroke", LoadingFrame)
LoadingStroke.Color = Color3.new(1, 1, 1)
LoadingStroke.Thickness = 1.8
local LoadGrad = Instance.new("UIGradient", LoadingStroke)
LoadGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, THEME.Accent),
    ColorSequenceKeypoint.new(1, THEME.Accent2),
})

local LoadingTitle = Instance.new("TextLabel", LoadingFrame)
LoadingTitle.Size = UDim2.new(1, 0, 0, 30)
LoadingTitle.Position = UDim2.new(0, 0, 0, 16)
LoadingTitle.BackgroundTransparency = 1
LoadingTitle.Text = "HEAD SNAP HUB"
LoadingTitle.TextColor3 = THEME.TextMain
LoadingTitle.Font = Enum.Font.GothamBlack
LoadingTitle.TextSize = 18

local LoadingText = Instance.new("TextLabel", LoadingFrame)
LoadingText.Size = UDim2.new(1, 0, 0, 20)
LoadingText.Position = UDim2.new(0, 0, 0, 48)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "Initializing..."
LoadingText.TextColor3 = THEME.Accent2
LoadingText.Font = Enum.Font.GothamBold
LoadingText.TextSize = 12

local ProgressBarBg = Instance.new("Frame", LoadingFrame)
ProgressBarBg.Size = UDim2.new(0.82, 0, 0, 8)
ProgressBarBg.Position = UDim2.new(0.09, 0, 0, 82)
ProgressBarBg.BackgroundColor3 = THEME.Card
ProgressBarBg.BackgroundTransparency = 0.25
ProgressBarBg.BorderSizePixel = 0
Instance.new("UICorner", ProgressBarBg).CornerRadius = UDim.new(1, 0)

local ProgressBarFill = Instance.new("Frame", ProgressBarBg)
ProgressBarFill.Size = UDim2.new(0, 0, 1, 0)
ProgressBarFill.BackgroundColor3 = Color3.new(1, 1, 1)
ProgressBarFill.BorderSizePixel = 0
Instance.new("UICorner", ProgressBarFill).CornerRadius = UDim.new(1, 0)

local BarGrad = Instance.new("UIGradient", ProgressBarFill)
BarGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, THEME.Accent),
    ColorSequenceKeypoint.new(1, THEME.Accent2),
})

local PercentText = Instance.new("TextLabel", LoadingFrame)
PercentText.Size = UDim2.new(1, 0, 0, 18)
PercentText.Position = UDim2.new(0, 0, 0, 96)
PercentText.BackgroundTransparency = 1
PercentText.Text = "0%"
PercentText.TextColor3 = THEME.TextMain
PercentText.Font = Enum.Font.GothamBold
PercentText.TextSize = 12

local ThankYouText = Instance.new("TextLabel", LoadingFrame)
ThankYouText.Size = UDim2.new(1, 0, 0, 18)
ThankYouText.Position = UDim2.new(0, 0, 0, 126)
ThankYouText.BackgroundTransparency = 1
ThankYouText.Text = "Thank you for using Head Snap Hub"
ThankYouText.TextColor3 = THEME.TextMuted
ThankYouText.Font = Enum.Font.Gotham
ThankYouText.TextSize = 11

task.spawn(function()
    local n = 0
    while LoadingGui and LoadingGui.Parent do
        n = (n % 3) + 1
        LoadingText.Text = "Initializing" .. string.rep(".", n)
        task.wait(0.35)
    end
end)

task.spawn(function()
    local randomTime = math.random(6, 16) / 2
    local steps = 30
    local waitTime = randomTime / steps
    for i = 0, steps do
        local p = i / steps
        TweenService:Create(ProgressBarFill, TweenInfo.new(waitTime, Enum.EasingStyle.Linear), {
            Size = UDim2.new(p, 0, 1, 0)
        }):Play()
        PercentText.Text = string.format("%.0f%%", p * 100)
        task.wait(waitTime)
    end

    LoadingText.Text = "Ready!"
    PercentText.Text = "100%"
    task.wait(0.25)

    local fadeInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(LoadingFrame, fadeInfo, { BackgroundTransparency = 1 }):Play()
    TweenService:Create(LoadingStroke, fadeInfo, { Transparency = 1 }):Play()
    TweenService:Create(ProgressBarBg, fadeInfo, { BackgroundTransparency = 1 }):Play()
    TweenService:Create(ProgressBarFill, fadeInfo, { BackgroundTransparency = 1 }):Play()
    for _, lbl in ipairs({ LoadingTitle, LoadingText, PercentText, ThankYouText }) do
        TweenService:Create(lbl, fadeInfo, { TextTransparency = 1 }):Play()
    end

    task.wait(0.3)
    LoadingGui:Destroy()
    MainFrame.Visible = true
end)
