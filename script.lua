-- DUEL KING ⚔️ v3.9 - POTATO + INFINITE JUMP + ORBIT CABEZA + ANTI-RAGDOLL + AUTO-CLICKER
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local CONFIG = {
    SpeedValue           = 60,
    MinSpeed             = 1,
    MaxSpeed             = 500,
    SpeedStep            = 1,
    MaxTargetDist        = 200,
    OrbitRadius          = 1.2,
    OrbitHeight          = 2,
    OrbitSpeed           = 18,
    ClickBurst           = 3,
    EquipDelay           = 0.05,
    DuelSearchDelay      = 1.0,
    IgnoreFriends        = false,
    WeaponKeywords       = {"bat","bate","sword","espada","knife","cuchillo","stick","palo"},
    AntiRagdollEnabled   = true,
    AntiRagdollLoopDelay = 0.05,
    AutoClickerEnabled   = true,
    AutoClickerDelay     = 0.1,
    AutoClickerBurst     = 1,
    AutoClickerX         = nil,
    AutoClickerY         = nil,
    PotatoHide3DGui      = true,
    PotatoClearSky       = true,
    PotatoFlatLighting   = true,
    PotatoMuteSounds     = false,
    PotatoHideCoreGui    = false,
}

local oldGui = playerGui:FindFirstChild("ProyectDuelGui")
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ProyectDuelGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 550, 0, 380)
mainFrame.Position = UDim2.new(0.5, -275, 0.5, -190)
mainFrame.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
mainFrame.BorderSizePixel = 3
mainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 120)
topBar.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
topBar.BorderSizePixel = 2
topBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
topBar.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.5, 0, 0, 45)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "DUEL KING ⚔️"
title.TextColor3 = Color3.fromRGB(0, 0, 0)
title.Font = Enum.Font.Legacy
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topBar

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 160, 0, 30)
toggleBtn.Position = UDim2.new(1, -170, 0, 7.5)
toggleBtn.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
toggleBtn.BorderSizePixel = 2
toggleBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
toggleBtn.Text = "ENABLE AUTO-DUEL"
toggleBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
toggleBtn.Font = Enum.Font.Legacy
toggleBtn.TextSize = 14
toggleBtn.Parent = topBar

local fpsBtn = Instance.new("TextButton")
fpsBtn.Size = UDim2.new(0, 160, 0, 30)
fpsBtn.Position = UDim2.new(1, -170, 0, 42.5)
fpsBtn.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
fpsBtn.BorderSizePixel = 2
fpsBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
fpsBtn.Text = "FPS BOOST: OFF"
fpsBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
fpsBtn.Font = Enum.Font.Legacy
fpsBtn.TextSize = 14
fpsBtn.Parent = topBar

local realFpsLabel = Instance.new("TextLabel")
realFpsLabel.Size = UDim2.new(0, 160, 0, 30)
realFpsLabel.Position = UDim2.new(1, -170, 0, 77.5)
realFpsLabel.BackgroundTransparency = 1
realFpsLabel.Text = "FPS: 60"
realFpsLabel.TextColor3 = Color3.fromRGB(0, 100, 0)
realFpsLabel.Font = Enum.Font.Legacy
realFpsLabel.TextSize = 16
realFpsLabel.TextXAlignment = Enum.TextXAlignment.Center
realFpsLabel.Parent = topBar

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -30, 0, 30)
statusLabel.Position = UDim2.new(0, 15, 0, 135)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Status: OFF"
statusLabel.TextColor3 = Color3.fromRGB(150, 0, 0)
statusLabel.Font = Enum.Font.Legacy
statusLabel.TextSize = 18
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = mainFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0, 100, 0, 30)
speedLabel.Position = UDim2.new(0, 15, 0, 165)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed: " .. CONFIG.SpeedValue
speedLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
speedLabel.Font = Enum.Font.Legacy
speedLabel.TextSize = 16
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = mainFrame

local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.new(0, 40, 0, 30)
minusBtn.Position = UDim2.new(0, 120, 0, 165)
minusBtn.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
minusBtn.BorderSizePixel = 2
minusBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
minusBtn.Text = "-"
minusBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
minusBtn.Font = Enum.Font.Legacy
minusBtn.TextSize = 20
minusBtn.Parent = mainFrame

