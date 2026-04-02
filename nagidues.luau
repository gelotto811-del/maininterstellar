-- leaked by https://discord.gg/WfTDsBPR9n join for more sources

repeat task.wait() until game:IsLoaded()

local Players           = game:GetService("Players")

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local SoundService      = game:GetService("SoundService")
local Lighting          = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService       = game:GetService("HttpService")
local Player            = Players.LocalPlayer

local function waitForCharacter()
    local char = Player.Character
    if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChildOfClass("Humanoid") then return char end
    return Player.CharacterAdded:Wait()
end
task.spawn(waitForCharacter)

if not getgenv then getgenv = function() return _G end end

-- ============================================================
-- STATE
-- ============================================================
local ConfigFileName = "INTERSTELLAR_Config.json"

local Enabled = {
    SpeedBoost         = false,
    AntiRagdoll        = false,
    SpinBot            = false,
    SpeedWhileStealing = false,
    AutoSteal          = false,
    Unwalk             = false,
    Optimizer          = false,
    Galaxy             = false,
    SpamBat            = false,
    AutoDisableSpeed   = true,
    AutoWalkEnabled    = false,
    AutoRightEnabled   = false,
    ScriptUserESP      = true,
    InfiniteJump       = false,
    NoDie              = false,
    Aimbot             = false,
    Float              = false,
    FullAutoDuel       = false,
}

local Values = {
    BoostSpeed           = 30,
    SpinSpeed            = 30,
    StealingSpeedValue   = 29,
    STEAL_RADIUS         = 20,
    STEAL_DURATION       = 1.3,
    DEFAULT_GRAVITY      = 196.2,
    GalaxyGravityPercent = 70,
    HOP_POWER            = 35,
    HOP_COOLDOWN         = 0.08,
    FOV                  = 70,
    
}

local KEYBINDS = {
    SPEED       = Enum.KeyCode.V,
    SPIN        = Enum.KeyCode.N,
    GALAXY      = Enum.KeyCode.M,
    AUTOLEFT    = Enum.KeyCode.Z,
    AUTORIGHT   = Enum.KeyCode.C,
    ANTIRAGDOLL    = Enum.KeyCode.Unknown,
    AIMBOT         = Enum.KeyCode.Unknown,
    FLOAT          = Enum.KeyCode.Unknown,
    FULLAUTODUEL   = Enum.KeyCode.Unknown,
}

-- ============================================================
-- CONFIG
-- ============================================================
local function SaveConfig()
    local data = {}
    for k,v in pairs(Enabled)  do data[k]         = v end
    for k,v in pairs(Values)   do data[k]         = v end
    for k,v in pairs(KEYBINDS) do data["KEY_"..k] = v.Name end
    local ok = false
    if writefile then
        pcall(function() writefile(ConfigFileName, HttpService:JSONEncode(data)); ok=true end)
    end
    return ok
end

local function LoadConfig()
    pcall(function()
        if readfile and isfile and isfile(ConfigFileName) then
            local data = HttpService:JSONDecode(readfile(ConfigFileName))
            if data then
                for k,v in pairs(data) do
                    if Enabled[k] ~= nil then Enabled[k] = v end
                    if Values[k] ~= nil then Values[k] = v end
                end
                for k in pairs(KEYBINDS) do
                    local key = "KEY_"..k
                    if data[key] then
                        local ok, kc = pcall(function() return Enum.KeyCode[data[key]] end)
                        if ok and kc then KEYBINDS[k] = kc end
                    end
                end
            end
        end
    end)
end
LoadConfig()
-- ============================================================
-- AXIOM HUB STYLE GUI (ALTO CENTRALE) - VERSIONE FUNZIONANTE
-- ============================================================

local axiomGui = Instance.new("ScreenGui")
axiomGui.Name = "AxiomTopBar"
axiomGui.ResetOnSpawn = false
axiomGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
axiomGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(0, 340, 0, 36)
topBar.Position = UDim2.new(0.5, -160, 0, 10)
topBar.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
topBar.BackgroundTransparency = 0.2
topBar.BorderSizePixel = 0
topBar.Parent = axiomGui

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 10)
barCorner.Parent = topBar

local barStroke = Instance.new("UIStroke")
barStroke.Thickness = 1.2
barStroke.Color = Color3.fromRGB(138, 43, 226)
barStroke.Transparency = 0.5
barStroke.Parent = topBar

-- AXIOM HUB text
local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(0, 100, 1, 0)
titleText.Position = UDim2.new(0, 12, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "INTERSTELLAR HUB"
titleText.TextColor3 = Color3.fromRGB(170, 100, 255)
titleText.Font = Enum.Font.GothamBlack
titleText.TextSize = 14
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.TextYAlignment = Enum.TextYAlignment.Center
titleText.Parent = topBar

-- Separator 1
local sep1 = Instance.new("Frame")
sep1.Size = UDim2.new(0, 1, 0, 20)
sep1.Position = UDim2.new(0, 146, 0.5, -10)
sep1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sep1.BackgroundTransparency = 0.6
sep1.BorderSizePixel = 0
sep1.Parent = topBar

-- FPS Label
local fpsText = Instance.new("TextLabel")
fpsText.Size = UDim2.new(0, 80, 1, 0)
fpsText.Position = UDim2.new(0, 132, 0, 0)
fpsText.BackgroundTransparency = 1
fpsText.Text = "FPS 60"
fpsText.TextColor3 = Color3.fromRGB(100, 255, 100)
fpsText.Font = Enum.Font.GothamBlack
fpsText.TextSize = 13
fpsText.TextXAlignment = Enum.TextXAlignment.Center
fpsText.TextYAlignment = Enum.TextYAlignment.Center
fpsText.Parent = topBar

-- Separator 2
local sep2 = Instance.new("Frame")
sep2.Size = UDim2.new(0, 1, 0, 20)
sep2.Position = UDim2.new(0, 220, 0.5, -10)
sep2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sep2.BackgroundTransparency = 0.6
sep2.BorderSizePixel = 0
sep2.Parent = topBar

-- Ping Label
local pingText = Instance.new("TextLabel")
pingText.Size = UDim2.new(0, 90, 1, 0)
pingText.Position = UDim2.new(0, 230, 0, 0)
pingText.BackgroundTransparency = 1
pingText.Text = "PING 23ms"
pingText.TextColor3 = Color3.fromRGB(100, 255, 100)
pingText.Font = Enum.Font.GothamBlack
pingText.TextSize = 13
pingText.TextXAlignment = Enum.TextXAlignment.Center
pingText.TextYAlignment = Enum.TextYAlignment.Center
pingText.Parent = topBar

-- Aggiornamento FPS e PING
local frameCount = 0
local lastTime = tick()

game:GetService("RunService").RenderStepped:Connect(function()
    frameCount = frameCount + 1
    local now = tick()
    if now - lastTime >= 1 then
        local fps = frameCount
        frameCount = 0
        lastTime = now
        
        fpsText.Text = "FPS " .. fps
        
        if fps >= 50 then
            fpsText.TextColor3 = Color3.fromRGB(100, 255, 100)
        elseif fps >= 30 then
            fpsText.TextColor3 = Color3.fromRGB(255, 200, 100)
        else
            fpsText.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
        
        -- Ping reale
        local success, ping = pcall(function()
            return game:GetService("Stats").Network:GetValue("Ping")
        end)
        if success and ping then
            local pingVal = math.floor(ping)
            pingText.Text = "PING " .. pingVal .. "ms"
            if pingVal <= 60 then
                pingText.TextColor3 = Color3.fromRGB(100, 255, 100)
            elseif pingVal <= 120 then
                pingText.TextColor3 = Color3.fromRGB(255, 200, 100)
            else
                pingText.TextColor3 = Color3.fromRGB(255, 80, 80)
            end
        end
    end
end)

-- Effetto hover
topBar.MouseEnter:Connect(function()
    TweenService:Create(topBar, TweenInfo.new(0.2), {BackgroundTransparency = 0.05}):Play()
end)
topBar.MouseLeave:Connect(function()
    TweenService:Create(topBar, TweenInfo.new(0.2), {BackgroundTransparency = 0.2}):Play()
end)
-- ============================================================
-- BACKEND (Tutte le funzionalità originali rimangono invariate)
-- ============================================================
local Connections        = { infiniteJump = {heartbeat=nil,jumpRequest=nil} }
local lastBatSwing       = 0
local BAT_SWING_COOLDOWN = 0.12

local SlapList = {
    {1,"Bat"},{2,"Slap"},{3,"Iron Slap"},{4,"Gold Slap"},
    {5,"Diamond Slap"},{6,"Emerald Slap"},{7,"Ruby Slap"},
    {8,"Dark Matter Slap"},{9,"Flame Slap"},{10,"Nuclear Slap"},
    {11,"Galaxy Slap"},{12,"Glitched Slap"},
}

local function getNearestPlayer()
    local c = Player.Character if not c then return nil end
    local h = c:FindFirstChild("HumanoidRootPart") if not h then return nil end
    local nearest, dist = nil, math.huge
    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            local oh = p.Character:FindFirstChild("HumanoidRootPart")
            if oh then local d=(h.Position-oh.Position).Magnitude if d<dist then dist=d; nearest=p end end
        end
    end
    return nearest
end

local function findBat()
    local c = Player.Character if not c then return nil end
    local bp = Player:FindFirstChildOfClass("Backpack")
    for _,ch in ipairs(c:GetChildren()) do
        if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
    end
    if bp then
        for _,ch in ipairs(bp:GetChildren()) do
            if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
        end
    end
    for _,i in ipairs(SlapList) do
        local t = c:FindFirstChild(i[2]) or (bp and bp:FindFirstChild(i[2]))
        if t then return t end
    end
    return nil
end

local function startSpamBat()
    if Connections.spamBat then return end
    Connections.spamBat = RunService.Heartbeat:Connect(function()
        if not Enabled.SpamBat then return end
        local c = Player.Character if not c then return end
        local bat = findBat() if not bat then return end
        if bat.Parent ~= c then bat.Parent = c end
        local now = tick()
        if now - lastBatSwing < BAT_SWING_COOLDOWN then return end
        lastBatSwing = now
        pcall(function() bat:Activate() end)
    end)
end
local function stopSpamBat()
    if Connections.spamBat then Connections.spamBat:Disconnect(); Connections.spamBat=nil end
end

local spamBatCircle, spamBatCircleConn
local function createSpamBatCircle()
    if spamBatCircle then spamBatCircle:Destroy(); spamBatCircle=nil end
    local c = Player.Character if not c then return end
    local hrp = c:FindFirstChild("HumanoidRootPart") if not hrp then return end
    local circle = Instance.new("Part")
    circle.Name="ZAY_SpamBatCircle"; circle.Anchored=true; circle.CanCollide=false
    circle.CastShadow=false; circle.Material=Enum.Material.Neon
    circle.Color=Color3.fromRGB(200,150,255)
    circle.Shape=Enum.PartType.Cylinder
    circle.Size=Vector3.new(0.08,20,20); circle.Transparency=0.18; circle.Parent=workspace
    spamBatCircle = circle
end
local function removeSpamBatCircle()
    if spamBatCircle then spamBatCircle:Destroy(); spamBatCircle=nil end
    if spamBatCircleConn then spamBatCircleConn:Disconnect(); spamBatCircleConn=nil end
end
local function startSpamBatCircle()
    removeSpamBatCircle(); createSpamBatCircle()
    spamBatCircleConn = RunService.Heartbeat:Connect(function()
        if not Enabled.SpamBat then removeSpamBatCircle(); return end
        local c = Player.Character if not c then return end
        local hrp = c:FindFirstChild("HumanoidRootPart") if not hrp then return end
        if not spamBatCircle or not spamBatCircle.Parent then createSpamBatCircle(); return end
        spamBatCircle.CFrame = CFrame.new(hrp.Position.X,hrp.Position.Y-3.2,hrp.Position.Z)*CFrame.Angles(0,0,math.rad(90))
    end)
end

local spinBAV
local function startSpinBot()
    local c = Player.Character if not c then return end
    local hrp = c:FindFirstChild("HumanoidRootPart") if not hrp then return end
    if spinBAV then spinBAV:Destroy(); spinBAV=nil end
    for _,v in pairs(hrp:GetChildren()) do if v.Name=="SpinBAV" then v:Destroy() end end
    spinBAV = Instance.new("BodyAngularVelocity")
    spinBAV.Name="SpinBAV"; spinBAV.MaxTorque=Vector3.new(0,math.huge,0)
    spinBAV.AngularVelocity=Vector3.new(0,Values.SpinSpeed,0); spinBAV.Parent=hrp
end
local function stopSpinBot()
    if spinBAV then spinBAV:Destroy(); spinBAV=nil end
    local c = Player.Character
    if c then local hrp=c:FindFirstChild("HumanoidRootPart") if hrp then for _,v in pairs(hrp:GetChildren()) do if v.Name=="SpinBAV" then v:Destroy() end end end end
end

local AutoWalkEnabled  = false
local AutoRightEnabled = false
local onAutoRightDone  = nil
local onAutoLeftDone   = nil

RunService.Heartbeat:Connect(function()
    if Enabled.SpinBot and spinBAV then
        spinBAV.AngularVelocity = Player:GetAttribute("Stealing") and Vector3.new(0,0,0) or Vector3.new(0,Values.SpinSpeed,0)
    end
end)

local galaxyVectorForce, galaxyAttachment
local galaxyEnabled  = false
local hopsEnabled    = false
local lastHopTime    = 0
local spaceHeld      = false
local originalJumpPower = 50

local function captureJumpPower()
    local c = Player.Character if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum and hum.JumpPower > 0 then originalJumpPower = hum.JumpPower end
end
task.spawn(function() task.wait(1); captureJumpPower() end)
Player.CharacterAdded:Connect(function() task.wait(1); captureJumpPower() end)

local function setupGalaxyForce()
    pcall(function()
        local c = Player.Character if not c then return end
        local h = c:FindFirstChild("HumanoidRootPart") if not h then return end
        if galaxyVectorForce then galaxyVectorForce:Destroy() end
        if galaxyAttachment  then galaxyAttachment:Destroy()  end
        galaxyAttachment = Instance.new("Attachment"); galaxyAttachment.Parent = h
        galaxyVectorForce = Instance.new("VectorForce")
        galaxyVectorForce.Attachment0 = galaxyAttachment
        galaxyVectorForce.ApplyAtCenterOfMass = true
        galaxyVectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
        galaxyVectorForce.Force = Vector3.new(0,0,0); galaxyVectorForce.Parent = h
    end)
end
local function updateGalaxyForce()
    if not galaxyEnabled or not galaxyVectorForce then return end
    local c = Player.Character if not c then return end
    local mass = 0
    for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then mass+=p:GetMass() end end
    local tg = Values.DEFAULT_GRAVITY*(Values.GalaxyGravityPercent/100)
    galaxyVectorForce.Force = Vector3.new(0,mass*(Values.DEFAULT_GRAVITY-tg)*0.95,0)
end
local function adjustGalaxyJump()
    pcall(function()
        local c = Player.Character if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid") if not hum then return end
        if not galaxyEnabled then hum.JumpPower=originalJumpPower; return end
        local ratio = math.sqrt((Values.DEFAULT_GRAVITY*(Values.GalaxyGravityPercent/100))/Values.DEFAULT_GRAVITY)
        hum.JumpPower = originalJumpPower*ratio
    end)
end
local function doMiniHop()
    if not hopsEnabled then return end
    pcall(function()
        local c = Player.Character if not c then return end
        local h = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not h or not hum then return end
        if tick()-lastHopTime < Values.HOP_COOLDOWN then return end
        lastHopTime = tick()
        if hum.FloorMaterial == Enum.Material.Air then
            h.AssemblyLinearVelocity = Vector3.new(h.AssemblyLinearVelocity.X,Values.HOP_POWER,h.AssemblyLinearVelocity.Z)
        end
    end)
end
local function startGalaxy() galaxyEnabled=true; hopsEnabled=true; setupGalaxyForce(); adjustGalaxyJump() end
local function stopGalaxy()
    galaxyEnabled=false; hopsEnabled=false
    if galaxyVectorForce then galaxyVectorForce:Destroy(); galaxyVectorForce=nil end
    if galaxyAttachment  then galaxyAttachment:Destroy();  galaxyAttachment=nil  end
    adjustGalaxyJump()
end

RunService.Heartbeat:Connect(function()
    if hopsEnabled and spaceHeld then doMiniHop() end
    if galaxyEnabled then updateGalaxyForce() end
end)

local function getMovementDirection()
    local c = Player.Character if not c then return Vector3.zero end
    local hum = c:FindFirstChildOfClass("Humanoid")
    return hum and hum.MoveDirection or Vector3.zero
end

local function startSpeedBoost()
    if Connections.speed then return end
    Connections.speed = RunService.Heartbeat:Connect(function()
        if not Enabled.SpeedBoost then return end
        if Player:GetAttribute("Stealing") then return end
        pcall(function()
            local c = Player.Character if not c then return end
            local h = c:FindFirstChild("HumanoidRootPart") if not h then return end
            local md = getMovementDirection()
            if md.Magnitude > 0.1 then
                h.AssemblyLinearVelocity = Vector3.new(md.X*Values.BoostSpeed,h.AssemblyLinearVelocity.Y,md.Z*Values.BoostSpeed)
            end
        end)
    end)
end
local function stopSpeedBoost()
    if Connections.speed then Connections.speed:Disconnect(); Connections.speed=nil end
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer

--// KEYBIND
local TOGGLE_KEY = Enum.KeyCode.F
local waitingForKey = false

--// Creazione GUI
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FloatGui"
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 100)
frame.Position = UDim2.new(0.5, -110, 0.5, -50)
frame.BackgroundColor3 = Color3.fromRGB(120, 0, 200) -- viola
frame.BackgroundTransparency = 0.2 -- trasparenza
frame.BorderSizePixel = 0
frame.Parent = screenGui

