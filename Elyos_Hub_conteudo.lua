local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

local Window = Fluent:CreateWindow({
    Title = "Elyos Hub (PREMIUM 👑)" .. Fluent.Version,
    SubTitle = "by elyos",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl
})

local Tabs = {
    Main = Window:AddTab({ Title = "Main", Icon = "" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })
}

local ToggleGui = Instance.new("ScreenGui")
local Toggle = Instance.new("TextButton")
local UICorner = Instance.new("UICorner")
-- Only keeping the button and removing all other UI elements
    Fluent:Notify({
        Title = "Notification",
        Content = "The script has been loaded.",
        Duration = 8
    })

Tabs.Main:AddParagraph({
        Title = "How To Use :",
        Content = "Enable/Disable UI (LeftControl)\nE: You go faster. If you hold down MB2 you go 2x faster.\nMB3: Hold MB3 for super jump\nX: Teleport to nearest player (use with shift lock for go to player)\nZ: Throw players to void\nH: Enable/Disable WallCombo anywhere\nC: inf abilitie (target player version, use with shift lock)\nT: inf abilitie (stay last coordinate, use with shift lock)\nL: invisible\nN: Fast Punchs (use with M)\nM: inf dash,always block,longer ultimate,instant ultimate,no combat time,no stun,multi use cutscenes\nK: Op Wall Combo\nJ: Server Lag"
    })

    -- Only keeping this single button
    Tabs.Main:AddButton({
        Title = "Main",
        Description = "Ultimate Battlegrounds Script",
        Callback = function()
            Window:Dialog({
                Title = "UBG Script",
                Content = "Contine?",
                Buttons = {
                    {
                        Title = "Confirm",
                        Callback = function()
                            print("Confirmed the script.")
                    -- 🥷ELYOS HUB🥷
-- Bildirim 🩸
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "Information",
    Text = "Script loaded!",
    Duration = 3
})
-- SHOW KEYBINDS 🩸
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Önce eski GUI'yi temizle
if playerGui:FindFirstChild("PowerIndicators") then
    playerGui.PowerIndicators:Destroy()
    wait(0.1)
end

-- Ana GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PowerIndicators"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Yazı stilleri - SOL ÜST KÖŞE
local TEXT_STYLE = {
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.new(0, 20, 0, 50)
}

-- Güç bilgileri
local powers = {
    M = {text = "🔴 MULTI-POWER", yOffset = 0},
    N = {text = "🔵 RAPID-HITS", yOffset = 25},
    Z = {text = "🟢 SUPER-PUNCH", yOffset = 50},
    L = {text = "🟡 INVISIBLE", yOffset = 75},
    K = {text = "🟣 OP WALL COMBO", yOffset = 100},
    J = {text = "⚫ SERVER LAG", yOffset = 125}
}

-- Aktif güçler tablosu
local activePowers = {}
local textLabels = {}

-- Yazı label'larını oluştur
for key, power in pairs(powers) do
    activePowers[key] = false

    local textLabel = Instance.new("TextLabel")
    textLabel.Name = key.."Label"
    textLabel.Text = power.text
    textLabel.Visible = false
    textLabel.Size = UDim2.new(0, 250, 0, 22)
    textLabel.Position = UDim2.new(0, 20, 0, 50 + power.yOffset)
    textLabel.ZIndex = 100

    for prop, value in pairs(TEXT_STYLE) do
        textLabel[prop] = value
    end

    -- Gradient efekti
    local uigradient = Instance.new("UIGradient")
    uigradient.Rotation = 90
    uigradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 200, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 150, 255))
    })
    uigradient.Parent = textLabel

    -- Stroke efekti
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(0, 0, 0)
    stroke.Thickness = 1.5
    stroke.Parent = textLabel

    textLabel.Parent = screenGui
    textLabels[key] = textLabel
end

-- Güç durumunu değiştirme fonksiyonu
local function togglePower(key)
    if not textLabels[key] then return end

    activePowers[key] = not activePowers[key]
    local label = textLabels[key]

    if activePowers[key] then
        label.Visible = true
        label.TextTransparency = 1
        label.Position = UDim2.new(0, 10, 0, 50 + powers[key].yOffset)

        -- Açılış animasyonu
        local tween1 = TweenService:Create(label, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            TextTransparency = 0,
            Position = UDim2.new(0, 20, 0, 50 + powers[key].yOffset)
        })
        tween1:Play()

    else
        -- Kapanış animasyonu
        local tween2 = TweenService:Create(label, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            TextTransparency = 1,
            Position = UDim2.new(0, 10, 0, 50 + powers[key].yOffset)
        })
        tween2:Play()

        task.delay(0.2, function()
            if label then
                label.Visible = false
            end
        end)
    end
end

-- TUŞ DİNLEYİCİSİ
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    local keyMap = {
        [Enum.KeyCode.M] = "M",
        [Enum.KeyCode.N] = "N", 
        [Enum.KeyCode.Z] = "Z",
        [Enum.KeyCode.L] = "L",
        [Enum.KeyCode.K] = "K",
        [Enum.KeyCode.J] = "J"
    }

    local key = keyMap[input.KeyCode]
    if key then
        togglePower(key)
        print("🎯 " .. key .. " tuşu çalıştı: " .. powers[key].text)
    end
end)

-- Başlangıç mesajı
print(" ")
print("🎮 GÜÇ GÖSTERGELERİ AKTİF!")
print("📍 Konum: SOL ÜST KÖŞE")
print("📌 Tuşlar: M, N, Z, L, K, J")
print(" ")

-- Karakter değişiminde koru
player.CharacterAdded:Connect(function()
    task.wait(1)
    for key, isActive in pairs(activePowers) do
        if isActive and textLabels[key] then
            textLabels[key].Visible = true
            textLabels[key].TextTransparency = 0
            textLabels[key].Position = UDim2.new(0, 20, 0, 50 + powers[key].yOffset)
        end
    end
end)

-- İlk yükleme için (DÜZELTİLMİŞ)
if player.Character then
    task.wait(1)
    for key, isActive in pairs(activePowers) do
        if isActive and textLabels[key] then
            textLabels[key].Visible = true
            textLabels[key].TextTransparency = 0
            textLabels[key].Position = UDim2.new(0, 20, 0, 50 + powers[key].yOffset)
        end
    end
end

print("🚀 SİSTEM HAZIR! K tuşunu deneyin!")
game:GetService("Players").LocalPlayer.PlayerGui.Quests:Destroy()
game:GetService("Players").LocalPlayer.PlayerGui.Shop:Destroy()
-- MULTI-POWER ICIN SPEED 🩸
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Ayarlar
local TP_WALK_SPEED = 5
local NORMAL_WALK_SPEED = 16
local tpWalkEnabled = false

-- Karakter değiştiğinde ayarları uygula
local function setupCharacter(newCharacter)
	character = newCharacter
	humanoid = newCharacter:WaitForChild("Humanoid")
	rootPart = newCharacter:WaitForChild("HumanoidRootPart")
	humanoid.WalkSpeed = NORMAL_WALK_SPEED
end

-- Başlangıç ayarları
setupCharacter(character)
player.CharacterAdded:Connect(setupCharacter)

-- TPWalk hareketi
RunService.Heartbeat:Connect(function()
	if tpWalkEnabled and humanoid.MoveDirection.Magnitude > 0 then
		local moveDirection = humanoid.MoveDirection
		rootPart.CFrame = rootPart.CFrame + (moveDirection * (TP_WALK_SPEED / 20))
	end
end)

-- M tuşuna basınca aktif/pasif yap
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.M then
		tpWalkEnabled = not tpWalkEnabled
		if tpWalkEnabled then
			humanoid.WalkSpeed = 0
		else
			humanoid.WalkSpeed = NORMAL_WALK_SPEED
		end
	end
end)
-- MULTI-POWER 🩸
local player = game.Players.LocalPlayer
local userInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local toggle = false

-- Bildirim fonksiyonu
local function sendNotification(title, message)
    game.StarterGui:SetCore("SendNotification", {
        Title = title,
        Text = message,
        Duration = 3,
    })