local plusBtn = Instance.new("TextButton")
plusBtn.Size = UDim2.new(0, 40, 0, 30)
plusBtn.Position = UDim2.new(0, 165, 0, 165)
plusBtn.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
plusBtn.BorderSizePixel = 2
plusBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
plusBtn.Text = "+"
plusBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
plusBtn.Font = Enum.Font.Legacy
plusBtn.TextSize = 20
plusBtn.Parent = mainFrame

local infJumpBtn = Instance.new("TextButton")
infJumpBtn.Size = UDim2.new(0, 160, 0, 30)
infJumpBtn.Position = UDim2.new(0, 15, 0, 200)
infJumpBtn.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
infJumpBtn.BorderSizePixel = 2
infJumpBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
infJumpBtn.Text = "INFINITE JUMP: OFF"
infJumpBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
infJumpBtn.Font = Enum.Font.Legacy
infJumpBtn.TextSize = 14
infJumpBtn.Parent = mainFrame

local frames, timeElapsed = 0, 0
RunService.RenderStepped:Connect(function(dt)
    frames += 1
    timeElapsed += dt
    if timeElapsed >= 1 then
        local fps = math.floor(frames / timeElapsed)
        realFpsLabel.Text = "FPS: " .. fps
        if fps >= 50 then
            realFpsLabel.TextColor3 = Color3.fromRGB(0, 100, 0)
        elseif fps >= 30 then
            realFpsLabel.TextColor3 = Color3.fromRGB(120, 100, 0)
        else
            realFpsLabel.TextColor3 = Color3.fromRGB(180, 0, 0)
        end
        frames, timeElapsed = 0, 0
    end
end)

local fpsEnabled = false
local savedState = {}
local savedKeys = {}

local function saveAndSet(obj, prop, value)
    savedKeys[obj] = savedKeys[obj] or {}
    if savedKeys[obj][prop] then
        pcall(function() obj[prop] = value end)
        return
    end
    local ok, old = pcall(function() return obj[prop] end)
    if ok then
        savedKeys[obj][prop] = true
        table.insert(savedState, {obj = obj, prop = prop, old = old})
        pcall(function() obj[prop] = value end)
    end
end

local function restoreAll()
    for i = #savedState, 1, -1 do
        local s = savedState[i]
        pcall(function() s.obj[s.prop] = s.old end)
    end
    savedState = {}
    savedKeys = {}
end

local function potatoObject(v)
    if v:IsA("PostEffect") then
        saveAndSet(v, "Enabled", false)
    elseif v:IsA("Clouds") then
        saveAndSet(v, "Cover", 0)
        saveAndSet(v, "Density", 0)
    elseif v:IsA("Atmosphere") then
        saveAndSet(v, "Density", 0)
        saveAndSet(v, "Offset", 0)
        saveAndSet(v, "Glare", 0)
        saveAndSet(v, "Haze", 0)
    elseif v:IsA("Sky") then
        saveAndSet(v, "StarCount", 0)
        saveAndSet(v, "CelestialBodiesShown", false)
        saveAndSet(v, "SunAngularSize", 0)
        saveAndSet(v, "MoonAngularSize", 0)
        if CONFIG.PotatoClearSky then
            saveAndSet(v, "SkyboxBk", "")
            saveAndSet(v, "SkyboxDn", "")
            saveAndSet(v, "SkyboxFt", "")
            saveAndSet(v, "SkyboxLf", "")
            saveAndSet(v, "SkyboxRt", "")
            saveAndSet(v, "SkyboxUp", "")
        end
    elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam")
        or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")
        or v:IsA("Highlight") then
        saveAndSet(v, "Enabled", false)
    elseif v:IsA("PointLight") or v:IsA("SpotLight") or v:IsA("SurfaceLight") then
        saveAndSet(v, "Enabled", false)
    elseif v:IsA("Decal") or v:IsA("Texture") then
        saveAndSet(v, "Transparency", 1)
    elseif CONFIG.PotatoHide3DGui and (v:IsA("BillboardGui") or v:IsA("SurfaceGui")) then
        saveAndSet(v, "Enabled", false)
    elseif v:IsA("SurfaceAppearance") then
        saveAndSet(v, "Color", Color3.new(1, 1, 1))
        saveAndSet(v, "ColorMap", "")
        saveAndSet(v, "NormalMap", "")
        saveAndSet(v, "MetalnessMap", "")
        saveAndSet(v, "RoughnessMap", "")
    elseif v:IsA("MeshPart") then
        saveAndSet(v, "TextureID", "")
        saveAndSet(v, "Material", Enum.Material.SmoothPlastic)
        saveAndSet(v, "Reflectance", 0)
        saveAndSet(v, "CastShadow", false)
    elseif CONFIG.PotatoMuteSounds and v:IsA("Sound") then
        saveAndSet(v, "Volume", 0)
    elseif v:IsA("BasePart") then
        saveAndSet(v, "CastShadow", false)
        saveAndSet(v, "Material", Enum.Material.SmoothPlastic)
        saveAndSet(v, "Reflectance", 0)
    end
