--=========================================================
--  PART 4A: CHEATS BASE
--=========================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer

local cheat = {
    speed = false, speedVal = 60,
    jump = false, jumpVal = 100,
    fly = false, flySpeed = 50,
    noclip = false,
    fullbright = false,
}

-- Speed / Jump / FullBright
task.spawn(function()
    while task.wait(0.1) do
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            if cheat.speed then hum.WalkSpeed = cheat.speedVal
            elseif hum.WalkSpeed ~= 16 then hum.WalkSpeed = 16 end
            if cheat.jump then hum.JumpPower = cheat.jumpVal
            elseif hum.JumpPower ~= 50 then hum.JumpPower = 50 end
        end
        if cheat.fullbright then
            Lighting.Brightness = 2; Lighting.ClockTime = 12; Lighting.FogEnd = 100000
        end
    end
end)

-- Fly
local bv, bg = nil, nil
RunService.Heartbeat:Connect(function()
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if cheat.fly then
        if not bv or not bv.Parent then
            bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bv.Velocity = Vector3.zero
            bv.Parent = hrp
        end
        bg = bg or Instance.new("BodyGyro")
        bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        bg.CFrame = workspace.CurrentCamera.CFrame
        bg.Parent = hrp
        local cam = workspace.CurrentCamera
        local move = Vector3.zero
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            local m = hum.MoveDirection
            if m.Magnitude > 0 then
                move = (cam.CFrame.LookVector * m.Z + cam.CFrame.RightVector * m.X) * cheat.flySpeed
            end
            if hum.Jump then move = move + Vector3.new(0, cheat.flySpeed, 0) end
        end
        bv.Velocity = move
    else
        if bv then bv:Destroy(); bv = nil end
        if bg then bg:Destroy(); bg = nil end
    end
end)

-- Noclip
RunService.Stepped:Connect(function()
    if not cheat.noclip then return end
    local char = LP.Character
    if not char then return end
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
    end
end)

-- GUI
local Gui = LP:WaitForChild("PlayerGui"):FindFirstChild("DeltaVisualsUI")
if not Gui then
    Gui = Instance.new("ScreenGui", LP:WaitForChild("PlayerGui"))
end

local CFrameUi = Instance.new("Frame", Gui)
CFrameUi.Size = UDim2.new(0, 220, 0, 260)
CFrameUi.Position = UDim2.new(0, 16, 0, 60)
CFrameUi.BackgroundColor3 = Color3.fromRGB(16, 14, 28)
CFrameUi.BackgroundTransparency = 0.15
CFrameUi.Active = true
CFrameUi.Draggable = true
Instance.new("UICorner", CFrameUi).CornerRadius = UDim.new(0, 12)
local CS = Instance.new("UIStroke", CFrameUi)
CS.Color = Color3.fromRGB(255, 50, 150); CS.Thickness = 2

local CT = Instance.new("TextLabel", CFrameUi)
CT.Size = UDim2.new(1, 0, 0, 32); CT.BackgroundTransparency = 1
CT.Text = "CHEATS"; CT.TextColor3 = Color3.fromRGB(255, 50, 150)
CT.Font = Enum.Font.GothamBold; CT.TextSize = 16