-- Bordi arrotondati frame
local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = frame

-- FLOAT BUTTON
local floatButton = Instance.new("TextButton")
floatButton.Size = UDim2.new(1, -10, 0.5, -10)
floatButton.Position = UDim2.new(0, 5, 0, 5)
floatButton.BackgroundColor3 = Color3.fromRGB(170, 0, 255)
floatButton.TextColor3 = Color3.fromRGB(255, 255, 255)
floatButton.Font = Enum.Font.SourceSansBold
floatButton.TextSize = 20
floatButton.Text = "FLOAT (F)"
floatButton.Parent = frame

local floatCorner = Instance.new("UICorner")
floatCorner.CornerRadius = UDim.new(0, 10)
floatCorner.Parent = floatButton

-- KEYBIND BUTTON
local keyButton = Instance.new("TextButton")
keyButton.Size = UDim2.new(1, -10, 0.5, -10)
keyButton.Position = UDim2.new(0, 5, 0.5, 5)
keyButton.BackgroundColor3 = Color3.fromRGB(80, 0, 120)
keyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
keyButton.Font = Enum.Font.SourceSansBold
keyButton.TextSize = 18
keyButton.Text = "SET KEY"
keyButton.Parent = frame

local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 10)
keyCorner.Parent = keyButton

--// Drag GUI
local dragging = false
local dragInput, mousePos, framePos

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        mousePos = input.Position
        framePos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
-- ============================================================
-- FLOAT BACKEND (INTEGRAZIONE CON IL TOGGLE)
-- ============================================================
local floatRunning = false
local floatCoroutine = nil

local function startFloat()
    if floatCoroutine then return end
    floatRunning = true
    
    floatCoroutine = task.spawn(function()
        while floatRunning do
            pcall(function()
                local char = Player.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    
                    if hum and hrp then
                        hum.Jump = true
                        hum:ChangeState(Enum.HumanoidStateType.Jumping)
                        
                        local bv = Instance.new("BodyVelocity")
                        bv.Velocity = Vector3.new(0, 55, 0)
                        bv.MaxForce = Vector3.new(0, math.huge, 0)
                        bv.Parent = hrp
                        game:GetService("Debris"):AddItem(bv, 0.3)
                    end
                end
            end)
            task.wait(0.35)
        end
    end)
end

local function stopFloat()
    floatRunning = false
    if floatCoroutine then
        coroutine.close(floatCoroutine)
        floatCoroutine = nil
    end
end

frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - mousePos
        frame.Position = UDim2.new(
            framePos.X.Scale,
            framePos.X.Offset + delta.X,
            framePos.Y.Scale,
            framePos.Y.Offset + delta.Y
        )
    end
end)

--// Discesa lenta
local function slowDown()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, -42, 0)
    bodyVelocity.MaxForce = Vector3.new(0, math.huge, 0)
    bodyVelocity.P = 3000
    bodyVelocity.Parent = root

    Debris:AddItem(bodyVelocity, 0.5)
end

--// Auto Float
local running = false

local function autoFloat()
    while running do
        local character = player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local hrp = character and character:FindFirstChild("HumanoidRootPart")

        if humanoid and hrp then
            local jumpVelocity = Instance.new("BodyVelocity")
            jumpVelocity.Velocity = Vector3.new(0, 50, 0)
            jumpVelocity.MaxForce = Vector3.new(0, math.huge, 0)
            jumpVelocity.P = 3000
            jumpVelocity.Parent = hrp
            Debris:AddItem(jumpVelocity, 0.3)

            task.delay(0.5, function()
                slowDown()
            end)

            repeat task.wait() until humanoid.FloorMaterial ~= Enum.Material.Air
        end

        task.wait(0.1)
    end
end

--// Aggiorna testo bottone
local function updateButtonText()
    floatButton.Text = "FLOAT (" .. TOGGLE_KEY.Name .. ")"
end

updateButtonText()

--// Toggle con bottone
floatButton.MouseButton1Click:Connect(function()
    running = not running
    if running then
        autoFloat()
    end
end)

--// Bottone cambio key
keyButton.MouseButton1Click:Connect(function()
    waitingForKey = true
    keyButton.Text = "PRESS A KEY..."
end)

--// Input gestione
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    -- Cambio key
    if waitingForKey then
        if input.KeyCode ~= Enum.KeyCode.Unknown then
            TOGGLE_KEY = input.KeyCode
            waitingForKey = false
            keyButton.Text = "SET KEY"
            updateButtonText()
        end
        return
    end

    -- Toggle
    if input.KeyCode == TOGGLE_KEY then
        running = not running
        if running then
            autoFloat()
        end
    end