end

local originalQuality = nil
pcall(function()
    originalQuality = settings().Rendering.QualityLevel
end)

local function applyPotatoMode()
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    end)

    saveAndSet(Lighting, "GlobalShadows", false)
    saveAndSet(Lighting, "FogEnd", 100000)
    saveAndSet(Lighting, "EnvironmentDiffuseScale", 0)
    saveAndSet(Lighting, "EnvironmentSpecularScale", 0)
    saveAndSet(Lighting, "ShadowSoftness", 0)
    saveAndSet(Lighting, "Brightness", 2)
    saveAndSet(Lighting, "Ambient", Color3.fromRGB(255, 255, 255))
    saveAndSet(Lighting, "OutdoorAmbient", Color3.fromRGB(255, 255, 255))
    saveAndSet(Lighting, "ExposureCompensation", 0)
    if CONFIG.PotatoFlatLighting then
        saveAndSet(Lighting, "ClockTime", 14)
        saveAndSet(Lighting, "GeographicLatitude", 0)
    end

    pcall(function()
        saveAndSet(workspace.Terrain, "WaterWaveSize", 0)
        saveAndSet(workspace.Terrain, "WaterWaveSpeed", 0)
        saveAndSet(workspace.Terrain, "WaterReflectance", 0)
        saveAndSet(workspace.Terrain, "WaterTransparency", 1)
    end)

    for _, v in pairs(Lighting:GetDescendants()) do
        potatoObject(v)
    end
    for _, v in pairs(workspace:GetDescendants()) do
        potatoObject(v)
    end

    if CONFIG.PotatoHideCoreGui then
        pcall(function()
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
        end)
    end
end

local function disablePotatoMode()
    restoreAll()
    if originalQuality then
        pcall(function()
            settings().Rendering.QualityLevel = originalQuality
        end)
    end
    if CONFIG.PotatoHideCoreGui then
        pcall(function()
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
        end)
    end
end

workspace.DescendantAdded:Connect(function(v)
    if fpsEnabled then
        task.defer(function()
            if fpsEnabled then potatoObject(v) end
        end)
    end
end)
Lighting.DescendantAdded:Connect(function(v)
    if fpsEnabled then
        task.defer(function()
            if fpsEnabled then potatoObject(v) end
        end)
    end
end)

local function toggleFPS()
    fpsEnabled = not fpsEnabled
    if fpsEnabled then
        fpsBtn.Text = "FPS BOOST: ON"
        fpsBtn.TextColor3 = Color3.fromRGB(0, 100, 0)
        applyPotatoMode()
    else
        fpsBtn.Text = "FPS BOOST: OFF"
        fpsBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
        disablePotatoMode()
    end
end
fpsBtn.MouseButton1Click:Connect(toggleFPS)
toggleFPS()

local currentSpeed = CONFIG.SpeedValue

local function applySpeed()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = currentSpeed
    end
end

local function updateSpeedLabel()
    speedLabel.Text = "Speed: " .. currentSpeed
end

local function changeSpeed(delta)
    currentSpeed = math.clamp(currentSpeed + delta, CONFIG.MinSpeed, CONFIG.MaxSpeed)
    updateSpeedLabel()
    applySpeed()
end

minusBtn.MouseButton1Click:Connect(function() changeSpeed(-CONFIG.SpeedStep) end)
plusBtn.MouseButton1Click:Connect(function() changeSpeed(CONFIG.SpeedStep) end)