end

-- Blok spam için değişken
local blockSpamConnection = nil

userInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.M then
        toggle = not toggle

        if toggle then
            -- COOLDOWN KAPATMA 🩸
            game.ReplicatedStorage.Settings.Cooldowns.Dash.Value = 0
            game.ReplicatedStorage.Settings.Cooldowns.Evasive.Value = 0
            game.ReplicatedStorage.Settings.Cooldowns.WallCombo.Value = 0

            -- HIZ AYARLARI 🚀
            game.ReplicatedStorage.Settings.Multipliers.UltimateTimer.Value = 1000000000000
            game.ReplicatedStorage.Settings.Multipliers.UltimateDamage.Value = 1000000000000

            -- TOGGLE AYARLARI ⚡
            game.ReplicatedStorage.Settings.Toggles.DisableCombatTimer.Value = true
            game.ReplicatedStorage.Settings.Toggles.DisableHitStun.Value = true
            game.ReplicatedStorage.Settings.Toggles.Endless.Value = true
            game.ReplicatedStorage.Settings.Toggles.InstantTransformation.Value = true
            game.ReplicatedStorage.Settings.Toggles.MultiUseCutscenes.Value = true
            game.ReplicatedStorage.Settings.Toggles.NoJumpFatigue.Value = true
            game.ReplicatedStorage.Settings.Toggles.NoStunOnMiss.Value = true
            game.ReplicatedStorage.Settings.Toggles.NoSlowdowns.Value = true
            game.ReplicatedStorage.Settings.Toggles.KickOnDeath.Value = true

            -- INFINITE BLOCK 🛡️
            local args = {
                true
             }
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Block"):FireServer(unpack(args))

-- Optimize edilmiş block kontrolü
game:GetService("RunService").Heartbeat:Connect(function()
    if blockActive then
        local now = tick()
        if now - lastBlockTime >= 0.1 then  -- Saniyede 10 kez tetikleme (optimize)
            BlockEvent:FireServer(true)
            lastBlockTime = now
        end
    end
end)

            sendNotification("🩸Multi-Power Active🩸", "")
        else
            -- DEFAULT AYARLARA DÖN ➰
            game.ReplicatedStorage.Settings.Cooldowns.Dash.Value = 100
            game.ReplicatedStorage.Settings.Cooldowns.Evasive.Value = 100
            game.ReplicatedStorage.Settings.Cooldowns.WallCombo.Value = 0

            game.ReplicatedStorage.Settings.Multipliers.UltimateTimer.Value = 100
            game.ReplicatedStorage.Settings.Multipliers.UltimateDamage.Value = 100

            game.ReplicatedStorage.Settings.Toggles.DisableCombatTimer.Value = false
            game.ReplicatedStorage.Settings.Toggles.DisableHitStun.Value = false
            game.ReplicatedStorage.Settings.Toggles.Endless.Value = false
            game.ReplicatedStorage.Settings.Toggles.InstantTransformation.Value = false
            game.ReplicatedStorage.Settings.Toggles.NoJumpFatigue.Value = false
            game.ReplicatedStorage.Settings.Toggles.NoStunOnMiss.Value = false
            game.ReplicatedStorage.Settings.Toggles.NoSlowdowns.Value = false
            game.ReplicatedStorage.Settings.Toggles.KickOnDeath.Value = false

            local args = {
                false
             }
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Block"):FireServer(unpack(args))

            -- BLOCK SPAM DURDUR
            if blockSpamConnection then
                blockSpamConnection:Disconnect()
                blockSpamConnection = nil
            end

            sendNotification("❌Multi-Power Deactive❌", "")
        end
    end
end)
-- N ILE RAPID-HITS 🩸
local player = game:GetService("Players").LocalPlayer
local rapidEnabled = false

local function toggleRapid()
    rapidEnabled = not rapidEnabled

    if rapidEnabled then
        game.ReplicatedStorage.Settings.Cooldowns.Melee.Value = 0
        game.ReplicatedStorage.Settings.Multipliers.MeleeSpeed.Value = 1000
        game.ReplicatedStorage.Settings.Multipliers.RagdollTimer.Value = 0
        game.StarterGui:SetCore("SendNotification", {
            Title = "🩸Rapid-Hits Active!🩸",
            Text = "",
            Duration = 2
        })
    else
        game.ReplicatedStorage.Settings.Cooldowns.Melee.Value = 100
        game.ReplicatedStorage.Settings.Multipliers.MeleeSpeed.Value = 100
        game.ReplicatedStorage.Settings.Multipliers.RagdollTimer.Value = 100
        game.StarterGui:SetCore("SendNotification", {
            Title = "❌Rapid-Hits Deactive!❌",
            Text = "",
            Duration = 2
        })
    end
end

game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.N and not gameProcessed then
        toggleRapid()
    end
end)
-- X ILE TELEPORT 🩸
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

-- UI Setup
local notification = Instance.new("ScreenGui")
notification.Name = "TeleportNotification"
notification.Parent = player:WaitForChild("PlayerGui")

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(0, 250, 0, 60)
textLabel.Position = UDim2.new(0.5, -125, 0.1, 0)
textLabel.BackgroundTransparency = 0.7
textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
textLabel.TextColor3 = Color3.new(1, 1, 1)
textLabel.Font = Enum.Font.SourceSansBold
textLabel.TextSize = 18
textLabel.Visible = false
textLabel.Parent = notification

-- Durum Değişkenleri
local isFollowing = false
local connection = nil
local lastTarget = nil
local debounce = false
local isDead = false

-- Karakter Yeniden Doğduğunda
player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
    root = char:WaitForChild("HumanoidRootPart")
    isDead = false

    humanoid.Died:Connect(function()
        isDead = true
    end)

    if isFollowing then
        startFollowing()
    else
        humanoid.AutoRotate = true
    end
end)

-- En Yakın Oyuncuyu Bul (Optimize Edilmiş)
local function getClosestPlayer(maxDistance)
    local myPosition = isDead and player:GetNetworkedProperty("LastDeathPosition") or (root and root.Position)
    if not myPosition then return nil end

    local shortestDist = maxDistance or math.huge
    local closestPlayer = nil

    for _, other in pairs(Players:GetPlayers()) do
        if other ~= player and other.Character then
            local targetHRP = other.Character:FindFirstChild("HumanoidRootPart")
            local targetHum = other.Character:FindFirstChild("Humanoid")

            if targetHRP and targetHum and targetHum.Health > 0 then
                local dist = (targetHRP.Position - myPosition).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    closestPlayer = other
                end
            end
        end
    end
    return closestPlayer
end

-- ANINDA TELEPORT FONKSİYONU
local function instantTeleport()
    if not lastTarget or not lastTarget.Character then return end

    local targetRoot = lastTarget.Character:FindFirstChild("HumanoidRootPart")
    if not targetRoot or not root then return end

    -- Hedefin arkasına ışınlanma pozisyonu
    local backVector = -targetRoot.CFrame.LookVector * 3
    local targetPos = targetRoot.Position + backVector

    -- Engel kontrolü
    local rayParams = RaycastParams.new()
    rayParams.FilterDescendantsInstances = {character, lastTarget.Character}
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist

    local rayResult = workspace:Raycast(targetRoot.Position, backVector, rayParams)
    if rayResult then
        targetPos = rayResult.Position + rayResult.Normal * 2
    end

    -- ANINDA IŞINLANMA
    root.CFrame = CFrame.new(targetPos, targetRoot.Position)
end

-- Takip Fonksiyonu (Optimize Edilmiş)
local function startFollowing()
    if connection then connection:Disconnect() end

    connection = RunService.Heartbeat:Connect(function()
        if isFollowing then
            pcall(function()
                -- Hedef yoksa veya öldüyse yeni hedef bul
                if not lastTarget or not lastTarget.Character or 
                   not lastTarget.Character:FindFirstChild("HumanoidRootPart") or
                   (lastTarget.Character:FindFirstChild("Humanoid") and 
                    lastTarget.Character.Humanoid.Health <= 0) then
                    lastTarget = getClosestPlayer(999)
                end

                -- Işınlanma işlemi
                instantTeleport()
            end)
        end
    end)