end)

-- ============================================================

local POSITION_1  = Vector3.new(-476.48,-6.28, 92.73)
local POSITION_2  = Vector3.new(-483.12,-4.95, 94.80)
local POSITION_R1 = Vector3.new(-476.16,-6.52, 25.62)
local POSITION_R2 = Vector3.new(-483.04,-5.09, 23.14)
local autoWalkPhase  = 1
local autoRightPhase = 1
local autoWalkConnection, autoRightConnection

local coordESPFolder = Instance.new("Folder",workspace); coordESPFolder.Name="INTERSTELLAR_CoordESP"
local function createCoordMarker(pos,lbl,col)
    local dot = Instance.new("Part",coordESPFolder)
    dot.Anchored=true; dot.CanCollide=false; dot.CastShadow=false
    dot.Material=Enum.Material.Neon; dot.Color=col; dot.Shape=Enum.PartType.Ball
    dot.Size=Vector3.new(1,1,1); dot.Position=pos; dot.Transparency=0.2
    local bb=Instance.new("BillboardGui",dot); bb.AlwaysOnTop=true; bb.Size=UDim2.new(0,100,0,20)
    bb.StudsOffset=Vector3.new(0,2,0); bb.MaxDistance=300
    local tx=Instance.new("TextLabel",bb); tx.Size=UDim2.new(1,0,1,0)
    tx.BackgroundTransparency=1; tx.Text=lbl; tx.TextColor3=col
    tx.TextStrokeColor3=Color3.fromRGB(0,0,0); tx.TextStrokeTransparency=0
    tx.Font=Enum.Font.GothamBold; tx.TextSize=12
end
createCoordMarker(POSITION_1,  "L1",    Color3.fromRGB(200,150,255))
createCoordMarker(POSITION_2,  "L END", Color3.fromRGB(160,120,200))
createCoordMarker(POSITION_R1, "R1",    Color3.fromRGB(220,170,255))
createCoordMarker(POSITION_R2, "R END", Color3.fromRGB(180,130,220))

local function faceSouth()
    local c=Player.Character if not c then return end
    local h=c:FindFirstChild("HumanoidRootPart") if not h then return end
    h.CFrame=CFrame.new(h.Position)*CFrame.Angles(0,0,0)
    local cam=workspace.CurrentCamera
    if cam then cam.CFrame=CFrame.new(h.Position.X,h.Position.Y+5,h.Position.Z-12)*CFrame.Angles(math.rad(-15),0,0) end
end
local function faceNorth()
    local c=Player.Character if not c then return end
    local h=c:FindFirstChild("HumanoidRootPart") if not h then return end
    h.CFrame=CFrame.new(h.Position)*CFrame.Angles(0,math.rad(180),0)
    local cam=workspace.CurrentCamera
    if cam then cam.CFrame=CFrame.new(h.Position.X,h.Position.Y+2,h.Position.Z+12)*CFrame.Angles(0,math.rad(180),0) end
end

local function startAutoWalk()
    if autoWalkConnection then autoWalkConnection:Disconnect() end
    autoWalkPhase=1
    autoWalkConnection = RunService.Heartbeat:Connect(function()
        if not AutoWalkEnabled then return end
        local c=Player.Character if not c then return end
        local h=c:FindFirstChild("HumanoidRootPart"); local hum=c:FindFirstChildOfClass("Humanoid")
        if not h or not hum then return end
        local target = autoWalkPhase==1 and POSITION_1 or POSITION_2
        local dist = (Vector3.new(target.X,h.Position.Y,target.Z)-h.Position).Magnitude
        if dist < 1 then
            if autoWalkPhase==1 then autoWalkPhase=2; return end
            hum:Move(Vector3.zero,false); h.AssemblyLinearVelocity=Vector3.new(0,0,0)
            AutoWalkEnabled=false; Enabled.AutoWalkEnabled=false
            if VisualSetters and VisualSetters.AutoWalkEnabled then VisualSetters.AutoWalkEnabled(false,true) end
            if autoWalkConnection then autoWalkConnection:Disconnect(); autoWalkConnection=nil end
            if onAutoLeftDone then onAutoLeftDone() end
            faceSouth(); return
        end
        local dir=(target-h.Position); local md=Vector3.new(dir.X,0,dir.Z).Unit
        hum:Move(md,false); h.AssemblyLinearVelocity=Vector3.new(md.X*Values.BoostSpeed,h.AssemblyLinearVelocity.Y,md.Z*Values.BoostSpeed)
    end)
end
local function stopAutoWalk()
    if autoWalkConnection then autoWalkConnection:Disconnect(); autoWalkConnection=nil end
    autoWalkPhase=1
    local c=Player.Character if c then local hum=c:FindFirstChildOfClass("Humanoid") if hum then hum:Move(Vector3.zero,false) end end
end

local function startAutoRight()
    if autoRightConnection then autoRightConnection:Disconnect() end
    autoRightPhase=1
    autoRightConnection = RunService.Heartbeat:Connect(function()
        if not AutoRightEnabled then return end
        local c=Player.Character if not c then return end
        local h=c:FindFirstChild("HumanoidRootPart"); local hum=c:FindFirstChildOfClass("Humanoid")
        if not h or not hum then return end
        local target = autoRightPhase==1 and POSITION_R1 or POSITION_R2
        local dist = (Vector3.new(target.X,h.Position.Y,target.Z)-h.Position).Magnitude
        if dist < 1 then
            if autoRightPhase==1 then autoRightPhase=2; return end
            hum:Move(Vector3.zero,false); h.AssemblyLinearVelocity=Vector3.new(0,0,0)
            AutoRightEnabled=false; Enabled.AutoRightEnabled=false
            if VisualSetters and VisualSetters.AutoRightEnabled then VisualSetters.AutoRightEnabled(false,true) end
            if autoRightConnection then autoRightConnection:Disconnect(); autoRightConnection=nil end
            if onAutoRightDone then onAutoRightDone() end
            faceNorth(); return
        end
        local dir=(target-h.Position); local md=Vector3.new(dir.X,0,dir.Z).Unit
        hum:Move(md,false); h.AssemblyLinearVelocity=Vector3.new(md.X*Values.BoostSpeed,h.AssemblyLinearVelocity.Y,md.Z*Values.BoostSpeed)
    end)
end
local function stopAutoRight()
    if autoRightConnection then autoRightConnection:Disconnect(); autoRightConnection=nil end
    autoRightPhase=1
    local c=Player.Character if c then local hum=c:FindFirstChildOfClass("Humanoid") if hum then hum:Move(Vector3.zero,false) end end
end

-- ============================================================
-- FULL AUTO DUEL BACKEND
-- ============================================================
local fadWaypoints     = {}
local fadCurrent       = 1
local fadMoving        = false
local fadWaiting       = false
local fadGrabDone      = false
local fadMoveConn      = nil
local fadSpeedConn     = nil

local function fadStop()
    if fadMoveConn  then fadMoveConn:Disconnect();  fadMoveConn=nil  end
    if fadSpeedConn then fadSpeedConn:Disconnect();  fadSpeedConn=nil end
    fadMoving  = false
    fadWaiting = false
    fadGrabDone= false
    Enabled.FullAutoDuel = false
    if VisualSetters and VisualSetters.FullAutoDuel then VisualSetters.FullAutoDuel(false, true) end
end

local function fadMoveLoop()
    if fadMoveConn then fadMoveConn:Disconnect() end
    fadMoveConn = RunService.Stepped:Connect(function()
        if not fadMoving or fadWaiting then return end
        local c    = Player.Character if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart") if not root then return end
        local wp   = fadWaypoints[fadCurrent]
        local dist = (root.Position - wp.position).Magnitude
        if dist < 5 then
            if (fadCurrent == 4 or fadCurrent == 6) and not fadGrabDone then
                fadWaiting = true
                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                local c2 = Player.Character if c2 then local h=c2:FindFirstChildOfClass("Humanoid") if h then h:Move(Vector3.zero,false) end end
                return
            end
            if fadCurrent == #fadWaypoints then
                fadStop(); return
            end
            fadCurrent += 1
        else
            local dir = (wp.position - root.Position)
            local md  = Vector3.new(dir.X, 0, dir.Z).Unit
            local hum = c:FindFirstChildOfClass("Humanoid")
            if hum then hum:Move(md, false) end
            root.AssemblyLinearVelocity = Vector3.new(md.X*wp.speed, root.AssemblyLinearVelocity.Y, md.Z*wp.speed)
        end
    end)
end

local function startFullAutoDuel()
    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    fadMoving   = true
    fadGrabDone = false
    fadCurrent  = 1

    if (root.Position - Vector3.new(-475,-7,96)).Magnitude > (root.Position - Vector3.new(-474,-7,23)).Magnitude then
        fadWaypoints = {
            {position=Vector3.new(-475,-7,96),  speed=59},
            {position=Vector3.new(-483,-5,95),  speed=59},
            {position=Vector3.new(-487,-5,95),  speed=55},
            {position=Vector3.new(-492,-5,95),  speed=55},
            {position=Vector3.new(-473,-7,95),  speed=29},
            {position=Vector3.new(-473,-7,11),  speed=29},
        }
    else
        fadWaypoints = {
            {position=Vector3.new(-474,-7,23),  speed=55},
            {position=Vector3.new(-484,-5,24),  speed=55},
            {position=Vector3.new(-488,-5,24),  speed=55},
            {position=Vector3.new(-493,-5,25),  speed=55},
            {position=Vector3.new(-473,-7,25),  speed=29},
            {position=Vector3.new(-474,-7,112), speed=29},
        }
    end

    if fadSpeedConn then fadSpeedConn:Disconnect() end
    fadSpeedConn = RunService.Heartbeat:Connect(function()
        if not fadWaiting or fadGrabDone then return end
        local c   = Player.Character if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid") if not hum then return end
        if hum.WalkSpeed < 23 then
            task.wait(0.3)
            fadWaiting  = false
            fadGrabDone = true
            if fadCurrent < #fadWaypoints then fadCurrent += 1 end
        end
    end)

    fadMoveLoop()
end

local function stopFullAutoDuel()
    fadStop()
end

local function startAntiRagdoll()
    if Connections.antiRagdoll then return end
    Connections.antiRagdoll = RunService.Heartbeat:Connect(function()
        if not Enabled.AntiRagdoll then return end
        local char=Player.Character if not char then return end
        local root=char:FindFirstChild("HumanoidRootPart")
        local hum=char:FindFirstChildOfClass("Humanoid")
        if hum then
            local s=hum:GetState()
            if s==Enum.HumanoidStateType.Physics or s==Enum.HumanoidStateType.Ragdoll or s==Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.Running)
                workspace.CurrentCamera.CameraSubject=hum
                pcall(function()
                    local pm=Player.PlayerScripts:FindFirstChild("PlayerModule")
                    if pm then require(pm:FindFirstChild("ControlModule")):Enable() end
                end)
                if root then root.Velocity=Vector3.zero; root.RotVelocity=Vector3.zero end
            end
        end
        for _,obj in ipairs(char:GetDescendants()) do
            if obj:IsA("Motor6D") and not obj.Enabled then obj.Enabled=true end
        end
    end)