local function makeCheatToggle(text, y, key)
    local b = Instance.new("TextButton", CFrameUi)
    b.Size = UDim2.new(1, -16, 0, 32); b.Position = UDim2.new(0, 8, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(30, 25, 50)
    b.TextColor3 = Color3.fromRGB(220, 220, 240)
    b.Font = Enum.Font.Gotham; b.TextSize = 13
    b.Text = text .. ": OFF"
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(function()
        cheat[key] = not cheat[key]
        b.Text = text .. ": " .. (cheat[key] and "ON" or "OFF")
        b.BackgroundColor3 = cheat[key] and Color3.fromRGB(0, 120, 100) or Color3.fromRGB(30, 25, 50)
    end)
end

makeCheatToggle("Speed", 36, "speed")
makeCheatToggle("Jump", 72, "jump")
makeCheatToggle("Fly", 108, "fly")
makeCheatToggle("Noclip", 144, "noclip")
makeCheatToggle("FullBright", 180, "fullbright")--=========================================================
--  PART 5B: AIRSTUCK
--=========================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

local airStuck = false

RunService.Heartbeat:Connect(function()
    if not airStuck then return end
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Velocity = Vector3.zero
        hrp.RotVelocity = Vector3.zero
        hrp.CFrame = CFrame.new(hrp.Position)
    end
end)

local Gui = LP:WaitForChild("PlayerGui"):FindFirstChild("DeltaVisualsUI")
if not Gui then
    Gui = Instance.new("ScreenGui", LP:WaitForChild("PlayerGui"))
end

local AFrame = Instance.new("Frame", Gui)
AFrame.Size = UDim2.new(0, 220, 0, 80)
AFrame.Position = UDim2.new(0, 16, 0, 330)
AFrame.BackgroundColor3 = Color3.fromRGB(16, 14, 28)
AFrame.BackgroundTransparency = 0.15
AFrame.Active = true
AFrame.Draggable = true
Instance.new("UICorner", AFrame).CornerRadius = UDim.new(0, 12)
local AS = Instance.new("UIStroke", AFrame)
AS.Color = Color3.fromRGB(0, 255, 204); AS.Thickness = 2

local AT = Instance.new("TextLabel", AFrame)
AT.Size = UDim2.new(1, 0, 0, 28); AT.BackgroundTransparency = 1
AT.Text = "AIRSTUCK"; AT.TextColor3 = Color3.fromRGB(0, 255, 204)
AT.Font = Enum.Font.GothamBold; AT.TextSize = 14

local b = Instance.new("TextButton", AFrame)
b.Size = UDim2.new(1, -16, 0, 32); b.Position = UDim2.new(0, 8, 0, 36)
b.BackgroundColor3 = Color3.fromRGB(30, 25, 50)
b.TextColor3 = Color3.fromRGB(220, 220, 240)
b.Font = Enum.Font.Gotham; b.TextSize = 13
b.Text = "AirStuck: OFF"
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
b.MouseButton1Click:Connect(function()
    airStuck = not airStuck
    b.Text = "AirStuck: " .. (airStuck and "ON" or "OFF")
    b.BackgroundColor3 = airStuck and Color3.fromRGB(0, 120, 100) or Color3.fromRGB(30, 25, 50)
end)--=========================================================
--  PART 5C: AIMBOT
--=========================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local LP = Players.LocalPlayer

local aimCfg = {
    aimbot = false,
    fov = 120,
    smooth = 0.25,
    targetPart = "Head",
    autoAttack = true,
    teamCheck = false,
}

local function getTarget()
    local char = LP.Character
    if not char then return nil end

    local camPos = Camera.CFrame.Position
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local best, bestDist = nil, math.huge

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LP or not plr.Character then continue end
        if aimCfg.teamCheck and plr.Team == LP.Team then continue end
        local target = plr.Character:FindFirstChild(aimCfg.targetPart)
        if not target then continue end

        local screenPos, onScreen = Camera:WorldToViewportPoint(target.Position)
        if not onScreen then continue end

        local dist = (target.Position - camPos).Magnitude
        local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude

        if screenDist <= aimCfg.fov and dist < bestDist then
            best = target
            bestDist = dist
        end
    end
    return best
end

RunService.RenderStepped:Connect(function(dt)
    if not aimCfg.aimbot then return end
    local target = getTarget()
    if not target then return end

    local camPos = Camera.CFrame.Position
    local dir = (target.Position - camPos).Unit
    local aimCFrame = CFrame.new(camPos, camPos + dir)
    Camera.CFrame = Camera.CFrame:Lerp(aimCFrame, math.clamp(aimCfg.smooth, 0.05, 1))

    if aimCfg.autoAttack then
        local char = LP.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
    end
end)

-- GUI
local Gui = LP:WaitForChild("PlayerGui"):FindFirstChild("DeltaVisualsUI")
if not Gui then
    Gui = Instance.new("ScreenGui", LP:WaitForChild("PlayerGui"))
end

local AFrame = Instance.new("Frame", Gui)
AFrame.Size = UDim2.new(0, 220, 0, 220)
AFrame.Position = UDim2.new(0, 16, 0, 420)
AFrame.BackgroundColor3 = Color3.fromRGB(16, 14, 28)
AFrame.BackgroundTransparency = 0.15
AFrame.Active = true
AFrame.Draggable = true
Instance.new("UICorner", AFrame).CornerRadius = UDim.new(0, 12)
local AS = Instance.new("UIStroke", AFrame)
AS.Color = Color3.fromRGB(255, 50, 150); AS.Thickness = 2

local AT = Instance.new("TextLabel", AFrame)
AT.Size = UDim2.new(1, 0, 0, 28); AT.BackgroundTransparency = 1
AT.Text = "AIMBOT"; AT.TextColor3 = Color3.fromRGB(255, 50, 150)
AT.Font = Enum.Font.GothamBold; AT.TextSize = 14

local function makeAimToggle(text, y, key)
    local b = Instance.new("TextButton", AFrame)
    b.Size = UDim2.new(1, -16, 0, 30); b.Position = UDim2.new(0, 8, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(30, 25, 50)
    b.TextColor3 = Color3.fromRGB(220, 220, 240)
    b.Font = Enum.Font.Gotham; b.TextSize = 12
    b.Text = text .. ": OFF"
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(function()
        aimCfg[key] = not aimCfg[key]
        b.Text = text .. ": " .. (aimCfg[key] and "ON" or "OFF")
        b.BackgroundColor3 = aimCfg[key] and Color3.fromRGB(0, 120, 100) or Color3.fromRGB(30, 25, 50)
    end)
end

makeAimToggle("Aimbot", 32, "aimbot")
makeAimToggle("Auto Attack", 66, "autoAttack")
makeAimToggle("Team Check", 100, "teamCheck")

local fovLabel = Instance.new("TextLabel", AFrame)
fovLabel.Size = UDim2.new(1, -16, 0, 18); fovLabel.Position = UDim2.new(0, 8, 0, 138)
fovLabel.BackgroundTransparency = 1; fovLabel.Text = "FOV: " .. aimCfg.fov
fovLabel.TextColor3 = Color3.fromRGB(180, 180, 220); fovLabel.Font = Enum.Font.Gotham; fovLabel.TextSize = 11

local fovBtn = Instance.new("TextButton", AFrame)
fovBtn.Size = UDim2.new(1, -16, 0, 26); fovBtn.Position = UDim2.new(0, 8, 0, 160)
fovBtn.BackgroundColor3 = Color3.fromRGB(40, 35, 60)
fovBtn.TextColor3 = Color3.fromRGB(220, 220, 240)
fovBtn.Font = Enum.Font.Gotham; fovBtn.TextSize = 11
fovBtn.Text = "FOV +20"
Instance.new("UICorner", fovBtn).CornerRadius = UDim.new(0, 8)
fovBtn.MouseButton1Click:Connect(function()
    aimCfg.fov = aimCfg.fov + 20
    if aimCfg.fov > 300 then aimCfg.fov = 60 end
    fovLabel.Text = "FOV: " .. aimCfg.fov
end)

local smoothBtn = Instance.new("TextButton", AFrame)
smoothBtn.Size = UDim2.new(1, -16, 0, 26); smoothBtn.Position = UDim2.new(0, 8, 0, 190)
smoothBtn.BackgroundColor3 = Color3.fromRGB(40, 35, 60)
smoothBtn.TextColor3 = Color3.fromRGB(220, 220, 240)
smoothBtn.Font = Enum.Font.Gotham; smoothBtn.TextSize = 11
smoothBtn.Text = "Плавность: 0.25"
Instance.new("UICorner", smoothBtn).CornerRadius = UDim.new(0, 8)
local smoothLevels = {0.1, 0.25, 0.5, 0.75}
local smoothIdx = 2
smoothBtn.MouseButton1Click:Connect(function()
    smoothIdx = (smoothIdx % #smoothLevels) + 1
    aimCfg.smooth = smoothLevels[smoothIdx]
    smoothBtn.Text = "Плавность: " .. aimCfg.smooth
end)