applySpeed()
player.CharacterAdded:Connect(function(char)
    char:WaitForChild("Humanoid", 5)
    task.wait(0.3)
    if char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = currentSpeed
    end
end)

local infiniteJumpEnabled = false

local function doInfiniteJump()
    local char = player.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hum:ChangeState(Enum.HumanoidStateType.Jumping)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if not infiniteJumpEnabled then return end
    if input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.ButtonA then
        doInfiniteJump()
    end
end)

UserInputService.InputChanged:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if not infiniteJumpEnabled then return end
    if input.KeyCode == Enum.KeyCode.Space and input.UserInputState == Enum.UserInputState.Change then
        doInfiniteJump()
    end
end)

infJumpBtn.MouseButton1Click:Connect(function()
    infiniteJumpEnabled = not infiniteJumpEnabled
    if infiniteJumpEnabled then
        infJumpBtn.Text = "INFINITE JUMP: ON"
        infJumpBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        infJumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        infJumpBtn.Text = "INFINITE JUMP: OFF"
        infJumpBtn.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
        infJumpBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    end
end)

local function setupAntiRagdoll(char)
    if not CONFIG.AntiRagdollEnabled then return end
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end

    pcall(function()
        hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    end)

    hum.StateChanged:Connect(function(_, newState)
        if newState == Enum.HumanoidStateType.Physics
           or newState == Enum.HumanoidStateType.PlatformStanding
           or newState == Enum.HumanoidStateType.FallingDown then
            hum.PlatformStand = false
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end)

    char.DescendantAdded:Connect(function(desc)
        if desc:IsA("BallSocketConstraint") then
            pcall(function() desc:Destroy() end)
        end
    end)

    task.spawn(function()
        while char.Parent do
            if hum.PlatformStand then
                hum.PlatformStand = false
            end
            task.wait(CONFIG.AntiRagdollLoopDelay)
        end
    end)
end

if player.Character then
    setupAntiRagdoll(player.Character)
end
player.CharacterAdded:Connect(function(char)
    setupAntiRagdoll(char)
end)

local function getButtonText(gui)
    if gui:IsA("TextButton") then
        return gui.Text or ""
    end
    return ""
end

local function isFriend(otherPlayer)
    return player:IsFriendsWith(otherPlayer.UserId)
end

local function getBat()
    local function scan(container)
        if not container then return nil end
        for _, tool in pairs(container:GetChildren()) do
            if tool:IsA("Tool") then
                local name = string.lower(tool.Name)
                for _, kw in ipairs(CONFIG.WeaponKeywords) do
                    if string.find(name, kw, 1, true) then
                        return tool
                    end
                end
            end
        end
        return nil
    end
    return scan(player:FindFirstChild("Backpack")) or scan(player.Character)
end

local function getClosestPlayer()
    local closest, shortest = nil, CONFIG.MaxTargetDist
    local myChar = player.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end
    local myRoot = myChar.HumanoidRootPart

    for _, other in pairs(Players:GetPlayers()) do
        if other ~= player
           and other.Character
           and other.Character:FindFirstChild("HumanoidRootPart")
           and other.Character:FindFirstChild("Humanoid")
           and other.Character.Humanoid.Health > 0
           and (not CONFIG.IgnoreFriends or not isFriend(other)) then
            local dist = (myRoot.Position - other.Character.HumanoidRootPart.Position).Magnitude
            if dist < shortest then
                shortest = dist
                closest = other
            end
        end
    end
    return closest
end

local function findAndClickDuel()
    for _, gui in ipairs(playerGui:GetDescendants()) do
        if (gui:IsA("TextButton") or gui:IsA("ImageButton"))
           and not gui:IsDescendantOf(screenGui)
           and gui.Visible then

            local text = string.upper(getButtonText(gui))
            local name = string.upper(gui.Name or "")

            if string.find(text, "DUEL") or string.find(text, "DUELO")
               or string.find(text, "ACCEPT") or string.find(text, "ACEPTAR")
               or string.find(name, "DUEL") or string.find(name, "DUELO") then

                local pos = gui.AbsolutePosition
                local size = gui.AbsoluteSize
                local cx, cy = pos.X + size.X/2, pos.Y + size.Y/2

                VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
                task.wait(0.08)
                VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
                return true
            end
        end
    end
    return false