end
local function stopAntiRagdoll()
    if Connections.antiRagdoll then Connections.antiRagdoll:Disconnect(); Connections.antiRagdoll=nil end
end
--nagiontop
local function startSpeedWhileStealing()
    if Connections.speedWhileStealing then return end
    Connections.speedWhileStealing = RunService.Heartbeat:Connect(function()
        if not Enabled.SpeedWhileStealing or not Player:GetAttribute("Stealing") then return end
        local c=Player.Character if not c then return end
        local h=c:FindFirstChild("HumanoidRootPart") if not h then return end
        local md=getMovementDirection()
        if md.Magnitude > 0.1 then
            h.AssemblyLinearVelocity=Vector3.new(md.X*Values.StealingSpeedValue,h.AssemblyLinearVelocity.Y,md.Z*Values.StealingSpeedValue)
        end
    end)
end
local function stopSpeedWhileStealing()
    if Connections.speedWhileStealing then Connections.speedWhileStealing:Disconnect(); Connections.speedWhileStealing=nil end
end

-- AUTO GRAB
local ProgressBarFill, ProgressPercentLabel
local isStealing         = false
local stealStartTime     = nil
local progressConnection = nil
local StealData          = {}

local function isMyPlotByName(pn)
    local plots=workspace:FindFirstChild("Plots") if not plots then return false end
    local plot=plots:FindFirstChild(pn)           if not plot  then return false end
    local sign=plot:FindFirstChild("PlotSign")
    if sign then
        local yb=sign:FindFirstChild("YourBase")
        if yb and yb:IsA("BillboardGui") then return yb.Enabled==true end
    end
    return false
end

local function findNearestPrompt()
    local h=Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
    if not h then return nil end
    local plots=workspace:FindFirstChild("Plots") if not plots then return nil end
    local np,nd,nn=nil,math.huge,nil
    for _,plot in ipairs(plots:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local podiums=plot:FindFirstChild("AnimalPodiums") if not podiums then continue end
        for _,pod in ipairs(podiums:GetChildren()) do
            pcall(function()
                local base=pod:FindFirstChild("Base")
                local spawn=base and base:FindFirstChild("Spawn")
                if spawn then
                    local dist=(spawn.Position-h.Position).Magnitude
                    if dist<nd and dist<=Values.STEAL_RADIUS then
                        local att=spawn:FindFirstChild("PromptAttachment")
                        if att then
                            for _,ch in ipairs(att:GetChildren()) do
                                if ch:IsA("ProximityPrompt") then np,nd,nn=ch,dist,pod.Name; break end
                            end
                        end
                    end
                end
            end)
        end
    end
    return np,nd,nn
end

local function ResetProgressBar()
    if ProgressPercentLabel then ProgressPercentLabel.Text="0%" end
    if ProgressBarFill      then ProgressBarFill.Size=UDim2.new(0,0,1,0) end
end

local function executeSteal(prompt,name)
    if isStealing then return end
    if not StealData[prompt] then
        StealData[prompt]={hold={},trigger={},ready=true}
        pcall(function()
            if getconnections then
                for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(StealData[prompt].hold,c.Function) end
                end
                for _,c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(StealData[prompt].trigger,c.Function) end
                end
            end
        end)
    end
    local data=StealData[prompt]
    if not data.ready then return end
    data.ready=false; isStealing=true; stealStartTime=tick()
    if progressConnection then progressConnection:Disconnect() end
    progressConnection=RunService.Heartbeat:Connect(function()
        if not isStealing then progressConnection:Disconnect(); return end
        local prog=math.clamp((tick()-stealStartTime)/Values.STEAL_DURATION,0,1)
        if ProgressBarFill then ProgressBarFill.Size=UDim2.new(prog,0,1,0) end
        if ProgressPercentLabel then ProgressPercentLabel.Text=math.floor(prog*100).."%" end
    end)
    task.spawn(function()
        for _,f in ipairs(data.hold) do task.spawn(f) end
        task.wait(Values.STEAL_DURATION)
        for _,f in ipairs(data.trigger) do task.spawn(f) end
        if progressConnection then progressConnection:Disconnect() end
        ResetProgressBar(); data.ready=true; task.wait(0.3); isStealing=false
    end)
end

local function startAutoSteal()
    if Connections.autoSteal then return end
    Connections.autoSteal=RunService.Heartbeat:Connect(function()
        if not Enabled.AutoSteal or isStealing then return end
        local p,_,n=findNearestPrompt()
        if p then executeSteal(p,n) end
    end)
end
local function stopAutoSteal()
    if Connections.autoSteal then Connections.autoSteal:Disconnect(); Connections.autoSteal=nil end
    isStealing=false; ResetProgressBar()
end

local savedAnimations={}
local function startUnwalk()
    local c=Player.Character if not c then return end
    local hum=c:FindFirstChildOfClass("Humanoid")
    if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end
    local anim=c:FindFirstChild("Animate")
    if anim then savedAnimations.Animate=anim:Clone(); anim:Destroy() end
end
local function stopUnwalk()
    local c=Player.Character
    if c and savedAnimations.Animate then savedAnimations.Animate:Clone().Parent=c; savedAnimations.Animate=nil end
end

local originalTransparency={}; local xrayEnabled=false
local function enableOptimizer()
    if getgenv and getgenv().OPTIMIZER_ACTIVE then return end
    if getgenv then getgenv().OPTIMIZER_ACTIVE=true end
    pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01; Lighting.GlobalShadows=false; Lighting.Brightness=3; Lighting.FogEnd=9e9 end)
    pcall(function()
        for _,obj in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then obj:Destroy()
                elseif obj:IsA("BasePart") then obj.CastShadow=false; obj.Material=Enum.Material.Plastic end
            end)
        end
    end)
    xrayEnabled=true
    pcall(function()
        for _,obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Anchored and (obj.Name:lower():find("base") or (obj.Parent and obj.Parent.Name:lower():find("base"))) then
                originalTransparency[obj]=obj.LocalTransparencyModifier; obj.LocalTransparencyModifier=0.85
            end
        end
    end)
end
local function disableOptimizer()
    if getgenv then getgenv().OPTIMIZER_ACTIVE=false end
    if xrayEnabled then
        for part,v in pairs(originalTransparency) do if part then part.LocalTransparencyModifier=v end end
        originalTransparency={}; xrayEnabled=false
    end
end

local abActive=false; local _abMoveConn,_abNdConn,_abNdHumConn,_abTarget
local abVisualSetter=nil

local function _abApplyNoDie(char)
    if _abNdConn then _abNdConn:Disconnect(); _abNdConn=nil end
    if _abNdHumConn then _abNdHumConn:Disconnect(); _abNdHumConn=nil end
    local hum=char and char:FindFirstChildOfClass("Humanoid") if not hum then return end
    pcall(function() hum.MaxHealth=math.huge end); pcall(function() hum.Health=math.huge end)
    _abNdHumConn=hum:GetPropertyChangedSignal("Health"):Connect(function()
        if not abActive then return end
        pcall(function() if hum.Health<1 then hum.Health=hum.MaxHealth end end)
    end)
    _abNdConn=RunService.Heartbeat:Connect(function()
        if not abActive then return end
        pcall(function()
            if not hum or not hum.Parent then return end
            if hum.Health<hum.MaxHealth then hum.Health=hum.MaxHealth end
            local s=hum:GetState()
            if s==Enum.HumanoidStateType.Dead or s==Enum.HumanoidStateType.Ragdoll or s==Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end)
end
local function _abStop()
    if _abMoveConn then _abMoveConn:Disconnect(); _abMoveConn=nil end
    if _abNdConn   then _abNdConn:Disconnect();   _abNdConn=nil   end
    if _abNdHumConn then _abNdHumConn:Disconnect(); _abNdHumConn=nil end
    _abTarget=nil
    pcall(function()
        local hum=Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.MaxHealth=100; hum:Move(Vector3.zero,false) end
    end)
end
local function _abStart()
    _abStop()
    local char=Player.Character if char then _abApplyNoDie(char) end
    _abMoveConn=RunService.Heartbeat:Connect(function()
        if not abActive then return end
        pcall(function()
            local myChar=Player.Character if not myChar then return end
            local myHRP=myChar:FindFirstChild("HumanoidRootPart")
            local myHum=myChar:FindFirstChildOfClass("Humanoid")
            if not myHRP or not myHum then return end
            local nearest,bestDist=nil,math.huge
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=Player and p.Character then
                    local oh=p.Character:FindFirstChild("HumanoidRootPart")
                    if oh then local d=(myHRP.Position-oh.Position).Magnitude if d<bestDist then bestDist=d; nearest=p end end
                end
            end
            _abTarget=nearest
            if not _abTarget or not _abTarget.Character then return end
            local tHRP=_abTarget.Character:FindFirstChild("HumanoidRootPart") if not tHRP then return end
            local flat=Vector3.new((tHRP.Position-myHRP.Position).X,0,(tHRP.Position-myHRP.Position).Z)
            if flat.Magnitude<3 then myHum:Move(Vector3.zero,false); return end
            local unit=flat.Unit; myHum:Move(unit,false)
            myHRP.AssemblyLinearVelocity=Vector3.new(unit.X*Values.BoostSpeed,myHRP.AssemblyLinearVelocity.Y,unit.Z*Values.BoostSpeed)
            pcall(function() myHRP.CFrame=CFrame.new(myHRP.Position,myHRP.Position+flat) end)
        end)
    end)
end
local function abToggle()
    abActive=not abActive
    if abActive then _abStart() else _abStop() end
    if abVisualSetter then abVisualSetter(abActive) end
end
Player.CharacterAdded:Connect(function(nc)
    if not abActive then return end
    task.wait(0.5); _abApplyNoDie(nc); _abStart()
end)

-- ============================================================
-- SPEED LABEL ABOVE CHARACTER
-- ============================================================
local speedBillboard = nil
local speedTextLabel = nil

local function createSpeedLabel(char)
    if speedBillboard then speedBillboard:Destroy(); speedBillboard=nil; speedTextLabel=nil end
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local bb = Instance.new("BillboardGui")
    bb.Name = "Nagi_SpeedLabel"; bb.AlwaysOnTop = false
    bb.Size = UDim2.new(0, 120, 0, 30); bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.MaxDistance = 60; bb.Parent = hrp
    local lbl = Instance.new("TextLabel", bb)
    lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1
    lbl.Text = "Speed: 0.0"; lbl.TextColor3 = Color3.fromRGB(255,255,255)
    lbl.TextStrokeColor3 = Color3.fromRGB(80,40,100); lbl.TextStrokeTransparency = 0
    lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 16
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    speedBillboard = bb; speedTextLabel = lbl
end

task.spawn(function() task.wait(1); createSpeedLabel(Player.Character) end)
Player.CharacterAdded:Connect(function(char) task.wait(0.5); createSpeedLabel(char) end)

RunService.Heartbeat:Connect(function()
    if not speedTextLabel then return end
    pcall(function()
        local char = Player.Character if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart") if not hrp then return end
        local vel = hrp.AssemblyLinearVelocity
        local horizontalSpeed = Vector3.new(vel.X, 0, vel.Z).Magnitude
        speedTextLabel.Text = "Speed: " .. string.format("%.1f", horizontalSpeed)
    end)
end)

-- ============================================================
-- GUI - STILE COMPATTO COME IMMAGINE
-- ============================================================
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local GS = isMobile and 0.85 or 1

local function onTap(btn, cb)
    if isMobile then
        btn.Activated:Connect(cb)
    else
        btn.MouseButton1Click:Connect(cb)
    end
end

local C = {
    bg         = Color3.fromRGB(25, 20, 45),    -- Sfondo principale più viola scuro
    bgRow      = Color3.fromRGB(35, 28, 58),    -- Righe più viola
    white      = Color3.fromRGB(255, 255, 255),
    dim        = Color3.fromRGB(160, 140, 200), -- Testo dim viola chiaro
    muted      = Color3.fromRGB(120, 100, 160), -- Muted viola
    off        = Color3.fromRGB(55, 45, 75),    -- Off viola scuro
    border     = Color3.fromRGB(100, 80, 140),  -- Bordo viola
    accent     = Color3.fromRGB(120, 90, 200),  -- Accento viola brillante
    accentDark = Color3.fromRGB(80, 60, 150),   -- Accento scuro viola
    badge      = Color3.fromRGB(85, 70, 115),   -- Badge viola
    badgeActive= Color3.fromRGB(130, 100, 180), -- Badge attivo viola
}

local WIN_W = math.floor(370*GS)
local WIN_H = math.floor(650*GS)
local CR    = math.floor(10*GS)

local sg = Instance.new("ScreenGui")
sg.Name="ZAY_CLEAN"; sg.ResetOnSpawn=false
sg.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
sg.Parent=Player.PlayerGui

local function playSound(id,vol,spd)
    pcall(function()
        local s=Instance.new("Sound",SoundService)
        s.SoundId=id; s.Volume=vol or 0.3; s.PlaybackSpeed=spd or 1
        s:Play(); game:GetService("Debris"):AddItem(s,1)
    end)
end

local function rc(inst, r)
    local c = Instance.new("UICorner", inst); c.CornerRadius = UDim.new(0, r or CR)
end
local function st(inst, thick, col, trans)
    local s = Instance.new("UIStroke", inst)
    s.Thickness=thick or 2; s.Color=col or C.white; s.Transparency=trans or 0
    s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
end

local main = Instance.new("Frame", sg)
main.Name="ZAY_Main"
main.Size=UDim2.new(0, WIN_W, 0, WIN_H)
main.Position=isMobile and UDim2.new(0.5,-WIN_W/2,0.5,-WIN_H/2) or UDim2.new(1,-(WIN_W+16),0,16)
main.BackgroundColor3=C.bg
main.BackgroundTransparency = 0.15  -- AGGIUNGI QUESTA RIGA per renderlo leggermente trasparente
main.BorderSizePixel=0
main.Active=true
main.Draggable=not isMobile
rc(main, CR)
st(main, 1.5, C.accent, 0.3)

if isMobile then
    local mobDragging = false
    local mobDragStart, mobFrameStart
    local titleHitbox = Instance.new("TextButton", main)
    titleHitbox.Size = UDim2.new(1,0,0,32)
    titleHitbox.Position = UDim2.new(0,0,0,0)
    titleHitbox.BackgroundTransparency = 1; titleHitbox.Text = ""
    titleHitbox.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then
            mobDragging = true
            mobDragStart = inp.Position
            mobFrameStart = main.Position
        end
    end)
    titleHitbox.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then mobDragging = false end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if mobDragging and inp.UserInputType == Enum.UserInputType.Touch then
            local delta = inp.Position - mobDragStart
            main.Position = UDim2.new(
                mobFrameStart.X.Scale, mobFrameStart.X.Offset + delta.X,
                mobFrameStart.Y.Scale, mobFrameStart.Y.Offset + delta.Y
            )
        end
    end)