end

-- Tuş Kontrolü (X ile aç/kapa)
UserInputService.InputBegan:Connect(function(input, processed)
    if input.KeyCode == Enum.KeyCode.X and not processed and not debounce then
        debounce = true

        if not isFollowing then
            lastTarget = getClosestPlayer(999)
            if lastTarget then
                isFollowing = true
                startFollowing()
            end
        else
            isFollowing = false
            if humanoid then
                humanoid.AutoRotate = true
            end
        end

        task.delay(0.5, function() debounce = false end)
    end
end)

-- UI Güncelleme (Optimize Edilmiş)
local lastUpdate = 0
RunService.Heartbeat:Connect(function()
    local now = tick()
    if now - lastUpdate < 0.1 then return end -- 10 FPS'ye düşür
    lastUpdate = now

    textLabel.Visible = isFollowing
    if isFollowing then
        if lastTarget then
            textLabel.Text = "TELEPORTING TO: "..lastTarget.Name..(isDead and " (DEAD)" or "").."\n(X to stop)"
        else
            textLabel.Text = "TELEPORTING (X to stop)"
        end
        textLabel.BackgroundColor3 = isDead and Color3.new(0.5, 0, 0) or Color3.new(1, 0, 0)
    end
end)

-- Ölüm durumunu izle
if humanoid then
    humanoid.Died:Connect(function()
        isDead = true
    end)
end

local speaker = Players.LocalPlayer
local lastTarget = nil
local teleportDuration = 5 -- 5 saniye takip
local teleportEndTime = 0

-- Optimizasyon için cache'lenmiş değerler
local workspace = workspace
local tick = tick
local math_ceil = math.ceil
local math_huge = math.huge
local CFrame_new = CFrame.new
local Vector3_new = Vector3.new
local Enum_HumanoidStateType_Dead = Enum.HumanoidStateType.Dead
local Enum_KeyCode_C = Enum.KeyCode.C

-- Düello GUI'sini kaldır
if speaker:FindFirstChild("PlayerGui") and speaker.PlayerGui:FindFirstChild("Duels") then
    speaker.PlayerGui.Duels:Destroy()
end

local function sendNotification(message)
    game.StarterGui:SetCore("SendNotification", {
        Title = "TELEPORT",
        Text = message,
        Duration = 3,
    })
end

-- En yakın oyuncuyu bulma (optimize edilmiş)
local function findNearestPlayer()
    local character = speaker.Character
    if not character then return nil end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local closestPlayer = nil
    local closestDistance = math_huge

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= speaker then
            local targetChar = player.Character
            if targetChar then
                local targetHrp = targetChar:FindFirstChild("HumanoidRootPart")
                if targetHrp then
                    local distance = (targetHrp.Position - hrp.Position).Magnitude
                    if distance < closestDistance then
                        closestDistance = distance
                        closestPlayer = player
                    end
                end
            end
        end
    end

    return closestPlayer
end

-- Reset at ve hedefi takip et
local function resetAndTrack()
    lastTarget = findNearestPlayer()
    if not lastTarget or not lastTarget.Character then
        sendNotification("⚠️ HEDEF YOK!")
return
    end

    -- Karakteri öldür
    local character = speaker.Character
    local humanoid = character and character:FindFirstChildWhichIsA("Humanoid")

    if typeof(replicatesignal) == "function" and speaker.Kill then
        replicatesignal(speaker.Kill)
    elseif humanoid then
        humanoid:ChangeState(Enum_HumanoidStateType_Dead)
    else
        if character then
            character:BreakJoints()
        end
    end

    teleportEndTime = tick() + teleportDuration
    sendNotification("✅ "..lastTarget.Name.." Following (5s)")
end

-- ANINDA TELEPORT (TWEEN YOK)
local function instantTeleport()
    if not lastTarget then return end
    local targetChar = lastTarget.Character
    if not targetChar then return end

    local targetHrp = targetChar:FindFirstChild("HumanoidRootPart")
    if not targetHrp then return end

    local character = speaker.Character
    if not character then return end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    -- Hedefin arkasına ışınlanma
    local lookVector = targetHrp.CFrame.LookVector
    local backOffset = lookVector * -2
    local targetPosition = targetHrp.Position + backOffset

    -- ANINDA TELEPORT
    hrp.CFrame = CFrame_new(targetPosition, targetHrp.Position)
end

-- Takip döngüsü
local function startTracking()
    while tick() < teleportEndTime do
        if not lastTarget then break end
        local targetChar = lastTarget.Character
        if not targetChar then break end

        local humanoid = targetChar:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then break end

        instantTeleport()
        RunService.Heartbeat:Wait()
    end
end

-- Karakter doğunca
speaker.CharacterAdded:Connect(function(character)
    if tick() < teleportEndTime then
        character:WaitForChild("HumanoidRootPart")
        task.wait(0.05) -- Kısa bekleme
        startTracking()
    end
end)

-- C tuşu ile tetikleme
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.C then
        resetAndTrack()
    end
end)

-- GUI ayarları
local teleportGui = Instance.new("ScreenGui")
teleportGui.Name = "TeleportInfo"
teleportGui.Parent = speaker:WaitForChild("PlayerGui")

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(0, 250, 0, 40)
infoLabel.Position = UDim2.new(0.5, -125, 0.85, 0)
infoLabel.BackgroundTransparency = 0.7
infoLabel.BackgroundColor3 = Color3.new(0, 0, 0)
infoLabel.TextColor3 = Color3.new(1, 0.3, 0.3)
infoLabel.Font = Enum.Font.SourceSansBold
infoLabel.TextSize = 18
infoLabel.Visible = false
infoLabel.Parent = teleportGui

-- Optimize edilmiş GUI güncelleme
local lastUpdate = 0
RunService.Heartbeat:Connect(function()
    local currentTime = tick()
    if currentTime - lastUpdate < 0.1 then return end -- 10 FPS'ye düşür
    lastUpdate = currentTime

    if currentTime < teleportEndTime and lastTarget then
        infoLabel.Visible = true
        local remainingTime = math_ceil(teleportEndTime - currentTime)
        infoLabel.Text = "⚡ "..lastTarget.Name.." TAKİPTE ("..remainingTime.."s)"
    else
        infoLabel.Visible = false
    end
end)
-- T ILE RESET 🩸
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local speaker = Players.LocalPlayer
local lastPosition = nil
local activeTween = nil
local isManualReset = false -- Sadece T tuşu ile ölümleri kontrol eder

-- Düello GUI'sini kaldır (eğer varsa)
if speaker:FindFirstChild("PlayerGui") and speaker.PlayerGui:FindFirstChild("Duels") then
    speaker.PlayerGui.Duels:Destroy()
end

local function sendNotification(message)
    game.StarterGui:SetCore("SendNotification", {
        Title = "TELEPORT",
        Text = message,
        Duration = 3,
    })
end

-- T tuşuna basınca konumu kaydet ve öldür
local function savePositionAndReset()
    local character = speaker.Character
    if not character then return end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    -- Konumu kaydet
    lastPosition = hrp.CFrame
    isManualReset = true -- T tuşu ile ölümde işaretle

    -- Karakteri öldür (T tuşu ile)
    local humanoid = character:FindFirstChildWhichIsA("Humanoid")

    if typeof(replicatesignal) == "function" and speaker.Kill then
        replicatesignal(speaker.Kill)
    elseif humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Dead)
    else
        character:BreakJoints()
    end
end

-- Son konuma ışınlan
local function teleportToLastPosition()
    if not lastPosition or not isManualReset then -- Sadece T tuşu ile ölümde ışınla
        sendNotification("⚠️ OTOMATİK IŞINLANMA KAPALI")