end

local orbitAngle = 0

local function getTargetHeadPos(target)
    local char = target.Character
    if not char then return nil end
    local head = char:FindFirstChild("Head")
    if head then
        return head.Position, char:FindFirstChild("HumanoidRootPart")
    end
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then
        return root.Position + Vector3.new(0, 1.5, 0), root
    end
    return nil, nil
end

local function orbitAboveHead(target, dt)
    local myChar = player.Character
    if not myChar then return false end
    local myRoot = myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return false end

    local headPos, targetRoot = getTargetHeadPos(target)
    if not headPos or not targetRoot then return false end

    orbitAngle = orbitAngle + CONFIG.OrbitSpeed * dt
    if orbitAngle >= math.pi * 2 then
        orbitAngle = orbitAngle - math.pi * 2
    end

    local offsetX = math.cos(orbitAngle) * CONFIG.OrbitRadius
    local offsetZ = math.sin(orbitAngle) * CONFIG.OrbitRadius

    local targetPos = Vector3.new(
        headPos.X + offsetX,
        headPos.Y + CONFIG.OrbitHeight,
        headPos.Z + offsetZ
    )

    myRoot.CFrame = CFrame.lookAt(targetPos, headPos)
    return true
end

local function attackWithBat()
    local myChar = player.Character
    if not myChar then return false end

    local bat = getBat()
    if not bat then return false end

    if bat.Parent == player.Backpack then
        local hum = myChar:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:EquipTool(bat)
        end
        return false
    end

    if bat.Parent == myChar then
        pcall(function() bat:Activate() end)

        local vp = workspace.CurrentCamera.ViewportSize
        for _ = 1, CONFIG.ClickBurst do
            VirtualInputManager:SendMouseButtonEvent(vp.X/2, vp.Y/2, 0, true, game, 1)
            VirtualInputManager:SendMouseButtonEvent(vp.X/2, vp.Y/2, 0, false, game, 1)
        end
        return true
    end

    return false
end

local isAutoDuelOn = false
local isSearching = false

local function autoBatAndTeleportLoop()
    orbitAngle = math.random() * math.pi * 2

    local bat = getBat()
    if bat and bat.Parent == player.Backpack then
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:EquipTool(bat)
            task.wait(CONFIG.EquipDelay)
        end
    end

    while isAutoDuelOn do
        local dt = RunService.Heartbeat:Wait()

        local target = getClosestPlayer()
        if target then
            orbitAboveHead(target, dt)
            attackWithBat()
        end
    end
end

task.spawn(function()
    while true do
        task.wait(CONFIG.AutoClickerDelay)
        if isAutoDuelOn and CONFIG.AutoClickerEnabled then
            local vp = workspace.CurrentCamera.ViewportSize
            local x = CONFIG.AutoClickerX or (vp.X / 2)
            local y = CONFIG.AutoClickerY or (vp.Y / 2)
            for _ = 1, CONFIG.AutoClickerBurst do
                VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
                VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
            end
        end
    end
end)

toggleBtn.MouseButton1Click:Connect(function()
    isAutoDuelOn = not isAutoDuelOn

    if isAutoDuelOn then
        toggleBtn.Text = "DISABLE AUTO-DUEL"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        statusLabel.Text = "Status: ORBITING & ATTACKING..."
        statusLabel.TextColor3 = Color3.fromRGB(0, 100, 0)

        task.spawn(autoBatAndTeleportLoop)

        task.spawn(function()
            while isAutoDuelOn do
                if not isSearching then
                    isSearching = true
                    if findAndClickDuel() then
                        statusLabel.Text = "Status: DUEL FOUND! ORBITING & ATTACKING..."
                        task.wait(2)
                    end
                    isSearching = false
                end
                task.wait(CONFIG.DuelSearchDelay)
            end
        end)
    else
        toggleBtn.Text = "ENABLE AUTO-DUEL"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
        toggleBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
        statusLabel.Text = "Status: OFF"
        statusLabel.TextColor3 = Color3.fromRGB(150, 0, 0)
    end
end)