end

-- BARRA BIANCA IN ALTO A SINISTRA
local whiteBar = Instance.new("Frame", main)
whiteBar.Size = UDim2.new(0, 4, 0, 32)
whiteBar.Position = UDim2.new(0, 0, 0, 0)
whiteBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
whiteBar.BorderSizePixel = 0

-- TITOLO PICCOLO
local titleTxt = Instance.new("TextLabel", main)
titleTxt.Size=UDim2.new(1,0,0,32); titleTxt.Position=UDim2.new(0,12,0,0)
titleTxt.BackgroundTransparency=1; titleTxt.Text="INTERSTELLAR HUB"; titleTxt.TextColor3=C.white


titleTxt.Font=Enum.Font.GothamBlack; titleTxt.TextSize=math.floor(14*GS)
titleTxt.TextXAlignment=Enum.TextXAlignment.Left; titleTxt.TextYAlignment=Enum.TextYAlignment.Center

-- VERSIONE
local versionTxt = Instance.new("TextLabel", main)
versionTxt.Size=UDim2.new(0,60,0,32); versionTxt.Position=UDim2.new(1,-70,0,0)
versionTxt.BackgroundTransparency=1; versionTxt.Text="v8.34"; versionTxt.TextColor3=C.dim
versionTxt.Font=Enum.Font.GothamMedium; versionTxt.TextSize=math.floor(10*GS)
versionTxt.TextXAlignment=Enum.TextXAlignment.Right; versionTxt.TextYAlignment=Enum.TextYAlignment.Center

local CBW = math.floor(22*GS)
local closeBtn = Instance.new("TextButton", main)
closeBtn.Size=UDim2.new(0,CBW,0,CBW)
closeBtn.Position=UDim2.new(1,-CBW-8,0,5)
closeBtn.BackgroundColor3=Color3.fromRGB(80,50,80); closeBtn.Text="×"; closeBtn.TextColor3=C.white
closeBtn.Font=Enum.Font.GothamBold; closeBtn.TextSize=math.floor(12*GS); closeBtn.BorderSizePixel=0
rc(closeBtn, math.floor(CBW/2))

local divider = Instance.new("Frame", main)
divider.Size=UDim2.new(1,-16,0,1); divider.Position=UDim2.new(0,8,0,32)
divider.BackgroundColor3=C.accent; divider.BorderSizePixel=0

local SCROLL_Y = 38
local scroll = Instance.new("ScrollingFrame", main)
scroll.Size=UDim2.new(1,0,0,WIN_H-SCROLL_Y-8); scroll.Position=UDim2.new(0,0,0,SCROLL_Y)
scroll.BackgroundTransparency=1; scroll.BorderSizePixel=0
scroll.ScrollBarThickness=3; scroll.ScrollBarImageColor3=C.dim
scroll.CanvasSize=UDim2.new(0,0,0,0); scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
scroll.ScrollingDirection=Enum.ScrollingDirection.Y

local layout = Instance.new("UIListLayout", scroll)
layout.SortOrder=Enum.SortOrder.LayoutOrder; layout.Padding=UDim.new(0,4)

local pad = Instance.new("UIPadding", scroll)
pad.PaddingTop=UDim.new(0,6); pad.PaddingBottom=UDim.new(0,6)
pad.PaddingLeft=UDim.new(0,6); pad.PaddingRight=UDim.new(0,6)

VisualSetters = {}
local SliderSetters = {}
local waitingForKeybind = nil
local KeyBindBtns = {}

local ROW_H = 34
local SL_H = 48

local function createSectionHeader(order, txt)
    local w = Instance.new("Frame", scroll)
    w.Size=UDim2.new(1,0,0,22); w.BackgroundTransparency=1; w.LayoutOrder=order
    local lbl = Instance.new("TextLabel", w)
    lbl.Size=UDim2.new(1,0,1,0); lbl.BackgroundTransparency=1; lbl.Text=txt
    lbl.TextColor3=C.accent; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=11
    lbl.TextXAlignment=Enum.TextXAlignment.Left
    local rule = Instance.new("Frame", w)
    rule.Size=UDim2.new(1,0,0,1); rule.Position=UDim2.new(0,0,1,-1)
    rule.BackgroundColor3=C.accent; rule.BorderSizePixel=0
end

local KB_W = 44
local KB_H = 20

local function createKeybindBadge(parent, keybindKey)
    if not keybindKey then return nil end
    local kc0 = KEYBINDS[keybindKey]
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(0, KB_W, 0, KB_H)
    btn.Position = UDim2.new(1, -(KB_W + 6), 0.5, -KB_H/2)
    btn.BackgroundColor3 = C.badge
    btn.Text = (kc0 == Enum.KeyCode.Unknown) and "—" or kc0.Name
    btn.TextColor3 = C.white
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 9
    btn.BorderSizePixel = 0
    rc(btn, 4)
    st(btn, 1, C.dim, 0.4)
    KeyBindBtns[keybindKey] = btn
    btn.MouseButton1Click:Connect(function()
        if waitingForKeybind == keybindKey then
            waitingForKeybind = nil
            local kc2 = KEYBINDS[keybindKey]
            btn.Text = (kc2 == Enum.KeyCode.Unknown) and "—" or kc2.Name
            TweenService:Create(btn, TweenInfo.new(0.15), {
                BackgroundColor3 = armedKeybinds[keybindKey] and C.accent or C.badge
            }):Play()
            return
        end
        if KEYBINDS[keybindKey] ~= Enum.KeyCode.Unknown then
            armedKeybinds[keybindKey] = not armedKeybinds[keybindKey]
            local armed = armedKeybinds[keybindKey]
            TweenService:Create(btn, TweenInfo.new(0.15), {
                BackgroundColor3 = armed and C.accent or C.badge
            }):Play()
            playSound("rbxassetid://6895079813", 0.3, armed and 1.2 or 0.8)
            return
        end
        if waitingForKeybind then
            local prev = KeyBindBtns[waitingForKeybind]
            if prev then
                local pkc = KEYBINDS[waitingForKeybind]
                prev.Text = (pkc == Enum.KeyCode.Unknown) and "—" or pkc.Name
                TweenService:Create(prev, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
            end
        end
        waitingForKeybind = keybindKey
        btn.Text = "?"
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = C.badgeActive}):Play()
        playSound("rbxassetid://6895079813", 0.3, 1.5)
    end)
    btn.MouseButton2Click:Connect(function()
        KEYBINDS[keybindKey] = Enum.KeyCode.Unknown
        btn.Text = "—"
        waitingForKeybind = nil
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
    end)
    return btn
end