return 
    end

    local character = speaker.Character
    if not character then return end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    -- Önceki tween varsa iptal et
    if activeTween then
        activeTween:Cancel()
    end

    -- HIZLI IŞINLANMA (0.1 saniye)
    local tweenInfo = TweenInfo.new(
        0.1,
        Enum.EasingStyle.Linear,
        Enum.EasingDirection.Out
    )

    activeTween = TweenService:Create(
        hrp,
        tweenInfo,
        {CFrame = lastPosition}
    )
    activeTween:Play()
    sendNotification("⚡Teleported⚡")
    isManualReset = false -- İşlemi tamamla
end

-- Karakter doğunca kontrol et
speaker.CharacterAdded:Connect(function(character)
    if isManualReset then -- Sadece T tuşu ile ölümde çalışsın
        character:WaitForChild("HumanoidRootPart")
        task.wait(0.2) -- Küçük bekleme
        teleportToLastPosition()
    end
end)

-- T Tuşu ile tetikle
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.T then
        savePositionAndReset()
    end
end)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local speaker = Players.LocalPlayer
local lastPosition = nil
local isManualReset = false

-- Düello GUI'sini kaldır (eğer varsa)
if speaker:FindFirstChild("PlayerGui") and speaker.PlayerGui:FindFirstChild("Duels") then
    speaker.PlayerGui.Duels:Destroy()
end

local function sendNotification(message)
    game.StarterGui:SetCore("SendNotification", {
        Title = "TELEPORT",
        Text = message,
        Duration = 3,
    })
end

-- T tuşuna basınca konumu kaydet ve öldür
local function savePositionAndReset()
    local character = speaker.Character
    if not character then return end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    -- Konumu kaydet
    lastPosition = hrp.CFrame
    isManualReset = true

    -- Karakteri öldür (T tuşu ile)
    local humanoid = character:FindFirstChildWhichIsA("Humanoid")

    if typeof(replicatesignal) == "function" and speaker.Kill then
        replicatesignal(speaker.Kill)
    elseif humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Dead)
    else
        character:BreakJoints()
    end
end

-- SON KONUMA ANINDA IŞINLANMA (TWEEN YOK)
local function teleportToLastPosition()
    if not lastPosition or not isManualReset then return end

    local character = speaker.Character
    if not character then return end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    -- ANINDA TELEPORT (CFrame direkt atanıyor)
    hrp.CFrame = lastPosition
    isManualReset = false
end

-- Karakter doğunca kontrol et
speaker.CharacterAdded:Connect(function(character)
    if isManualReset then
        character:WaitForChild("HumanoidRootPart")
        task.wait(0.1) -- Küçük bekleme (fizik güncellemesi için)
        teleportToLastPosition()
    end
end)

-- T Tuşu ile tetikle
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.T then
        savePositionAndReset()
    end
end)
- L ILE INVISIBLE 🩸
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Şeffaflık durumu
local isTransparent = false
local isTyping = false

-- Chat bağlantısını kontrol et
local function onChatInput(text)
    isTyping = text ~= ""
end

UserInputService.TextBoxFocused:Connect(function()
    isTyping = true
end)

UserInputService.TextBoxFocusReleased:Connect(function()
    isTyping = false
end)

-- Tüm vücut parçalarını bul ve HRP hariç şeffaflığı ayarla
local function toggleTransparency()
    if isTyping then return end -- Chatte yazarken çalışmasın

    isTransparent = not isTransparent
    local transparency = isTransparent and 0.5 or 0

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") and part ~= humanoidRootPart then
            part.Transparency = transparency
        end
    end

    print("Şeffaflık: " .. (isTransparent and "Açık" or "Kapalı"))
end

-- L tuşu dinleyicisi (Chat kontrolü ile)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or isTyping then return end

    if input.KeyCode == Enum.KeyCode.L then
        toggleTransparency()
    end
end)

-- Karakter değişikliğini yönet
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoidRootPart = newChar:WaitForChild("HumanoidRootPart")

    -- Yeni karakterde şeffaflık durumunu koru
    if isTransparent then
        task.wait(0.5) -- Karakter yüklenmesini bekle
        toggleTransparency()
    end
end)

print("L tuşu ile şeffaflık aç/kapa (Chatte çalışmaz)")
local is_invisible_active = false
local remoteHooked = false

local function toggle_invisible()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local Remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Replication"):WaitForChild("FullCustomReplicationUnreliable")
    local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local HRP = Character:WaitForChild("HumanoidRootPart")

    is_invisible_active = not is_invisible_active -- Toggle the state

    if not remoteHooked then
        remoteHooked = true
        local mt = getrawmetatable(game)
        setreadonly(mt, false)
        local old = mt.__namecall
        mt.__namecall = function(self, ...)
            if self == Remote and getnamecallmethod() == "FireServer" and getgenv().blockRemote then
                return nil
            end
            return old(self, ...)
        end
        setreadonly(mt, true)
    end

    if is_invisible_active then
        local originalCF = HRP.CFrame
        local flyingCF = originalCF + Vector3.new(0, 50000, 0)

        task.spawn(function()
            for i = 1, 10 do
                HRP.CFrame = flyingCF
                Remote:FireServer()
                task.wait(0.1)
            end
            getgenv().blockRemote = true
            HRP.CFrame = originalCF
        end)
        -- You can add a notification here if you want to confirm it's on
        -- print("Invisible ON (L key)") 
    else
        getgenv().blockRemote = false
        -- You can add a notification here if you want to confirm it's off
        -- print("Invisible OFF (L key)")
    end
end

-- Bind the toggle_invisible function to the "L" key
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessedEvent)
    if input.KeyCode == Enum.KeyCode.L and not gameProcessedEvent then
        toggle_invisible()
    end
end)
-- HITBOX EXPANDER 🩸
local UserInputService = game:GetService("UserInputService")
local rep = cloneref(game:GetService("ReplicatedStorage"))

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        -- Core modülünü yükleme
        local success, core = pcall(function()
            return require(rep:WaitForChild("Core", 96e8))
        end)

        -- Require hook'u
        if not success then
            local old; old = hookfunction(require, newcclosure(function(...)
                if checkcaller() then
                    setthreadidentity(4)
                    local result = old(...)
                    setthreadidentity(8)
                    return result
                end
                return old(...)
            end))
        end

        -- Hitbox değiştirme
        if core and core.Get and core.Get("Combat", "Hit") then
            local old = core.Get("Combat", "Hit").Box
            core.Get("Combat", "Hit").Box = function(...)
                local args = {...}
                return old(nil, args[2], {Size = Vector3.new(50, 50, 50)})
            end
        end
    end
end)
-- BYPASS 🩸
for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateMovement" then
        hookfunction(v, function(...)
            return true
        end)
    end
end
for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateCollisions" then
        hookfunction(v, function(...)
            return true
        end)
    end
end
for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateVelocity" then
        hookfunction(v, function(...)
            return true
        end)
    end
end
- WALL COMBO 🩸
game.ReplicatedStorage.Settings.Cooldowns.WallCombo.Value = 0
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- Oyuncu ve karakter referansları
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Işınlanacak partı seç (BURAYI KENDİ PARTINIZLA DEĞİŞTİRİN)
local partToTeleport = game.Workspace.Map.Structural.Ground:FindFirstChild("ColorMeToSnow") or game.Workspace.Map.Structural.Terrain.Model:FindFirstChild("Part") or workspace:FindFirstChild("WallPart") or workspace.Map.Structural.Boundaries:GetChildren()[6]
if not partToTeleport then
    warn("Işınlanacak part bulunamadı! Lütfen doğru part adını girin.")
    return
end

-- Part ayarları (başlangıç değerleri)
partToTeleport.Anchored = true
partToTeleport.CanCollide = true
partToTeleport.Transparency = 0.9
partToTeleport.Size = Vector3.new(5,100,1)
partToTeleport.Material = Enum.Material.Water
partToTeleport.BrickColor = BrickColor.new("Dark stone grey")

-- Toggle durumu
local isTransparent = false