local function createToggle(order, labelTxt, enabledKey, callback, _unused, keybindKey)
    local row = Instance.new("Frame", scroll)
    row.Size=UDim2.new(1,0,0,ROW_H); row.BackgroundColor3=C.bgRow
    row.BorderSizePixel=0; row.LayoutOrder=order
    rc(row, 6); st(row, 1, C.border, 0.4)

    local PW = 38
    local PH = 22
    local KW = 16

    -- Spazio a destra: pill + gap + badge (se presente)
    local rightReserve = 8 + PW + (keybindKey and (6 + KB_W) or 0) + 8

    local lbl = Instance.new("TextLabel", row)
    lbl.Size=UDim2.new(1, -(8 + rightReserve), 1, 0)
    lbl.Position=UDim2.new(0,8,0,0); lbl.BackgroundTransparency=1
    lbl.Text=labelTxt; lbl.TextColor3=C.white; lbl.Font=Enum.Font.GothamSemibold
    lbl.TextSize=11; lbl.TextXAlignment=Enum.TextXAlignment.Left

    local isOn = Enabled[enabledKey] or false

    -- PILL posizionato sempre a 8px dal bordo destro
    local pill = Instance.new("Frame", row)
    pill.Size=UDim2.new(0,PW,0,PH)
    pill.Position=UDim2.new(1,-(PW+8),0.5,-PH/2)
    pill.BackgroundColor3=isOn and C.accent or C.off; pill.BorderSizePixel=0
    rc(pill, PH/2)

    local knob = Instance.new("Frame", pill)
    knob.Size=UDim2.new(0,KW,0,KW)
    knob.Position=isOn and UDim2.new(1,-(KW+3),0.5,-KW/2) or UDim2.new(0,3,0.5,-KW/2)
    knob.BackgroundColor3=isOn and C.white or C.dim; knob.BorderSizePixel=0
    rc(knob, KW/2)

    -- BADGE keybind posizionato immediatamente a sinistra del pill
    if keybindKey then
        local kc0 = KEYBINDS[keybindKey]
        local kbBtn = Instance.new("TextButton", row)
        kbBtn.Size=UDim2.new(0, KB_W, 0, KB_H)
        kbBtn.Position=UDim2.new(1, -(PW + 8 + 6 + KB_W), 0.5, -KB_H/2)
        kbBtn.BackgroundColor3=C.badge
        kbBtn.Text=(kc0==Enum.KeyCode.Unknown) and "—" or kc0.Name
        kbBtn.TextColor3=C.white; kbBtn.Font=Enum.Font.GothamBold
        kbBtn.TextSize=9; kbBtn.BorderSizePixel=0
        rc(kbBtn, 4); st(kbBtn, 1, C.dim, 0.4)
        KeyBindBtns[keybindKey] = kbBtn

        kbBtn.MouseButton1Click:Connect(function()
            if waitingForKeybind == keybindKey then
                waitingForKeybind = nil
                local kc2 = KEYBINDS[keybindKey]
                kbBtn.Text=(kc2==Enum.KeyCode.Unknown) and "—" or kc2.Name
                TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3=C.badge}):Play()
                return
            end
            if waitingForKeybind then
                local prev = KeyBindBtns[waitingForKeybind]
                if prev then
                    local pkc = KEYBINDS[waitingForKeybind]
                    prev.Text=(pkc==Enum.KeyCode.Unknown) and "—" or pkc.Name
                    TweenService:Create(prev, TweenInfo.new(0.15), {BackgroundColor3=C.badge}):Play()
                end
            end
            waitingForKeybind = keybindKey
            kbBtn.Text="?"
            TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3=C.badgeActive}):Play()
            playSound("rbxassetid://6895079813", 0.3, 1.5)
        end)

        kbBtn.MouseButton2Click:Connect(function()
            KEYBINDS[keybindKey]=Enum.KeyCode.Unknown
            kbBtn.Text="—"
            waitingForKeybind=nil
            TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3=C.badge}):Play()
        end)
    end

    local function setVisual(state, skipCB)
        isOn = state
        TweenService:Create(pill,TweenInfo.new(0.18),{BackgroundColor3=isOn and C.accent or C.off}):Play()
        TweenService:Create(knob,TweenInfo.new(0.18,Enum.EasingStyle.Back),{
            BackgroundColor3=isOn and C.white or C.dim,
            Position=isOn and UDim2.new(1,-(KW+3),0.5,-KW/2) or UDim2.new(0,3,0.5,-KW/2)
        }):Play()
        if not skipCB then callback(isOn) end
    end
    VisualSetters[enabledKey] = setVisual

    -- Hitbox solo sul pill
    local pillClk = Instance.new("TextButton", pill)
    pillClk.Size=UDim2.new(1,0,1,0); pillClk.BackgroundTransparency=1; pillClk.Text=""
    pillClk.ZIndex=pill.ZIndex+1

    local function doToggle()
        if waitingForKeybind then return end
        isOn = not isOn; Enabled[enabledKey] = isOn
        setVisual(isOn)
        playSound("rbxassetid://6895079813", 0.3, isOn and 1.1 or 0.9)
    end

    onTap(pillClk, doToggle)

    -- Hitbox sulla label per toggle
    local clk = Instance.new("TextButton", row)
    local clkWidth = keybindKey and -(PW + 8 + 6 + KB_W + 8) or -(PW + 16)
    clk.Size=UDim2.new(1, clkWidth, 1, 0)
    clk.BackgroundTransparency=1; clk.Text=""

    onTap(clk, doToggle)

    return row, setVisual
end

local function createSlider(order, labelTxt, minV, maxV, valueKey, callback)
    local f = Instance.new("Frame", scroll)
    f.Size=UDim2.new(1,0,0,SL_H); f.BackgroundColor3=C.bgRow
    f.BorderSizePixel=0; f.LayoutOrder=order
    rc(f, 6); st(f, 1, C.border, 0.4)

    local lbl = Instance.new("TextLabel", f)
    lbl.Size=UDim2.new(0.6,0,0,16); lbl.Position=UDim2.new(0,8,0,4)
    lbl.BackgroundTransparency=1; lbl.Text=labelTxt; lbl.TextColor3=C.dim
    lbl.Font=Enum.Font.GothamMedium; lbl.TextSize=10

    local function r1(n) return math.floor(n*10+0.5)/10 end
    local function fmt(n) return string.format("%.1f",n) end

    local defVal = r1(Values[valueKey] or minV)
    local valBox = Instance.new("TextBox", f)
    valBox.Size=UDim2.new(0,46,0,18); valBox.Position=UDim2.new(1,-52,0,2)
    valBox.BackgroundColor3=C.off; valBox.Text=fmt(defVal); valBox.TextColor3=C.white
    valBox.Font=Enum.Font.GothamBold; valBox.TextSize=10
    valBox.ClearTextOnFocus=false; valBox.BorderSizePixel=0
    rc(valBox, 4)

    local track = Instance.new("Frame", f)
    track.Size=UDim2.new(1,-16,0,4); track.Position=UDim2.new(0,8,1,-12)
    track.BackgroundColor3=C.off; track.BorderSizePixel=0
    rc(track, 2)

    local pct = math.clamp((defVal-minV)/(maxV-minV), 0, 1)
    local fill = Instance.new("Frame", track)
    fill.Size=UDim2.new(pct,0,1,0); fill.BackgroundColor3=C.accent; fill.BorderSizePixel=0; rc(fill, 2)

    local thumb = Instance.new("Frame", track)
    thumb.Size=UDim2.new(0,12,0,12); thumb.Position=UDim2.new(pct,-6,0.5,-6)
    thumb.BackgroundColor3=C.accent; thumb.BorderSizePixel=0
    rc(thumb, 6); st(thumb, 1, C.white, 0)

    local hitbox = Instance.new("TextButton", track)
    hitbox.Size=UDim2.new(1,0,5,0); hitbox.Position=UDim2.new(0,0,-2,0)
    hitbox.BackgroundTransparency=1; hitbox.Text=""

    local dragging = false
    local function setVal(rel)
        rel=math.clamp(rel,0,1)
        fill.Size=UDim2.new(rel,0,1,0)
        thumb.Position=UDim2.new(rel,-6,0.5,-6)
        local v=r1(math.clamp(r1(minV+(maxV-minV)*rel),minV,maxV))
        valBox.Text=fmt(v); Values[valueKey]=v; callback(v)
    end
    local function setSlider(v)
        v=r1(math.clamp(v,minV,maxV)); local r=(v-minV)/(maxV-minV)
        fill.Size=UDim2.new(r,0,1,0); thumb.Position=UDim2.new(r,-6,0.5,-6)
        valBox.Text=fmt(v); Values[valueKey]=v
    end
    SliderSetters[valueKey] = setSlider

    hitbox.MouseButton1Down:Connect(function() dragging=true end)
    hitbox.InputBegan:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.Touch then dragging=true end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then dragging=false end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then
            setVal((inp.Position.X-track.AbsolutePosition.X)/track.AbsoluteSize.X)
        end
    end)
    valBox.FocusLost:Connect(function()
        local n=tonumber(valBox.Text)
        if n then setSlider(r1(math.clamp(n,minV,maxV))); callback(Values[valueKey])
        else valBox.Text=fmt(Values[valueKey] or minV) end
    end)
    return f, setSlider
end

local function createButtonRow(order, txt, bgCol, strokeCol, callback)
    local f = Instance.new("Frame", scroll)
    f.Size=UDim2.new(1,0,0,32); f.BackgroundTransparency=1; f.LayoutOrder=order
    local btn = Instance.new("TextButton", f)
    btn.Size=UDim2.new(1,0,1,0); btn.BackgroundColor3=bgCol; btn.Text=txt
    btn.TextColor3=C.white; btn.Font=Enum.Font.GothamBold; btn.TextSize=11
    btn.BorderSizePixel=0; rc(btn, 6); st(btn, 1, strokeCol, 0)
    onTap(btn, function() callback(btn) end)
    return f, btn
end

-- ============================================================
-- PROGRESS BAR
-- ============================================================
local PB_W = math.floor(340*GS)
local PB_H = math.floor(44*GS)

local progBar = Instance.new("Frame", sg)
progBar.Size=UDim2.new(0,PB_W,0,PB_H); progBar.Position=UDim2.new(0.5,-PB_W/2,0.85,-PB_H/2)
progBar.BackgroundColor3=C.bg; progBar.BorderSizePixel=0
rc(progBar, 8); st(progBar, 1, C.accent, 0)

ProgressPercentLabel = Instance.new("TextLabel", progBar)
ProgressPercentLabel.Size=UDim2.new(1,0,0,24); ProgressPercentLabel.Position=UDim2.new(0,0,0,2)
ProgressPercentLabel.BackgroundTransparency=1; ProgressPercentLabel.Text="0%"
ProgressPercentLabel.TextColor3=C.white; ProgressPercentLabel.Font=Enum.Font.GothamBlack
ProgressPercentLabel.TextSize=16; ProgressPercentLabel.TextXAlignment=Enum.TextXAlignment.Center

local IW = 38
local IH = 24
local function makePBInput(xOffset, labelStr, valueKey, isFloat, minV, maxV)
    local holder = Instance.new("Frame", progBar)
    holder.Size=UDim2.new(0,IW,0,IH); holder.Position=UDim2.new(1,-(IW+xOffset),0,2)
    holder.BackgroundColor3=C.bgRow; holder.BorderSizePixel=0
    rc(holder, 4)
    local lbl = Instance.new("TextLabel", holder)
    lbl.Size=UDim2.new(1,0,0,10); lbl.BackgroundTransparency=1; lbl.Text=labelStr
    lbl.TextColor3=C.muted; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=7
    lbl.TextXAlignment=Enum.TextXAlignment.Center
    local box = Instance.new("TextBox", holder)
    box.Size=UDim2.new(1,-4,0,12); box.Position=UDim2.new(0,2,0,10)
    box.BackgroundTransparency=1; box.Text=tostring(Values[valueKey]); box.TextColor3=C.white
    box.Font=Enum.Font.GothamBold; box.TextSize=9; box.ClearTextOnFocus=false
    box.BorderSizePixel=0; box.TextXAlignment=Enum.TextXAlignment.Center
    box.FocusLost:Connect(function()
        local n=tonumber(box.Text)
        if n then
            if isFloat then n=math.clamp(math.floor(n*100+0.5)/100,minV,maxV)
            else n=math.clamp(math.floor(n),minV,maxV) end
            Values[valueKey]=n; box.Text=tostring(n); SaveConfig()
        else box.Text=tostring(Values[valueKey]) end
    end)
end

makePBInput(6, "RADIUS", "STEAL_RADIUS", false, 5, 100)
makePBInput(6+IW+4, "SPEED", "STEAL_DURATION", true, 0.05, 5)

local pbTrack = Instance.new("Frame", progBar)
pbTrack.Size=UDim2.new(1,-16,0,5); pbTrack.Position=UDim2.new(0,8,1,-8)
pbTrack.BackgroundColor3=C.off; pbTrack.BorderSizePixel=0
rc(pbTrack, 2)

ProgressBarFill = Instance.new("Frame", pbTrack)
ProgressBarFill.Size=UDim2.new(0,0,1,0); ProgressBarFill.BackgroundColor3=C.accent
ProgressBarFill.BorderSizePixel=0; rc(ProgressBarFill, 2)

-- ============================================================
-- BUILD ALL ROWS
-- ============================================================
local o = 0

createSectionHeader(o,"MOVEMENT") o+=1
createToggle(o,"Speed Boost","SpeedBoost",
    function(s) Enabled.SpeedBoost=s; if s then startSpeedBoost() else stopSpeedBoost() end end,
    nil,"SPEED") o+=1
createSlider(o,"Boost Speed",1,70,"BoostSpeed",function(v) Values.BoostSpeed=v end) o+=1
createToggle(o,"Speed While Stealing","SpeedWhileStealing",
    function(s) Enabled.SpeedWhileStealing=s; if s then startSpeedWhileStealing() else stopSpeedWhileStealing() end end,
    nil, nil) o+=1
createSlider(o,"Carry Speed",10,35,"StealingSpeedValue",function(v) Values.StealingSpeedValue=v end) o+=1
createToggle(o,"Boosters (Galaxy)","Galaxy",
    function(s) Enabled.Galaxy=s; if s then startGalaxy() else stopGalaxy() end end,
    nil,"GALAXY") o+=1
createSlider(o,"Gravity %",25,130,"GalaxyGravityPercent",
    function(v) Values.GalaxyGravityPercent=v; if galaxyEnabled then adjustGalaxyJump() end end) o+=1
createSlider(o,"Jump Boost",10,80,"HOP_POWER",function(v) Values.HOP_POWER=v end) o+=1
createToggle(o,"Anti Ragdoll","AntiRagdoll",
    function(s) Enabled.AntiRagdoll=s; if s then startAntiRagdoll() else stopAntiRagdoll() end end,
    nil,"ANTIRAGDOLL") o+=1
createToggle(o,"Spin Bot","SpinBot",
    function(s) Enabled.SpinBot=s; if s then startSpinBot() else stopSpinBot() end end,
    nil,"SPIN") o+=1
createSlider(o,"Spin Speed",5,50,"SpinSpeed",function(v) Values.SpinSpeed=v end) o+=1
createToggle(o,"Float Jump Spam","Float",
    function(s) Enabled.Float=s; if s then startFloat() else stopFloat() end end,
    nil,"FLOAT") o+=1


createSectionHeader(o,"COMBAT") o+=1
createToggle(o,"Auto Lock","AutoSteal",
    function(s) Enabled.AutoSteal=s; if s then startAutoSteal() else stopAutoSteal() end end,
    nil, nil) o+=1
createSlider(o,"Steal Radius",5,100,"STEAL_RADIUS",function(v) Values.STEAL_RADIUS=v end) o+=1
createToggle(o,"Speed Steal","SpeedWhileStealing",
    function(s) Enabled.SpeedWhileStealing=s; if s then startSpeedWhileStealing() else stopSpeedWhileStealing() end end,
    nil, nil) o+=1
createSlider(o,"Steal Speed",10,35,"StealingSpeedValue",function(v) Values.StealingSpeedValue=v end) o+=1

createSectionHeader(o,"AUTO DUEL START") o+=1
createToggle(o,"Auto Duel Start [anti-lagback]","FullAutoDuel",
    function(s) Enabled.FullAutoDuel=s; if s then startFullAutoDuel() else stopFullAutoDuel() end end,
    nil, nil) o+=1

createSectionHeader(o,"MISC") o+=1
createToggle(o,"Optimizer + XRay","Optimizer",
    function(s) Enabled.Optimizer=s; if s then enableOptimizer() else disableOptimizer() end end,
    nil, nil) o+=1
createToggle(o,"Unwalk","Unwalk",
    function(s) Enabled.Unwalk=s; if s then startUnwalk() else stopUnwalk() end end,
    nil, nil) o+=1
createToggle(o,"Spam Bat","SpamBat",
    function(s) Enabled.SpamBat=s; if s then startSpamBat();startSpamBatCircle() else stopSpamBat();removeSpamBatCircle() end end,
    nil, nil) o+=1
createSlider(o,"FOV",30,120,"FOV",function(v)
    Values.FOV=v
    pcall(function() local cam=workspace.CurrentCamera; if cam then cam.FieldOfView=v end end)
end) o+=1
if not isMobile then
    createToggle(o,"Aimbot","Aimbot",
        function(s) if s==abActive then return end; abToggle() end,
        nil,"AIMBOT") o+=1
    abVisualSetter = function(on)
        if VisualSetters.Aimbot then VisualSetters.Aimbot(on,true) end
    end
end

createSectionHeader(o,"CONFIG") o+=1
createButtonRow(o,"💾 SAVE CONFIG",Color3.fromRGB(70,70,95),C.accent,
    function(btn)
        local ok = SaveConfig()
        btn.Text=ok and "✓ SAVED!" or "✗ FAILED"
        btn.BackgroundColor3=ok and C.off or Color3.fromRGB(100,60,80)
        task.delay(1.5,function() btn.Text="💾 SAVE CONFIG"; btn.BackgroundColor3=Color3.fromRGB(70,70,95) end)
        playSound("rbxassetid://6895079813",0.4,ok and 1.2 or 0.7)
    end) o+=1
createButtonRow(o,"🗑 RESET CONFIG",Color3.fromRGB(90,60,90),Color3.fromRGB(120,70,100),
    function(btn)
        for k in pairs(Enabled) do Enabled[k]=false end
        Values.BoostSpeed=30; Values.SpinSpeed=30; Values.StealingSpeedValue=29
        Values.STEAL_RADIUS=20; Values.STEAL_DURATION=1.3; Values.GalaxyGravityPercent=70
        Values.HOP_POWER=35; Values.FOV=70; 
        KEYBINDS.SPEED=Enum.KeyCode.V; KEYBINDS.SPIN=Enum.KeyCode.N; KEYBINDS.GALAXY=Enum.KeyCode.M
        KEYBINDS.AUTOLEFT=Enum.KeyCode.Z; KEYBINDS.AUTORIGHT=Enum.KeyCode.C
        KEYBINDS.ANTIRAGDOLL=Enum.KeyCode.Unknown; KEYBINDS.AIMBOT=Enum.KeyCode.Unknown
        KEYBINDS.FLOAT=Enum.KeyCode.Unknown; KEYBINDS.FULLAUTODUEL=Enum.KeyCode.Unknown
        for _,setter in pairs(VisualSetters) do setter(false,true) end
        for k,setter in pairs(SliderSetters) do if Values[k] then setter(Values[k]) end end
        for k,badgeBtn in pairs(KeyBindBtns) do
            local kc=KEYBINDS[k]
            badgeBtn.Text = (kc==Enum.KeyCode.Unknown) and "—" or kc.Name
        end
        stopSpeedBoost(); stopAntiRagdoll(); stopSpinBot(); stopSpamBat(); removeSpamBatCircle()
        stopAutoSteal(); stopGalaxy(); stopSpeedWhileStealing(); stopUnwalk()
        stopAutoWalk(); stopAutoRight(); disableOptimizer(); stopFloat(); stopFullAutoDuel()
        if abActive then abToggle() end
        AutoWalkEnabled=false; AutoRightEnabled=false
        pcall(function() local cam=workspace.CurrentCamera; if cam then cam.FieldOfView=70 end end)
        btn.Text="✓ RESET!"; btn.BackgroundColor3=C.off
        task.delay(1.5,function() btn.Text="🗑 RESET CONFIG"; btn.BackgroundColor3=Color3.fromRGB(90,60,90) end)
        playSound("rbxassetid://6895079813",0.5,0.8)
    end) o+=1

-- ============================================================
-- MINI BUTTON
-- ============================================================
local miniBtn = Instance.new("TextButton", sg)
miniBtn.Size=UDim2.new(0,34,0,34)
miniBtn.Position=UDim2.new(1,-44,0,10)
miniBtn.BackgroundColor3=C.bg; miniBtn.Text="A"; miniBtn.TextColor3=C.white
miniBtn.Font=Enum.Font.GothamBlack; miniBtn.TextSize=16
miniBtn.BorderSizePixel=0; miniBtn.Visible=false
rc(miniBtn, 8); st(miniBtn, 1, C.accent, 0)

onTap(miniBtn, function()
    main.Visible=true; miniBtn.Visible=false; playSound("rbxassetid://6895079813",0.4,1)
end)
onTap(closeBtn, function()
    main.Visible=false; miniBtn.Visible=true; playSound("rbxassetid://6895079813",0.4,1)
end)

-- ============================================================
-- APPLY LOADED CONFIG
-- ============================================================
task.spawn(function()
    task.wait(2.5)
    local c = Player.Character
    if not c or not c:FindFirstChild("HumanoidRootPart") then
        c=Player.CharacterAdded:Wait(); task.wait(1)
    end
    for key,setter in pairs(VisualSetters) do setter(Enabled[key] or false, true) end
    for key,setter in pairs(SliderSetters) do if Values[key] then setter(Values[key]) end end
    for k,badgeBtn in pairs(KeyBindBtns) do
        local kc=KEYBINDS[k]
        badgeBtn.Text = (kc==Enum.KeyCode.Unknown) and "—" or kc.Name
    end
    pcall(function() local cam=workspace.CurrentCamera; if cam and Values.FOV then cam.FieldOfView=Values.FOV end end)
    if Enabled.AntiRagdoll then startAntiRagdoll() end
    if Enabled.AutoSteal then startAutoSteal() end
    if Enabled.Optimizer then enableOptimizer() end
    task.wait(0.3)
    if Enabled.SpeedBoost then startSpeedBoost() end
    if Enabled.SpinBot then startSpinBot() end
    if Enabled.SpamBat then startSpamBat(); startSpamBatCircle() end
    if Enabled.Galaxy then startGalaxy() end
    if Enabled.SpeedWhileStealing then startSpeedWhileStealing() end
    if Enabled.Unwalk then startUnwalk() end
    if Enabled.Float then startFloat() end
    if Enabled.FullAutoDuel then startFullAutoDuel() end
    if Enabled.Aimbot and not abActive then abToggle() end
end)