-- H tuşu için toggle fonksiyonu
local function toggleWallMode()
    isTransparent = not isTransparent

    if isTransparent then
        -- Görünmez ve etkileşimsiz mod
        partToTeleport.Transparency = 1
        partToTeleport.CanCollide = false

        -- EndNotification ile bildirim göster
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🩸WALL COMBO🩸",
            Text = "Wall Now Invisible",
            Duration = 3,
            Icon = "" -- İsteğe bağlı ikon
        })
    else
        -- Görünür ve etkileşimli mod
        partToTeleport.Transparency = 0.9
        partToTeleport.CanCollide = true
    end
end

-- H tuşu için input bağlantısı
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.H and not gameProcessed then
        toggleWallMode()
    end
end)

-- Partı oyuncuya sabitleme fonksiyonu
local function updateWallPosition()
    if not humanoidRootPart or not partToTeleport then return end
    partToTeleport.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, math.rad(180), 0)
end

-- Sürekli güncelleme
RunService.Heartbeat:Connect(updateWallPosition)

-- Karakter değiştiğinde resetle
player.CharacterAdded:Connect(function(newChar)
    humanoidRootPart = newChar:WaitForChild("HumanoidRootPart")
    partToTeleport.Transparency = isTransparent and 1 or 0.9
    partToTeleport.CanCollide = not isTransparent
end)

print("Wall Combo aktif! H tuşu ile duvarı görünmez yapabilirsiniz.")
-- WALL HACK 🩸
workspace.Map.Structural.Part.Model["Meshes/mansion _Cube.016 (2)"]:Destroy()
local hallwaysModel = workspace.Map.Structural.Part.Additions.Hallways

if hallwaysModel then
    for _, obj in ipairs(hallwaysModel:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.CanCollide = false
            print("CanCollide kapatıldı:", obj:GetFullName())
        end
    end
else
    warn("Hallways modeli bulunamadı!")
end
local mainModel = workspace.Map.Structural.Part.Additions.Main

if mainModel then
    for _, obj in ipairs(mainModel:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.CanCollide = false
            print("CanCollide kapatıldı:", obj:GetFullName())
        end
    end
else
    warn("Main modeli bulunamadı!")
end
workspace.Map.Structural.Part.Additions["Meshes/1test (3)"]:Destroy()
local target = workspace.Map.Structural.Part:GetChildren()[7]

if target and target:IsA("Model") then
    local parts = target:GetDescendants()
    for _, p in ipairs(parts) do
        if p:IsA("BasePart") then
            p.CanCollide = false
            p.Anchored = true -- Eğer istersen çarpışmasız kalması için sabitle
            print("CanCollide kapatıldı:", p:GetFullName())
        end
    end
else
    warn("Hedef bir Model değil veya bulunamadı!")
end
-- SCRIPT HUB
pcall(function()
-- op wall combo + lag server
setthreadcontext(2)
local plrs = game:GetService("Players")
local cas = game:GetService("ContextActionService")
local rep = game:GetService("ReplicatedStorage")
local rs = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local plr = plrs.LocalPlayer
local core = require(rep.Core)
local chars = rep.Characters
local char = plr.Data.Character
local toggle = false

local function wallcombo()
    local head = plr.Character and plr.Character:FindFirstChild("Head")
    if not head then return end

    local res = core.Get("Combat","Hit").Box(nil, plr.Character, {Size = Vector3.new(50,50,50)})
    if res then
        local success, err = pcall(core.Get("Combat","Ability").Activate, chars[char.Value].WallCombo, res, head.Position + Vector3.new(0,0,2.5))
        print(success, err)
    end
    -- add cooldown here, you can do task.wait(0.1) or smth if u want slower
end

-- K TUŞU DÜZELTMESİ - ContextActionService YERİNE UserInputService
uis.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or input.KeyCode ~= Enum.KeyCode.K then return end

    toggle = not toggle
    if toggle then
        rs:BindToRenderStep("WallCombo", Enum.RenderPriority.Input.Value, wallcombo)
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🟣 OP WALL COMBO",
            Text = "AKTİF!",
            Duration = 2
        })
    else
        rs:UnbindFromRenderStep("WallCombo")
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🟣 OP WALL COMBO",
            Text = "PASİF!",
            Duration = 2
        })
    end
end)
local killEmoteName = "Frozen Impalement"
local active = false

local function spamKillEmote()
    if not active then return end

    local character = plr.Character
    if not character then return end

    local HRP = character:FindFirstChild("HumanoidRootPart")
    if not HRP then return end

    -- En yakın oyuncuyu bul
    local closestTarget = nil
    local shortestDistance = math.huge
    for _, player in pairs(plrs:GetPlayers()) do
        if player ~= plr and player.Character then
            local targetHRP = player.Character:FindFirstChild("HumanoidRootPart")
            if targetHRP then
                local dist = (HRP.Position - targetHRP.Position).Magnitude
                if dist < shortestDistance then
                    shortestDistance = dist
                    closestTarget = player.Character
                end
            end
        end
    end

    if closestTarget then
        local emoteModule = rep.Cosmetics.KillEmote:FindFirstChild(killEmoteName)
        if emoteModule then
            pcall(function()
                core.Get("Combat","Ability").Activate(emoteModule, closestTarget)
            end)
        end
    end
end

-- J tuşu ile toggle
uis.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if input.KeyCode == Enum.KeyCode.J then
        active = not active

        if active then
            rs:BindToRenderStep("KillEmoteSpam", Enum.RenderPriority.Input.Value, spamKillEmote)
            print("✅ Kill Emote Spam AKTİF - J tuşu ile kapat")
        else
            rs:UnbindFromRenderStep("KillEmoteSpam")
            print("❌ Kill Emote Spam PASİF - J tuşu ile aç")
        end
    end
end)