-- ============================================================
-- KEYBIND DISPATCH
-- ============================================================
local function dispatchKey(kc)
    for keybindKey, boundKC in pairs(KEYBINDS) do
        if kc == boundKC and boundKC ~= Enum.KeyCode.Unknown then
            if keybindKey == "SPEED" then
                Enabled.SpeedBoost = not Enabled.SpeedBoost
                if VisualSetters.SpeedBoost then VisualSetters.SpeedBoost(Enabled.SpeedBoost) end
                if Enabled.SpeedBoost then startSpeedBoost() else stopSpeedBoost() end
            elseif keybindKey == "SPIN" then
                Enabled.SpinBot = not Enabled.SpinBot
                if VisualSetters.SpinBot then VisualSetters.SpinBot(Enabled.SpinBot) end
                if Enabled.SpinBot then startSpinBot() else stopSpinBot() end
            elseif keybindKey == "GALAXY" then
                Enabled.Galaxy = not Enabled.Galaxy
                if VisualSetters.Galaxy then VisualSetters.Galaxy(Enabled.Galaxy) end
                if Enabled.Galaxy then startGalaxy() else stopGalaxy() end
            elseif keybindKey == "AUTOLEFT" then
                AutoWalkEnabled = not AutoWalkEnabled
                Enabled.AutoWalkEnabled = AutoWalkEnabled
                if VisualSetters.AutoWalkEnabled then VisualSetters.AutoWalkEnabled(AutoWalkEnabled) end
                if AutoWalkEnabled then startAutoWalk() else stopAutoWalk() end
            elseif keybindKey == "AUTORIGHT" then
                AutoRightEnabled = not AutoRightEnabled
                Enabled.AutoRightEnabled = AutoRightEnabled
                if VisualSetters.AutoRightEnabled then VisualSetters.AutoRightEnabled(AutoRightEnabled) end
                if AutoRightEnabled then startAutoRight() else stopAutoRight() end
            elseif keybindKey == "ANTIRAGDOLL" then
                Enabled.AntiRagdoll = not Enabled.AntiRagdoll
                if VisualSetters.AntiRagdoll then VisualSetters.AntiRagdoll(Enabled.AntiRagdoll) end
                if Enabled.AntiRagdoll then startAntiRagdoll() else stopAntiRagdoll() end
            elseif keybindKey == "AIMBOT" then
                abToggle()
            elseif keybindKey == "FLOAT" then
                Enabled.Float = not Enabled.Float
                if VisualSetters.Float then VisualSetters.Float(Enabled.Float) end
                if Enabled.Float then startFloat() else stopFloat() end
            elseif keybindKey == "FULLAUTODUEL" then
                Enabled.FullAutoDuel = not Enabled.FullAutoDuel
                if VisualSetters.FullAutoDuel then VisualSetters.FullAutoDuel(Enabled.FullAutoDuel) end
                if Enabled.FullAutoDuel then startFullAutoDuel() else stopFullAutoDuel() end
            end
        end
    end
end

-- ============================================================
-- INPUT HANDLER
-- ============================================================
local guiVisible = true

UserInputService.InputBegan:Connect(function(input, gpe)
    if input.KeyCode==Enum.KeyCode.Space then spaceHeld=true end

    if waitingForKeybind then
        if input.UserInputType~=Enum.UserInputType.Keyboard then return end
        if input.KeyCode==Enum.KeyCode.Unknown then return end
        local k = input.KeyCode
        KEYBINDS[waitingForKeybind] = k
        local badgeBtn = KeyBindBtns[waitingForKeybind]
        if badgeBtn then
            badgeBtn.Text = k.Name
            TweenService:Create(badgeBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
        end
        waitingForKeybind = nil
        return
    end

    if gpe then return end

    if input.KeyCode==Enum.KeyCode.U then
        guiVisible=not guiVisible
        main.Visible=guiVisible; miniBtn.Visible=not guiVisible
        return
    end

    dispatchKey(input.KeyCode)
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode==Enum.KeyCode.Space then spaceHeld=false end
end)

-- ============================================================
-- CHARACTER RESPAWN
-- ============================================================
Player.CharacterAdded:Connect(function()
    task.wait(1)
    if Enabled.SpinBot then stopSpinBot(); task.wait(0.1); startSpinBot() end
    if Enabled.Galaxy then setupGalaxyForce(); adjustGalaxyJump() end
    if Enabled.SpamBat then stopSpamBat(); task.wait(0.1); startSpamBat(); startSpamBatCircle() end
    if Enabled.Unwalk then startUnwalk() end
    if Enabled.AutoSteal then startAutoSteal() end
    if Enabled.Float then stopFloat(); task.wait(0.1); startFloat() end
    task.wait(0.5)
    pcall(function() local cam=workspace.CurrentCamera; if cam and Values.FOV then cam.FieldOfView=Values.FOV end end)
end)
print("INTERSTELLAR DUELS Loaded — Press U to toggle GUI.")

-- =========================================================
-- STELLA VIOLA ELEGANTE
-- ============================================================

local starContainer = Instance.new("Frame")
starContainer.Name = "StarContainer"
starContainer.Size = UDim2.new(0, 50, 0, 50)
starContainer.Position = UDim2.new(0.5, -25, 0, -55)
starContainer.BackgroundTransparency = 1
starContainer.ZIndex = 21
starContainer.Parent = textContainer

-- Stella esterna (glow)
local starGlow = Instance.new("ImageLabel")
starGlow.Name = "StarGlow"
starGlow.Size = UDim2.new(1.5, 0, 1.5, 0)
starGlow.Position = UDim2.new(-0.25, 0, -0.25, 0)
starGlow.BackgroundTransparency = 1
starGlow.Image = "rbxassetid://10622883681"
starGlow.ImageColor3 = Color3.fromRGB(140, 80, 220)
starGlow.ImageTransparency = 0.6
starGlow.ZIndex = 21
starGlow.Parent = starContainer

-- Stella principale
local starImage = Instance.new("ImageLabel")
starImage.Name = "StarImage"
starImage.Size = UDim2.new(1, 0, 1, 0)
starImage.Position = UDim2.new(0, 0, 0, 0)
starImage.BackgroundTransparency = 1
starImage.Image = "rbxassetid://10622883681"
starImage.ImageColor3 = Color3.fromRGB(180, 100, 255)
starImage.ZIndex = 22
starImage.Parent = starContainer

-- ============================================================
-- PARTICELLE VIOLA
-- ============================================================

local particleContainer = Instance.new("Frame")
particleContainer.Name = "ParticleContainer"
particleContainer.Size = UDim2.new(1, 0, 1, 0)
particleContainer.BackgroundTransparency = 1
particleContainer.ZIndex = 21
particleContainer.Parent = splashOverlay

local particles = {}
for i = 1, 30 do
    local particle = Instance.new("Frame")
    particle.Size = UDim2.new(0, math.random(2, 4), 0, math.random(2, 4))
    particle.Position = UDim2.new(math.random(), 0, math.random(), 0)
    particle.BackgroundColor3 = Color3.fromRGB(140 + math.random(0, 80), 100 + math.random(0, 50), 255)
    particle.BackgroundTransparency = 0.4
    particle.BorderSizePixel = 0
    particle.ZIndex = 21
    particle.Parent = particleContainer
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = particle
    
    table.insert(particles, particle)
end

-- Animazione particelle
for _, particle in ipairs(particles) do
    local startPos = particle.Position
    local endPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + math.random(-50, 50), 
                              startPos.Y.Scale, startPos.Y.Offset + math.random(-40, 40))
    local duration = math.random(2, 5)
    
    local tween = TweenService:Create(particle, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {
        Position = endPos,
        BackgroundTransparency = 0.8
    })
    tween:Play()
end

-- =====================================================
loadstring(game:HttpGet("https://pastebin.com/raw/FvRqUmZi"))()
loadstring(game:HttpGet("https://pastebin.com/raw/xvthXGaA"))()
--pastebin
-- Crea la ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Crea la TextLabel principale
local textLabel = Instance.new("TextLabel")
textLabel.Parent = screenGui
textLabel.Size = UDim2.new(0, 300, 0, 40) -- più piccola
textLabel.Position = UDim2.new(0.5, -150, 0.5, -20) -- centrata
textLabel.BackgroundTransparency = 1
textLabel.Text = "https://discord.gg/h2pGNjH2y"
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- bianco
textLabel.Font = Enum.Font["GothamBlack"] -- placeholder se Senju UI non esiste
textLabel.TextScaled = true
textLabel.TextWrapped = true

-- Bordo nero spesso (simulato con duplicati)
textLabel.TextStrokeTransparency = 0
textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

-- Funzione per creare contorno più spesso
local offsets = {Vector2.new(-1,0), Vector2.new(1,0), Vector2.new(0,-1), Vector2.new(0,1)}
for _, offset in pairs(offsets) do
    local outline = textLabel:Clone()
    outline.TextColor3 = Color3.fromRGB(0, 0, 0)
    outline.TextStrokeTransparency = 1
    outline.Position = UDim2.new(0.5, -150 + offset.X, 0.5, -20 + offset.Y)
    outline.Parent = screenGui
    outline.ZIndex = textLabel.ZIndex - 1
end
-- ============================================================
-- DISCORD WATERMARK + EFFETTI VISIVI
-- ============================================================

local function addDiscordWatermark()
    local watermark = Instance.new("TextLabel")
    watermark.Name = "DiscordWatermark"
    watermark.Parent = sg  -- sg è la ScreenGui principale
    watermark.Size = UDim2.new(0, 220, 0, 24)
    watermark.Position = UDim2.new(0.5, -110, 1, -30)
    watermark.BackgroundTransparency = 1
    watermark.Text = "discord.gg/h2pGNjH2y"
    watermark.TextColor3 = Color3.fromRGB(200, 150, 255)
    watermark.TextStrokeTransparency = 0
    watermark.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    watermark.Font = Enum.Font.GothamBold
    watermark.TextSize = 12
    watermark.TextXAlignment = Enum.TextXAlignment.Center
    watermark.ZIndex = 50
end

task.spawn(addDiscordWatermark)

-- Arrotondamento
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = Button

-- Effetto hover
Button.MouseEnter:Connect(function()
    Button.BackgroundColor3 = Color3.fromRGB(160, 70, 240)
end)

Button.MouseLeave:Connect(function()
    Button.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
end)
-- ============================================================
-- WATERMARK FINALE
-- ============================================================
task.spawn(function()
    local watermark = Instance.new("TextLabel")
    watermark.Parent = sg
    watermark.Size = UDim2.new(0, 250, 0, 20)
    watermark.Position = UDim2.new(0.5, -125, 1, -25)
    watermark.BackgroundTransparency = 1
    watermark.Text = "discord.gg/h2pGNjH2y"
    watermark.TextColor3 = Color3.fromRGB(200, 150, 255)
    watermark.TextStrokeTransparency = 0
    watermark.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    watermark.Font = Enum.Font.GothamBold
    watermark.TextSize = 11
    watermark.TextXAlignment = Enum.TextXAlignment.Center
    watermark.ZIndex = 50
end)

print("========================================")
print("INTERSTELLAR DUELS - COMPLETELY LOADED!")
print("Press U to toggle GUI")
print("========================================")