-- Başlangıç mesajı
print("🎯 Kill Emote Spam yüklendi! J tuşuna basarak aç/kapat yapabilirsin.")
end)
                        end
                    },
                    {
                        Title = "Cancel",
                        Callback = function()
                            print("Cancelled the script.")
                        end
                    }
                }
            })
        end
    })
       -- Only keeping this single button
    Tabs.Main:AddButton({
        Title = "Kill Aura",
        Description = "0 = high ping",
        Callback = function()
            Window:Dialog({
                Title = "UBG Script",
                Content = "Contine?",
                Buttons = {
                    {
                        Title = "Confirm",
                        Callback = function()
                            print("Confirmed the script.")
                    -- kill aura (gui)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Core = require(ReplicatedStorage:WaitForChild("Core"))
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Kill Aura Config
local Configs = {
    IgnoreFriends = true,
    MaxDistance = 100,
    Damage = 1,
    HealthLimit = 0, -- 0 = cansız, 1 = canlı
    DashInterval = 0.7
}

-- UI Oluştur
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KillAuraControl"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 120)
frame.Position = UDim2.new(0, 10, 0, 10)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.fromRGB(80, 80, 80)
frame.Parent = screenGui

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0.8, 0, 0.4, 0)
toggleButton.Position = UDim2.new(0.1, 0, 0.05, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
toggleButton.Text = "Kill Aura: ON"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Font = Enum.Font.GothamBold
toggleButton.TextSize = 14
toggleButton.Parent = frame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0.8, 0, 0.2, 0)
statusLabel.Position = UDim2.new(0.1, 0, 0.45, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Status: off"
statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 12
statusLabel.Parent = frame

-- Health limit butonları
local healthLabel = Instance.new("TextLabel")
healthLabel.Size = UDim2.new(0.8, 0, 0.15, 0)
healthLabel.Position = UDim2.new(0.1, 0, 0.65, 0)
healthLabel.BackgroundTransparency = 1
healthLabel.Text = "Hedef Can: 0"
healthLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
healthLabel.Font = Enum.Font.Gotham
healthLabel.TextSize = 11
healthLabel.Parent = frame

local button0 = Instance.new("TextButton")
button0.Size = UDim2.new(0.35, 0, 0.2, 0)
button0.Position = UDim2.new(0.1, 0, 0.8, 0)
button0.BackgroundColor3 = Color3.fromRGB(60, 200, 60)
button0.Text = "0"
button0.TextColor3 = Color3.fromRGB(255, 255, 255)
button0.Font = Enum.Font.GothamBold
button0.TextSize = 12
button0.Parent = frame

local button1 = Instance.new("TextButton")
button1.Size = UDim2.new(0.35, 0, 0.2, 0)
button1.Position = UDim2.new(0.55, 0, 0.8, 0)
button1.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
button1.Text = "1"
button1.TextColor3 = Color3.fromRGB(255, 255, 255)
button1.Font = Enum.Font.GothamBold
button1.TextSize = 12
button1.Parent = frame

-- Değişkenler
local running = false
local conn
local lastDash = 0

local charValue = LocalPlayer:WaitForChild("Data"):WaitForChild("Character").Value
local ability = ReplicatedStorage:WaitForChild("Characters"):WaitForChild(charValue):WaitForChild("WallCombo")
local interruptAttr = ability:GetAttribute("Interrupt")

-- Buton tıklama efekti
local function animateButton(button)
    local originalSize = button.Size
    local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    local scaleDown = TweenService:Create(button, tweenInfo, {
        Size = originalSize - UDim2.new(0.05, 0, 0.05, 0)
    })

    local scaleUp = TweenService:Create(button, tweenInfo, {
        Size = originalSize
    })

    scaleDown:Play()
    scaleDown.Completed:Connect(function()
        scaleUp:Play()
    end)
end

-- Health limit butonlarını güncelle
local function updateHealthButtons()
    if Configs.HealthLimit == 0 then
        button0.BackgroundColor3 = Color3.fromRGB(60, 200, 60)
        button1.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        healthLabel.Text = "Target Health: 0 (No Respawn)"
    else
        button0.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        button1.BackgroundColor3 = Color3.fromRGB(60, 200, 60)
        healthLabel.Text = "Target Health: 1 (Can Respawn)"
    end
end

local function getCharacterCFrame()
    local rep = Core.Get("Character", "FullCustomReplication")
    if rep and rep.GetCFrame then return rep.GetCFrame() end
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        return char.HumanoidRootPart.CFrame
    end
    return CFrame.new()
end

local function getCurrentCharacterName()
    local data = LocalPlayer:FindFirstChild("Data")
    if data then
        local charValue = data:FindFirstChild("Character")
        if charValue then
            return charValue.Value
        end
    end
    return ""
end

local function triggerDash()
    if tick() - lastDash < Configs.DashInterval then return end
    lastDash = tick()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local dashArgs = {
        [1] = hrp.CFrame,
        [2] = "L",
        [3] = hrp.CFrame.LookVector,
        [5] = tick()
    }
    local dashRemote = ReplicatedStorage.Remotes.Character:FindFirstChild("Dash")
    if dashRemote then
        pcall(function()
            dashRemote:FireServer(unpack(dashArgs))
        end)
    end
end

local function sendKillAura()
    local Character = LocalPlayer.Character
    if not Character or not Character:FindFirstChild("HumanoidRootPart") then return end
    local CharactersFolder = ReplicatedStorage:FindFirstChild("Characters")
    local RemotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
    if not CharactersFolder or not RemotesFolder then return end
    local AbilitiesRemote = RemotesFolder:FindFirstChild("Abilities")
    local CombatRemote = RemotesFolder:FindFirstChild("Combat")
    if AbilitiesRemote then AbilitiesRemote = AbilitiesRemote:FindFirstChild("Ability") end
    if CombatRemote then CombatRemote = CombatRemote:FindFirstChild("Action") end
    if not AbilitiesRemote or not CombatRemote then return end
    local CharacterName = getCurrentCharacterName()
    if CharacterName == "" then return end
    local WallCombo = CharactersFolder:FindFirstChild(CharacterName)
    if not WallCombo then return end
    WallCombo = WallCombo:FindFirstChild("WallCombo")
    if not WallCombo then return end
    local localRootPart = Character.HumanoidRootPart
    triggerDash()
    for _, targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer == LocalPlayer then continue end
        if not targetPlayer.Character then continue end
        if not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then continue end
        if Configs.IgnoreFriends and LocalPlayer:IsFriendsWith(targetPlayer.UserId) then continue end
        local targetHumanoid = targetPlayer.Character:FindFirstChild("Humanoid")
        local targetRootPart = targetPlayer.Character.HumanoidRootPart

        -- BURASI ÖNEMLİ: HealthLimit kontrolü
        if not targetHumanoid or targetHumanoid.Health <= Configs.HealthLimit then
            continue
        end

        local distance = (localRootPart.Position - targetRootPart.Position).Magnitude
        if distance > Configs.MaxDistance then continue end
        local abilityArgs = {
            WallCombo,
            Configs.Damage,
            {},
            targetRootPart.Position
        }
        pcall(function()
            AbilitiesRemote:FireServer(unpack(abilityArgs))
        end)
        local startCFrameStr = tostring(localRootPart.CFrame)
        local combatArgs = {
            WallCombo, CharacterName .. ":WallCombo", 2,
            Configs.Damage,
            {
                HitboxCFrames = { targetRootPart.CFrame, targetRootPart.CFrame },
                BestHitCharacter = targetPlayer.Character,
                HitCharacters = { targetPlayer.Character },
                Ignore = {},
                DeathInfo = {},
                BlockedCharacters = {},
                HitInfo = { IsFacing = false, IsInFront = true },
                ServerTime = os.time(),
                Actions = {
                    ActionNumber1 = {
                        [targetPlayer.Name] = {
                            StartCFrameStr = startCFrameStr,
                            Local = true,
                            Collision = false,
                            Animation = "Punch1Hit",
                            Preset = "Punch",
                            Velocity = Vector3.zero,
                            FromPosition = targetRootPart.Position,
                            Seed = math.random(1,999999)
                        }
                    }
                },
                FromCFrame = targetRootPart.CFrame
            },
            "Action150",
            0
        }
        pcall(function()
            CombatRemote:FireServer(unpack(combatArgs))
        end)
    end
end

local function startAura()
    if conn then conn:Disconnect() conn = nil end
    conn = RunService.Heartbeat:Connect(function(dt)
        if running then
            sendKillAura()
        end
    end)
end

local function stopAura()
    if conn then conn:Disconnect() conn = nil end
end

-- Ana toggle buton event
toggleButton.MouseButton1Click:Connect(function()
    animateButton(toggleButton)

    running = not running
    if running then
        toggleButton.BackgroundColor3 = Color3.fromRGB(60, 200, 60)
        toggleButton.Text = "Kill Aura: ON"
        statusLabel.Text = "Status: Active (Health: " .. Configs.HealthLimit .. ")"
        statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
        startAura()
        print("Kill Aura Activated - Target Health: " .. Configs.HealthLimit)
    else
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
        toggleButton.Text = "Kill Aura: OFF"
        statusLabel.Text = "Status: Deactive"
        statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        stopAura()
        print("Kill Aura Deactive")
    end
end)
-- 0 Butonu (Cansız)
button0.MouseButton1Click:Connect(function()
    animateButton(button0)
    Configs.HealthLimit = 0
    updateHealthButtons()
    if running then
        statusLabel.Text = "Status: Active (Health: 0)"
    end
end)

-- 1 Butonu (Canlı)
button1.MouseButton1Click:Connect(function()
    animateButton(button1)
    Configs.HealthLimit = 1
    updateHealthButtons()
    if running then
        statusLabel.Text = "Status: Active (Health: 1)"
    end
end)

-- Başlangıç buton durumunu ayarla
updateHealthButtons()

-- GUI'yi taşıma
local dragging = false
local dragInput, dragStart, startPos

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        frame.Position = startPos + UDim2.new(0, delta.X, 0, delta.Y)
    end
end)
                        end
                    },
                    {
                        Title = "Cancel",
                        Callback = function()
                            print("Cancelled the script.")
                        end
                    }
                }
            })
        end
    })
       -- Only keeping this single button
    Tabs.Main:AddButton({
        Title = "Emote Script",
        Description = "Use it with hitbox expander because you can use kill emotes even when the player's health is 100, but it will be understood that you are cheating.",
        Callback = function()
            Window:Dialog({
                Title = "UBG Script",
                Content = "Contine?",
                Buttons = {
                    {
                        Title = "Confirm",
                        Callback = function()
                            print("Confirmed the script.")

local Players = game:GetService('Players');
local ReplicatedStorage = game:GetService('ReplicatedStorage');
local HttpService = game:GetService('HttpService');
local UserInputService = game:GetService('UserInputService');
local MarketplaceService = game:GetService('MarketplaceService');
local RunService = game:GetService('RunService');
local LocalPlayer = Players.LocalPlayer
local placeId = game.PlaceId

local EmoteStop = ReplicatedStorage.Remotes.Combat.EmoteStop

local fake = Instance.new("RemoteEvent")
fake.Name = EmoteStop.Name
fake.Parent = EmoteStop.Parent

EmoteStop:Destroy()

-- Bypass
for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateMovement" then
        hookfunction(v, function(...)
            return true
        end)
    end
end

for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateVelocity" then
        hookfunction(v, function(...)
            return true
        end)
    end
end

for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateCollisions" then
        hookfunction(v, function(...)
            return true
        end)
    end
end


local gameName = "Loading..."

pcall(function()
    local info = MarketplaceService:GetProductInfo(placeId)
    gameName = info.Name
end)

local Fluent = loadstring(game:HttpGet("https://raw.githubusercontent.com/discoart/FluentPlus/refs/heads/main/release.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()


local Window = Fluent:CreateWindow({
    Title = gameName,
    SubTitle = "| By Elton | https://discord.gg/PUhGVU5Pc5 |",
    TabWidth = 160,
    Size = UDim2.fromOffset(480, 360),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl
})


local Tabs = {
    Emotes = Window:AddTab({ Title = "Emotes", Icon = "smile" }),  
    --Settings = Window:AddTab({ Title = "Settings", Icon = "settings" }),
}
local Options = Fluent.Options

local EMOTES = {
    Emote = {"Griddy", "Fright Funk","Aurora Miracle","Blizzard","Candy Cane Duel","Candy Cane Walk","Cold World","Gift Exchange","Ice Skating","Snow Angels","Snowball Barrage","Snowball Juggle","Snowball Throw","Snowman","Carry","Sleddies","Cocoa Cheers","Ice Trick","Nutcracker March","Popcorn","Gravedigger","Death Day","Jingle Bell Shake","Cold World","Mic Drop","Spit","T-Pose","Drag","Yawn","Facepalm","Falling Asleep","Sleepy","Calculated","Rambunctious","Sobbing","Sorcerer Stretch","Shadow Boxing","Floss","Relentless Laughing","Phone Call","Rock Paper Scissors","One-Armed Pickup","Stay Down","Push-Ups","Take the L","Fancy Feet","Hakari Dance","Taco Time","Think","Cutthroat","Shoulder Brush","Heartfelt Salute","Boogie Down","Nerd","Npt Like Us","Paparazzi","Frolic","Sad Rain","Kodo Pose","BOO!","Eating Ramen","Come At Me","Sweet Death","Poppin' Bottles","Mog","Lifting","Star of Hope","Santa Sack","Domain Expansion"},
    KillEmote = {"Vampire", "Surprise!","ACME","Avra Kadoovra","Baldie's Demise","Barbarian","Bee","Blood Sugar","Cauldron","Curb Stomp","Figure Skater","Frost Breath","Frostbound Prison","Frozen Impalement","Gingerbread","Glacial Burial","Goblin Bomb","Heart Rip","Impostor","Laser Eyes","Mistletoe","Naughty List","Neck Snap","Orthax","Pollen Overload","Possession","Rudolph's Revenge","Selfie","Serious Sneeze","Sick Burn","Smite","Snowball Cannon","Snowflakes","Sore Winner","Spine Break","Spirit Trap","Think Mark","Tinsel Strangle","Tree Topper Slice","Werewolf","Wrap It Up"}
}




local COSMETICS_DATA = {
    AccessoriesEquipped = {"Chunin Exam Vest", "Halo","Frozen Gloves","Devil's Eye","Devil's Tail","Devil's Wings","Flower Wings","Frozen Crown","Frozen Tail","Frozen Wings","Garland Scarf","Hades Helmet","Holiday Scarf","Krampus Hat","Red Kagune","Rudolph Antlers","Snowflake Wings","Sorting Hat","Sorting Hat","VIP Crown"},
    AurasEquipped = {"Butterflies", "Northern Lights","Ki","Blue Lightning","Green Lightning","Purple Lightning","Purple Lightning","Yellow Lightning"},
    CapesEquipped = {"Ice Lord", "Viking","Christmas Lights","Dracula","Krampus","Krampus Supreme","Santa","VIP","Webbed"}
}

-- Variáveis globais
local emoteData = {}
local isInitialized = false

local function initialize()
    if isInitialized then return end

    pcall(function()
        -- Ativação de passes (se existir)
        local passesFolder = LocalPlayer:FindFirstChild("Passes")
        if passesFolder then
            for _, passValue in pairs(passesFolder:GetChildren()) do
                if passValue:IsA("BoolValue") then
                    passValue.Value = true
                elseif passValue:IsA("NumberValue") then
                    passValue.Value = 1
                end
            end
        end
    end)

    isInitialized = true
end

local function createDefaultEmoteData()
    local data = {}
    table.insert(data, {"Emote", "Griddy"})
    table.insert(data, true)
    return data
end

local function updateEmoteValue()
    pcall(function()
        local dataFolder = LocalPlayer:FindFirstChild("Data")
        if not dataFolder then
            dataFolder = Instance.new("Folder")
            dataFolder.Name = "Data"
            dataFolder.Parent = LocalPlayer
        end

        local equippedValue = dataFolder:FindFirstChild("EmoteEquipped")
        if not equippedValue then
            equippedValue = Instance.new("StringValue")
            equippedValue.Name = "EmoteEquipped"
            equippedValue.Parent = dataFolder
        end

        local encodedData = HttpService:JSONEncode(emoteData)
        equippedValue.Value = encodedData
    end)
end

local function updateDataValue(valueName, dataTable)
    pcall(function()
        local dataFolder = LocalPlayer:FindFirstChild("Data")
        if not dataFolder then
            dataFolder = Instance.new("Folder")
            dataFolder.Name = "Data"
            dataFolder.Parent = LocalPlayer
        end

        local valueObject = dataFolder:FindFirstChild(valueName)
        if not valueObject then
            valueObject = Instance.new("StringValue")
            valueObject.Name = valueName
            valueObject.Parent = dataFolder
        end

        local encodedData = HttpService:JSONEncode(dataTable)
        valueObject.Value = encodedData
    end)
end

local function loadEmoteData()
    emoteData = createDefaultEmoteData()

    pcall(function()
        local dataFolder = LocalPlayer:FindFirstChild("Data")
        if not dataFolder then return end

        local equippedValue = dataFolder:FindFirstChild("EmoteEquipped")
        if not equippedValue or equippedValue.Value == "" then return end

        local decodedData = HttpService:JSONDecode(equippedValue.Value)
        if typeof(decodedData) == "table" and #decodedData >= 1 then
            emoteData = decodedData
        end
    end)
end

task.wait(0.5)

pcall(function()
    Tabs.Emotes:AddParagraph({
        Title = "Emote System",
    })

    local categoryDropdown = Tabs.Emotes:AddDropdown("EmoteCat1", {
        Title = "Emote Type",
        Values = {"Emote", "KillEmote"},
        Multi = false,
        Default = 1,
    })

    local emoteDropdown = Tabs.Emotes:AddDropdown("Emote1", {
        Title = "Select Emote",
        Values = EMOTES.Emote,
        Multi = false,
        Default = 1,
    })

    categoryDropdown:OnChanged(function(value)
        pcall(function()
            local emoteList = EMOTES[value] or EMOTES.Emote
            emoteDropdown:SetValues(emoteList)
            if emoteList[1] then
                emoteDropdown:SetValue(emoteList[1])
                emoteData[1] = {value, emoteList[1]}
                updateEmoteValue()
            end
        end)
    end)

    emoteDropdown:OnChanged(function(value)
        pcall(function()
            local category = Options["EmoteCat1"].Value or "Emote"
            emoteData[1] = {category, value}
            updateEmoteValue()
        end)
    end)
end)

pcall(function()
    Tabs.Cosmetics:AddParagraph({
        Title = "Cosmetic System",
        Content = "Equip cosmetic items."
    })

    -- Accessories
    Tabs.Cosmetics:AddParagraph({
        Title = "Accessories",
        Content = "Select your accessories:"
    })

    local accessoriesDropdown = Tabs.Cosmetics:AddDropdown("Accessories", {
        Title = "Available Accessories",
        Values = COSMETICS_DATA.AccessoriesEquipped,
        Multi = false,
        Default = 1,
    })

    accessoriesDropdown:OnChanged(function(value)
        pcall(function()
            updateDataValue("AccessoriesEquipped", {value})
        end)
    end)

    -- Auras
    Tabs.Cosmetics:AddParagraph({
        Title = "Auras",
        Content = "Select your auras:"
    })

    local aurasDropdown = Tabs.Cosmetics:AddDropdown("Auras", {
        Title = "Available Auras",
        Values = COSMETICS_DATA.AurasEquipped,
        Multi = false,
        Default = 1,
    })

    aurasDropdown:OnChanged(function(value)
        pcall(function()
            updateDataValue("AurasEquipped", {value})
        end)
    end)

    -- Capes
    Tabs.Cosmetics:AddParagraph({
        Title = "Capes",
        Content = "Select your capes:"
    })

    local capesDropdown = Tabs.Cosmetics:AddDropdown("Capes", {
        Title = "Available Capes",
        Values = COSMETICS_DATA.CapesEquipped,
        Multi = false,
        Default = 1,
    })

    capesDropdown:OnChanged(function(value)
        pcall(function()
            updateDataValue("CapesEquipped", {value})
        end)
    end)
end)


                        end
                    },
                    {
                        Title = "Cancel",
                        Callback = function()
                            print("Cancelled the script.")
                        end
                    }
                }
            })
        end
    })
       -- Only keeping this single button
    Tabs.Main:AddButton({
        Title = "AFK Farm",
        Description = "Auto Farm (Use With Kill Aura For Best Experience)",
        Callback = function()
            Window:Dialog({
                Title = "UBG Script",
                Content = "Contine?",
                Buttons = {
                    {
                        Title = "Confirm",
                        Callback = function()
                            print("Confirmed the script.")
                    -- op auto farm ubg
for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateMovement" then
        hookfunction(v, function(...)
            return true
        end)
    end
end

for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateVelocity" then
        hookfunction(v, function(...)
            return true
        end)
    end
end

for _, v in pairs(getgc(true)) do
    if typeof(v) == "function" and debug.getinfo(v).name == "validateCollisions" then
        hookfunction(v, function(...)
            return true
        end)
    end
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

local localPlayer = Players.LocalPlayer
local hrp

local function updateHRP()
    local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    hrp = character:WaitForChild("HumanoidRootPart")
end
updateHRP()
localPlayer.CharacterAdded:Connect(updateHRP)

getgenv().AutoTeleport = true
getgenv().CurrentTarget = nil
local targetTimer = 0
local maxTimeOnTarget = 5

getgenv().ServerHop = false
getgenv().HopTime = 120
getgenv().PlaceId = game.PlaceId
local visitedServers = {}

local function monitorTarget(target)
    if target and target.Character and target.Character:FindFirstChild("Humanoid") then
        local humanoid = target.Character.Humanoid
        humanoid.Died:Connect(function()
            getgenv().CurrentTarget = nil
        end)
    end
end

local function getAlivePlayers()
    local alivePlayers = {}
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character and player.Character:FindFirstChild("Humanoid") then
            local humanoid = player.Character.Humanoid
            local health = humanoid:GetAttribute("Health")
            if health and health > 0 then
                table.insert(alivePlayers, player)
            end
        end
    end
    return alivePlayers
end

local function findNewTarget()
    local alive = getAlivePlayers()
    if #alive == 0 then
        getgenv().CurrentTarget = nil
        targetTimer = 0
        return
    end
    local newTarget
    repeat
        newTarget = alive[math.random(1, #alive)]
    until newTarget ~= getgenv().CurrentTarget or #alive == 1
    getgenv().CurrentTarget = newTarget
    targetTimer = 0
    monitorTarget(getgenv().CurrentTarget)
end

findNewTarget()

RunService.RenderStepped:Connect(function(deltaTime)
    if getgenv().AutoTeleport and hrp then
        local target = getgenv().CurrentTarget
        if not target or not target.Character or not target.Character:FindFirstChild("Humanoid") then
            findNewTarget()
            return
        end
        local humanoid = target.Character.Humanoid
        local health = humanoid:GetAttribute("Health") or 0
        if health <= 0 then
            findNewTarget()
            return
        end

        local targetHRP = target.Character.HumanoidRootPart
        local backPosition = targetHRP.Position - targetHRP.CFrame.LookVector * 3
        hrp.CFrame = CFrame.new(backPosition) + Vector3.new(0, 3, 0)

        targetTimer = targetTimer + deltaTime
        if targetTimer >= maxTimeOnTarget then
            findNewTarget()
        end
    end
end)

task.spawn(function()
    while true do
        if getgenv().AutoTeleport then
            local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
            local combat = remotes:WaitForChild("Combat")
            local emoteClaim = combat:WaitForChild("EmoteClaim")
            emoteClaim:FireServer()
        end
        task.wait(0.5)
    end
end)

local function getServers()
    local servers = {}
    local page = 1
    while true do
        local success, response = pcall(function()
            return game:HttpGet("https://games.roblox.com/v1/games/"..getgenv().PlaceId.."/servers/Public?sortOrder=Asc&limit=100&cursor="..(page > 1 and page or ""))
        end)
        if not success then break end
        local data = HttpService:JSONDecode(response)
        if not data.data or #data.data == 0 then break end
        for _, server in pairs(data.data) do
            if server.playing < server.maxPlayers and server.id ~= game.JobId and not visitedServers[server.id] then
                table.insert(servers, server)
            end
        end
        if not data.nextPageCursor then break end
        page = page + 1
    end
    return servers
end
task.spawn(function()
    while true do
        if getgenv().ServerHop then
            task.wait(getgenv().HopTime)
            local servers = getServers()
            if #servers > 0 then
                local server = servers[math.random(1, #servers)]
                visitedServers[server.id] = true
                TeleportService:TeleportToPlaceInstance(getgenv().PlaceId, server.id, Players.LocalPlayer)
            end
        else
            task.wait(1)
        end
    end
end)
setthreadcontext(2)
local plrs = game:GetService("Players")
local rep = game:GetService("ReplicatedStorage")
local rs = game:GetService("RunService")
local plr = plrs.LocalPlayer
local core = require(rep.Core)
local chars = rep.Characters
local char = plr.Data.Character

local function wallcombo()
    local head = plr.Character and plr.Character:FindFirstChild("Head")
    if not head then return end

    local res = core.Get("Combat","Hit").Box(nil, plr.Character, {Size = Vector3.new(50,50,50)})
    if res then
        local success, err = pcall(core.Get("Combat","Ability").Activate, chars[char.Value].WallCombo, res, head.Position + Vector3.new(0,0,2.5))
    end
end

rs:BindToRenderStep("WallCombo", Enum.RenderPriority.Input.Value, wallcombo)

local a; a = hookfunction(getrenv().wait, function(...)
local args = {...}
args[1] = 0
return a(unpack(args))
end)

local a; a = hookfunction(getrenv().task.wait, function(...)
local args = {...}
args[1] = 0
return a(unpack(args))
end)
                        end
                    },
                    {
                        Title = "Cancel",
                        Callback = function()
                            print("Cancelled the script.")
                        end
                    }
                }
            })
        end
    })
-- Addons setup (keeping this as it might be needed for the button functionality)
SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})
InterfaceManager:SetFolder("FluentScriptHub")
SaveManager:SetFolder("FluentScriptHub/specific-game")
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)

Window:SelectTab(1)
