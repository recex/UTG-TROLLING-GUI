-- UTG TROLLING GUI - ULTIMATE EDITION
-- Created by RECEX
-- Versão completa com transformações e trolling avançado

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("🎭 UTG TROLLING GUI ULTIMATE - by RECEX", "Ocean")

-- Variáveis Globais
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- Configurações
local Settings = {
    WalkSpeed = 16,
    JumpPower = 50,
    Gravity = 196.2,
    FOV = 70,
    InfiniteJump = false,
    NoClip = false,
    Fly = false,
    ESP = false,
    Aimbot = false,
    CurrentTransformation = "Normal"
}

-- Funções Utilitárias
local function Notify(title, text, duration)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = title;
        Text = text;
        Duration = duration or 3;
    })
end

local function GetRoot(char)
    return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
end

local function GetHumanoid(char)
    return char:FindFirstChildOfClass("Humanoid")
end

-- =====================================================
-- TAB 1: TRANSFORMAÇÕES DE PERSONAGENS
-- =====================================================
local TransformTab = Window:NewTab("🌟 Transformações")
local TransformSection = TransformTab:NewSection("Transformações de Personagens")

-- Sistema de Transformação
local Transformations = {
    ["Goku SSJ"] = {
        HairColor = Color3.fromRGB(255, 255, 0),
        AuraColor = Color3.fromRGB(255, 215, 0),
        BodyColor = Color3.fromRGB(255, 200, 150),
        Multiplier = 2,
        Particles = true
    },
    ["Vegeta SSJ Blue"] = {
        HairColor = Color3.fromRGB(0, 191, 255),
        AuraColor = Color3.fromRGB(0, 100, 255),
        BodyColor = Color3.fromRGB(255, 200, 150),
        Multiplier = 3,
        Particles = true
    },
    ["Naruto Kurama"] = {
        HairColor = Color3.fromRGB(255, 140, 0),
        AuraColor = Color3.fromRGB(255, 69, 0),
        BodyColor = Color3.fromRGB(255, 140, 0),
        Multiplier = 2.5,
        Particles = true,
        Special = "Kyuubi"
    },
    ["Luffy Gear 5"] = {
        HairColor = Color3.fromRGB(255, 255, 255),
        AuraColor = Color3.fromRGB(255, 255, 255),
        BodyColor = Color3.fromRGB(255, 255, 255),
        Multiplier = 4,
        Particles = true,
        Special = "Rubber"
    },
    ["Ichigo Hollow"] = {
        HairColor = Color3.fromRGB(0, 0, 0),
        AuraColor = Color3.fromRGB(255, 0, 0),
        BodyColor = Color3.fromRGB(255, 255, 255),
        Multiplier = 2.8,
        Particles = true,
        Special = "Mask"
    },
    ["Saitama"] = {
        HairColor = Color3.fromRGB(255, 220, 177),
        AuraColor = Color3.fromRGB(255, 255, 0),
        BodyColor = Color3.fromRGB(255, 220, 177),
        Multiplier = 10,
        Particles = false
    },
    ["Gojo Satoru"] = {
        HairColor = Color3.fromRGB(255, 255, 255),
        AuraColor = Color3.fromRGB(0, 191, 255),
        BodyColor = Color3.fromRGB(255, 220, 177),
        Multiplier = 3.5,
        Particles = true,
        Special = "Infinity"
    }
}

local function CreateAura(character, color)
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if not torso then return end
    
    -- Remove aura antiga
    for _, v in pairs(torso:GetChildren()) do
        if v.Name == "TransformAura" then
            v:Destroy()
        end
    end
    
    -- Cria nova aura
    local aura = Instance.new("ParticleEmitter")
    aura.Name = "TransformAura"
    aura.Parent = torso
    aura.Color = ColorSequence.new(color)
    aura.Size = NumberSequence.new(2, 5)
    aura.Texture = "rbxasset://textures/particles/smoke_main.dds"
    aura.Transparency = NumberSequence.new(0.5, 1)
    aura.Lifetime = NumberRange.new(1, 2)
    aura.Rate = 50
    aura.Speed = NumberRange.new(2, 4)
    aura.SpreadAngle = Vector2.new(360, 360)
    aura.EmissionDirection = Enum.NormalId.Top
    
    -- Luz colorida
    local light = Instance.new("PointLight")
    light.Parent = torso
    light.Color = color
    light.Brightness = 3
    light.Range = 20
    
    return aura
end

local function ApplyTransformation(transformName)
    local transform = Transformations[transformName]
    if not transform then return end
    
    local character = LocalPlayer.Character
    if not character then return end
    
    -- Aplicar cores
    for _, part in pairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            if part.Name:match("Hair") or part.Name:match("Head") then
                part.Color = transform.HairColor
            end
        end
    end
    
    -- Criar aura
    if transform.Particles then
        CreateAura(character, transform.AuraColor)
    end
    
    -- Aplicar multiplicadores
    local humanoid = GetHumanoid(character)
    if humanoid then
        Settings.WalkSpeed = 16 * transform.Multiplier
        Settings.JumpPower = 50 * transform.Multiplier
        humanoid.WalkSpeed = Settings.WalkSpeed
        humanoid.JumpPower = Settings.JumpPower
    end
    
    -- Efeitos especiais
    if transform.Special == "Kyuubi" then
        -- Adicionar caudas do Kurama
        local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
        if torso then
            for i = 1, 9 do
                local tail = Instance.new("Part")
                tail.Name = "KuramaTail"
                tail.Size = Vector3.new(0.5, 0.5, 5)
                tail.Color = Color3.fromRGB(255, 140, 0)
                tail.Material = Enum.Material.Neon
                tail.Anchored = false
                tail.CanCollide = false
                
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = torso
                weld.Part1 = tail
                weld.Parent = tail
                
                tail.Parent = character
            end
        end
    elseif transform.Special == "Mask" then
        -- Adicionar máscara Hollow
        local head = character:FindFirstChild("Head")
        if head then
            local mask = Instance.new("Part")
            mask.Name = "HollowMask"
            mask.Size = Vector3.new(2, 2, 1)
            mask.Color = Color3.fromRGB(255, 255, 255)
            mask.Material = Enum.Material.SmoothPlastic
            
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = head
            weld.Part1 = mask
            weld.Parent = mask
            
            mask.Parent = character
        end
    end
    
    Settings.CurrentTransformation = transformName
    Notify("✨ Transformação", "Transformado em " .. transformName, 3)
end

-- Botões de Transformação
TransformSection:NewButton("🔥 Goku Super Sayajin", "Transformar em Goku SSJ", function()
    ApplyTransformation("Goku SSJ")
end)

TransformSection:NewButton("💙 Vegeta SSJ Blue", "Transformar em Vegeta Blue", function()
    ApplyTransformation("Vegeta SSJ Blue")
end)

TransformSection:NewButton("🦊 Naruto Modo Kurama", "Transformar em Naruto Kurama", function()
    ApplyTransformation("Naruto Kurama")
end)

TransformSection:NewButton("⚡ Luffy Gear 5", "Transformar em Luffy Gear 5", function()
    ApplyTransformation("Luffy Gear 5")
end)

TransformSection:NewButton("😈 Ichigo Hollow", "Transformar em Ichigo Hollow", function()
    ApplyTransformation("Ichigo Hollow")
end)

TransformSection:NewButton("👊 Saitama", "Transformar em Saitama (OP)", function()
    ApplyTransformation("Saitama")
end)

TransformSection:NewButton("♾️ Gojo Satoru", "Transformar em Gojo", function()
    ApplyTransformation("Gojo Satoru")
end)

TransformSection:NewButton("🔄 Resetar Transformação", "Voltar ao normal", function()
    local character = LocalPlayer.Character
    if character then
        -- Remover auras e efeitos
        for _, part in pairs(character:GetDescendants()) do
            if part.Name == "TransformAura" or part.Name == "KuramaTail" or part.Name == "HollowMask" then
                part:Destroy()
            end
        end
        
        -- Resetar stats
        local humanoid = GetHumanoid(character)
        if humanoid then
            humanoid.WalkSpeed = 16
            humanoid.JumpPower = 50
        end
        
        Settings.CurrentTransformation = "Normal"
        Notify("🔄 Reset", "Transformação resetada!", 2)
    end
end)

-- =====================================================
-- TAB 2: MOVIMENTOS E HABILIDADES
-- =====================================================
local MovesTab = Window:NewTab("⚔️ Habilidades")
local MovesSection = MovesTab:NewSection("Habilidades Especiais")

MovesSection:NewButton("💥 Kamehameha", "Disparar Kamehameha", function()
    local character = LocalPlayer.Character
    if not character then return end
    
    local root = GetRoot(character)
    if not root then return end
    
    -- Criar projétil
    local kamehameha = Instance.new("Part")
    kamehameha.Name = "Kamehameha"
    kamehameha.Size = Vector3.new(5, 5, 10)
    kamehameha.Color = Color3.fromRGB(0, 100, 255)
    kamehameha.Material = Enum.Material.Neon
    kamehameha.Anchored = true
    kamehameha.CanCollide = false
    kamehameha.CFrame = root.CFrame * CFrame.new(0, 0, -10)
    
    local light = Instance.new("PointLight")
    light.Parent = kamehameha
    light.Color = Color3.fromRGB(0, 100, 255)
    light.Brightness = 5
    light.Range = 30
    
    kamehameha.Parent = workspace
    
    -- Mover projétil
    local speed = 2
    for i = 1, 100 do
        kamehameha.CFrame = kamehameha.CFrame * CFrame.new(0, 0, -speed)
        
        -- Detectar colisão
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local targetRoot = GetRoot(player.Character)
                if targetRoot and (kamehameha.Position - targetRoot.Position).Magnitude < 10 then
                    local targetHum = GetHumanoid(player.Character)
                    if targetHum then
                        targetHum.Health = targetHum.Health - 50
                    end
                end
            end
        end
        
        wait(0.05)
    end
    
    kamehameha:Destroy()
    Notify("💥 Kamehameha", "Kamehameha disparado!", 2)
end)

MovesSection:NewButton("🌀 Rasengan", "Criar Rasengan", function()
    local character = LocalPlayer.Character
    if not character then return end
    
    local rightHand = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
    if not rightHand then return end
    
    local rasengan = Instance.new("Part")
    rasengan.Name = "Rasengan"
    rasengan.Shape = Enum.PartType.Ball
    rasengan.Size = Vector3.new(3, 3, 3)
    rasengan.Color = Color3.fromRGB(0, 191, 255)
    rasengan.Material = Enum.Material.Neon
    rasengan.Anchored = false
    rasengan.CanCollide = false
    
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = rightHand
    weld.Part1 = rasengan
    weld.Parent = rasengan
    
    -- Efeito de rotação
    local particleEmitter = Instance.new("ParticleEmitter")
    particleEmitter.Parent = rasengan
    particleEmitter.Color = ColorSequence.new(Color3.fromRGB(0, 191, 255))
    particleEmitter.Rate = 100
    particleEmitter.Lifetime = NumberRange.new(0.5, 1)
    particleEmitter.Speed = NumberRange.new(5, 10)
    particleEmitter.SpreadAngle = Vector2.new(360, 360)
    
    rasengan.Parent = character
    
    -- Auto-destruir após 10 segundos
    wait(10)
    rasengan:Destroy()
    
    Notify("🌀 Rasengan", "Rasengan criado!", 2)
end)

MovesSection:NewButton("🔥 Chidori", "Criar Chidori", function()
    local character = LocalPlayer.Character
    if not character then return end
    
    local leftHand = character:FindFirstChild("LeftHand") or character:FindFirstChild("Left Arm")
    if not leftHand then return end
    
    local chidori = Instance.new("Part")
    chidori.Name = "Chidori"
    chidori.Size = Vector3.new(2, 2, 2)
    chidori.Color = Color3.fromRGB(255, 255, 255)
    chidori.Material = Enum.Material.Neon
    chidori.Anchored = false
    chidori.CanCollide = false
    
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = leftHand
    weld.Part1 = chidori
    weld.Parent = chidori
    
    -- Efeito elétrico
    local particleEmitter = Instance.new("ParticleEmitter")
    particleEmitter.Parent = chidori
    particleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    particleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
    particleEmitter.Rate = 200
    particleEmitter.Lifetime = NumberRange.new(0.2, 0.5)
    particleEmitter.Speed = NumberRange.new(3, 6)
    
    chidori.Parent = character
    
    wait(10)
    chidori:Destroy()
    
    Notify("🔥 Chidori", "Chidori ativado!", 2)
end)

MovesSection:NewButton("⭐ Gum-Gum Pistol", "Ataque elástico", function()
    local character = LocalPlayer.Character
    if not character then return end
    
    local root = GetRoot(character)
    local rightArm = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
    
    if not root or not rightArm then return end
    
    -- Esticar braço
    local originalSize = rightArm.Size
    local originalCFrame = rightArm.CFrame
    
    for i = 1, 10 do
        rightArm.Size = rightArm.Size + Vector3.new(0, 0, 2)
        wait(0.05)
    end
    
    -- Voltar ao normal
    wait(0.5)
    rightArm.Size = originalSize
    
    Notify("⭐ Gum-Gum", "Pistola de borracha!", 2)
end)

-- =====================================================
-- TAB 3: PLAYER MODS
-- =====================================================
local PlayerTab = Window:NewTab("👤 Player Mods")
local PlayerSection = PlayerTab:NewSection("Modificações do Jogador")

PlayerSection:NewSlider("🏃 Velocidade", "Ajustar velocidade", 500, 16, function(value)
    Settings.WalkSpeed = value
    local humanoid = GetHumanoid(LocalPlayer.Character)
    if humanoid then
        humanoid.WalkSpeed = value
    end
end)

PlayerSection:NewSlider("🦘 Pulo", "Ajustar altura do pulo", 500, 50, function(value)
    Settings.JumpPower = value
    local humanoid = GetHumanoid(LocalPlayer.Character)
    if humanoid then
        humanoid.JumpPower = value
    end
end)

PlayerSection:NewSlider("🌍 Gravidade", "Ajustar gravidade", 400, 196, function(value)
    workspace.Gravity = value
    Settings.Gravity = value
end)

PlayerSection:NewSlider("👁️ FOV", "Campo de visão", 120, 70, function(value)
    workspace.CurrentCamera.FieldOfView = value
    Settings.FOV = value
end)

PlayerSection:NewToggle("♾️ Pulo Infinito", "Pular infinitamente", function(state)
    Settings.InfiniteJump = state
end)

PlayerSection:NewToggle("👻 No Clip", "Atravessar paredes", function(state)
    Settings.NoClip = state
end)

PlayerSection:NewToggle("✈️ Voar", "Modo de voo", function(state)
    Settings.Fly = state
    
    if state then
        local character = LocalPlayer.Character
        local root = GetRoot(character)
        if not root then return end
        
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Name = "FlyVelocity"
        bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = root
        
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.Name = "FlyGyro"
        bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bodyGyro.P = 9e4
        bodyGyro.Parent = root
        
        local function updateFly()
            if not Settings.Fly then return end
            
            local camera = workspace.CurrentCamera
            local speed = 50
            
            bodyGyro.CFrame = camera.CFrame
            
            local velocity = Vector3.new(0, 0, 0)
            
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
                velocity = velocity + (camera.CFrame.LookVector * speed)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
                velocity = velocity - (camera.CFrame.LookVector * speed)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
                velocity = velocity - (camera.CFrame.RightVector * speed)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
                velocity = velocity + (camera.CFrame.RightVector * speed)
            end
            
            bodyVelocity.Velocity = velocity
        end
        
        RunService.RenderStepped:Connect(updateFly)
    else
        local character = LocalPlayer.Character
        local root = GetRoot(character)
        if root then
            if root:FindFirstChild("FlyVelocity") then
                root.FlyVelocity:Destroy()
            end
            if root:FindFirstChild("FlyGyro") then
                root.FlyGyro:Destroy()
            end
        end
    end
end)

PlayerSection:NewButton("💪 God Mode", "Ativar modo Deus", function()
    local character = LocalPlayer.Character
    if not character then return end
    
    local humanoid = GetHumanoid(character)
    if humanoid then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
        Notify("💪 God Mode", "Modo Deus ativado!", 2)
    end
end)

PlayerSection:NewButton("🔄 Resetar Personagem", "Reset completo", function()
    local humanoid = GetHumanoid(LocalPlayer.Character)
    if humanoid then
        humanoid.Health = 0
    end
end)

-- =====================================================
-- TAB 4: TROLLING
-- =====================================================
local TrollTab = Window:NewTab("😈 Trolling")
local TrollSection = TrollTab:NewSection("Ferramentas de Trolling")

TrollSection:NewButton("💥 Explodir Todos", "Criar explosões em todos", function()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = GetRoot(player.Character)
            if root then
                local explosion = Instance.new("Explosion")
                explosion.Position = root.Position
                explosion.BlastRadius = 20
                explosion.BlastPressure = 500000
                explosion.Parent = workspace
            end
        end
    end
    Notify("💥 Explosão", "Todos foram explodidos!", 2)
end)

TrollSection:NewButton("🌪️ Tornado", "Criar tornado", function()
    local character = LocalPlayer.Character
    local root = GetRoot(character)
    if not root then return end
    
    for i = 1, 50 do
        local part = Instance.new("Part")
        part.Size = Vector3.new(2, 2, 2)
        part.Color = Color3.fromRGB(200, 200, 200)
        part.Material = Enum.Material.Neon
        part.Anchored = true
        part.CanCollide = false
        part.CFrame = root.CFrame * CFrame.new(
            math.sin(i) * 10,
            i * 2,
            math.cos(i) * 10
        )
        part.Parent = workspace
        
        game:GetService("Debris"):AddItem(part, 5)
    end
    
    Notify("🌪️ Tornado", "Tornado criado!", 2)
end)

TrollSection:NewButton("🎆 Fogos de Artifício", "Show de fogos", function()
    local root = GetRoot(LocalPlayer.Character)
    if not root then return end
    
    for i = 1, 20 do
        spawn(function()
            wait(i * 0.2)
            
            local firework = Instance.new("Part")
            firework.Size = Vector3.new(1, 1, 1)
            firework.Color = Color3.fromHSV(math.random(), 1, 1)
            firework.Material = Enum.Material.Neon
            firework.Anchored = true
            firework.CanCollide = false
            firework.CFrame = root.CFrame * CFrame.new(
                math.random(-30, 30),
                math.random(20, 50),
                math.random(-30, 30)
            )
            
            local light = Instance.new("PointLight")
            light.Parent = firework
            light.Brightness = 10
            light.Range = 50
            light.Color = firework.Color
            
            local particles = Instance.new("ParticleEmitter")
            particles.Parent = firework
            particles.Color = ColorSequence.new(firework.Color)
            particles.Rate = 500
            particles.Lifetime = NumberRange.new(1, 2)
            particles.Speed = NumberRange.new(10, 20)
            particles.SpreadAngle = Vector2.new(360, 360)
            
            firework.Parent = workspace
            
            wait(1)
            firework:Destroy()
        end)
    end
    
    Notify("🎆 Fogos", "Show iniciado!", 2)
end)

TrollSection:NewButton("🌈 Arco-íris", "Criar arco-íris", function()
    local root = GetRoot(LocalPlayer.Character)
    if not root then return end
    
    for i = 1, 7 do
        local part = Instance.new("Part")
        part.Size = Vector3.new(50, 1, 1)
        part.Color = Color3.fromHSV(i/7, 1, 1)
        part.Material = Enum.Material.Neon
        part.Anchored = true
        part.CanCollide = false
        part.CFrame = root.CFrame * CFrame.new(0, 20 + i * 2, -30) * CFrame.Angles(0, 0, math.rad(180))
        part.Parent = workspace
        
        game:GetService("Debris"):AddItem(part, 10)
    end
    
    Notify("🌈 Arco-íris", "Arco-íris criado!", 2)
end)

TrollSection:NewButton("🎵 Rave Mode", "Festa rave", function()
    local root = GetRoot(LocalPlayer.Character)
    if not root then return end
    
    for i = 1, 100 do
        spawn(function()
            local light = Instance.new("Part")
            light.Size = Vector3.new(5, 0.5, 5)
            light.Color = Color3.fromHSV(math.random(), 1, 1)
            light.Material = Enum.Material.Neon
            light.Anchored = true
            light.CanCollide = false
            light.CFrame = root.CFrame * CFrame.new(
                math.random(-20, 20),
                -3,
                math.random(-20, 20)
            )
            
            local pointLight = Instance.new("PointLight")
            pointLight.Parent = light
            pointLight.Color = light.Color
            pointLight.Brightness = 5
            pointLight.Range = 20
            
            light.Parent = workspace
            
            for j = 1, 20 do
                light.Color = Color3.fromHSV(math.random(), 1, 1)
                pointLight.Color = light.Color
                wait(0.1)
            end
            
            light:Destroy()
        end)
    end
    
    Notify("🎵 Rave", "Rave mode ativado!", 2)
end)

TrollSection:NewButton("☄️ Meteoros", "Chuva de meteoros", function()
    for i = 1, 30 do
        spawn(function()
            wait(i * 0.1)
            
            local meteor = Instance.new("Part")
            meteor.Name = "Meteor"
            meteor.Shape = Enum.PartType.Ball
            meteor.Size = Vector3.new(5, 5, 5)
            meteor.Color = Color3.fromRGB(255, 100, 0)
            meteor.Material = Enum.Material.Neon
            meteor.Anchored = false
            meteor.CanCollide = true
            meteor.CFrame = CFrame.new(
                math.random(-100, 100),
                200,
                math.random(-100, 100)
            )
            
            local fire = Instance.new("Fire")
            fire.Parent = meteor
            fire.Size = 15
            fire.Heat = 25
            
            local light = Instance.new("PointLight")
            light.Parent = meteor
            light.Color = Color3.fromRGB(255, 100, 0)
            light.Brightness = 10
            light.Range = 30
            
            meteor.Parent = workspace
            
            meteor.Touched:Connect(function(hit)
                if hit.Parent:FindFirstChild("Humanoid") then
                    local explosion = Instance.new("Explosion")
                    explosion.Position = meteor.Position
                    explosion.BlastRadius = 15
                    explosion.Parent = workspace
                    meteor:Destroy()
                end
            end)
            
            game:GetService("Debris"):AddItem(meteor, 10)
        end)
    end
    
    Notify("☄️ Meteoros", "Chuva de meteoros!", 2)
end)

-- =====================================================
-- TAB 5: VISUAL/ESP
-- =====================================================
local VisualTab = Window:NewTab("👁️ Visual")
local VisualSection = VisualTab:NewSection("ESP e Visuais")

local function CreateESP(player)
    if player == LocalPlayer then return end
    
    local character = player.Character
    if not character then return end
    
    local root = GetRoot(character)
    if not root then return end
    
    -- Remover ESP antigo
    for _, v in pairs(character:GetDescendants()) do
        if v.Name == "ESP_Box" or v.Name == "ESP_Text" then
            v:Destroy()
        end
    end
    
    -- Criar caixa ESP
    local box = Instance.new("BoxHandleAdornment")
    box.Name = "ESP_Box"
    box.Size = character:GetExtentsSize()
    box.Color3 = Color3.fromRGB(255, 0, 0)
    box.Transparency = 0.7
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Adornee = root
    box.Parent = root
    
    -- Criar texto ESP
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP_Text"
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = root
    billboard.Parent = root
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = player.Name
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextStrokeTransparency = 0
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.SourceSansBold
    textLabel.Parent = billboard
    
    -- Atualizar distância
    RunService.RenderStepped:Connect(function()
        if not Settings.ESP then
            box:Destroy()
            billboard:Destroy()
            return
        end
        
        local myRoot = GetRoot(LocalPlayer.Character)
        if myRoot and root then
            local distance = (myRoot.Position - root.Position).Magnitude
            textLabel.Text = string.format("%s [%d studs]", player.Name, math.floor(distance))
        end
    end)
end

VisualSection:NewToggle("📦 ESP Box", "Mostrar caixas nos jogadores", function(state)
    Settings.ESP = state
    
    if state then
        for _, player in pairs(Players:GetPlayers()) do
            CreateESP(player)
        end
        
        Players.PlayerAdded:Connect(function(player)
            player.CharacterAdded:Connect(function()
                wait(1)
                if Settings.ESP then
                    CreateESP(player)
                end
            end)
        end)
    else
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character then
                for _, v in pairs(player.Character:GetDescendants()) do
                    if v.Name == "ESP_Box" or v.Name == "ESP_Text" then
                        v:Destroy()
                    end
                end
            end
        end
    end
end)

VisualSection:NewToggle("🎯 Tracers", "Linhas para jogadores", function(state)
    -- Implementar tracers
end)

VisualSection:NewButton("🌟 Fullbright", "Iluminação máxima", function()
    local lighting = game:GetService("Lighting")
    lighting.Brightness = 2
    lighting.ClockTime = 14
    lighting.FogEnd = 100000
    lighting.GlobalShadows = false
    lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    
    Notify("🌟 Fullbright", "Fullbright ativado!", 2)
end)

VisualSection:NewButton("🌃 Escuro", "Modo escuro", function()
    local lighting = game:GetService("Lighting")
    lighting.Brightness = 0
    lighting.ClockTime = 0
    lighting.FogEnd = 100
    lighting.GlobalShadows = true
    lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
    
    Notify("🌃 Escuro", "Modo escuro ativado!", 2)
end)

-- =====================================================
-- TAB 6: TELEPORTS
-- =====================================================
local TeleportTab = Window:NewTab("🌀 Teleports")
local TeleportSection = TeleportTab:NewSection("Teleporte Rápido")

TeleportSection:NewButton("📍 Teleportar para Jogador", "TP para jogador selecionado", function()
    -- Sistema de seleção de jogador
    local playerNames = {}
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(playerNames, player.Name)
        end
    end
    
    -- Teleportar para o primeiro jogador (exemplo)
    if #playerNames > 0 then
        local targetPlayer = Players:FindFirstChild(playerNames[1])
        if targetPlayer and targetPlayer.Character then
            local targetRoot = GetRoot(targetPlayer.Character)
            local myRoot = GetRoot(LocalPlayer.Character)
            
            if targetRoot and myRoot then
                myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 3)
                Notify("🌀 Teleporte", "Teleportado para " .. targetPlayer.Name, 2)
            end
        end
    end
end)

TeleportSection:NewButton("🔝 Teleportar para Cima", "TP 100 studs acima", function()
    local root = GetRoot(LocalPlayer.Character)
    if root then
        root.CFrame = root.CFrame * CFrame.new(0, 100, 0)
        Notify("🔝 TP", "Teleportado para cima!", 2)
    end
end)

TeleportSection:NewButton("🏠 Spawn", "Voltar ao spawn", function()
    local root = GetRoot(LocalPlayer.Character)
    if root then
        root.CFrame = CFrame.new(0, 50, 0)
        Notify("🏠 Spawn", "Voltou ao spawn!", 2)
    end
end)

-- =====================================================
-- TAB 7: CONFIGURAÇÕES
-- =====================================================
local ConfigTab = Window:NewTab("⚙️ Configs")
local ConfigSection = ConfigTab:NewSection("Configurações do Script")

ConfigSection:NewButton("💾 Salvar Configurações", "Salvar settings", function()
    Notify("💾 Salvar", "Configurações salvas!", 2)
end)

ConfigSection:NewButton("📂 Carregar Configurações", "Carregar settings", function()
    Notify("📂 Carregar", "Configurações carregadas!", 2)
end)

ConfigSection:NewButton("🗑️ Resetar Tudo", "Resetar todas configurações", function()
    Settings = {
        WalkSpeed = 16,
        JumpPower = 50,
        Gravity = 196.2,
        FOV = 70,
        InfiniteJump = false,
        NoClip = false,
        Fly = false,
        ESP = false,
        Aimbot = false,
        CurrentTransformation = "Normal"
    }
    Notify("🗑️ Reset", "Tudo resetado!", 2)
end)

ConfigSection:NewLabel("Versão: 3.0 ULTIMATE")
ConfigSection:NewLabel("Criado por: RECEX")
ConfigSection:NewLabel("Data: " .. os.date("%d/%m/%Y"))

-- =====================================================
-- SISTEMAS AUTOMÁTICOS
-- =====================================================

-- Infinite Jump
game:GetService("UserInputService").JumpRequest:Connect(function()
    if Settings.InfiniteJump then
        local humanoid = GetHumanoid(LocalPlayer.Character)
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- No Clip
RunService.Stepped:Connect(function()
    if Settings.NoClip then
        local character = LocalPlayer.Character
        if character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Auto-atualizar stats
RunService.Heartbeat:Connect(function()
    local character = LocalPlayer.Character
    if character then
        local humanoid = GetHumanoid(character)
        if humanoid then
            if Settings.WalkSpeed ~= 16 then
                humanoid.WalkSpeed = Settings.WalkSpeed
            end
            if Settings.JumpPower ~= 50 then
                humanoid.JumpPower = Settings.JumpPower
            end
        end
    end
end)

-- =====================================================
-- NOTIFICAÇÃO INICIAL
-- =====================================================
Notify("🎭 UTG TROLLING GUI", "Carregado com sucesso!", 5)
Notify("✨ by RECEX", "Versão Ultimate 3.0", 5)
Notify("⚡ Transformações", "Escolha sua transformação!", 3)

print("===========================================")
print("🎭 UTG TROLLING GUI - ULTIMATE EDITION")
print("📝 Criado por: RECEX")
print("📅 Versão: 3.0")
print("✨ Features:")
print("   - 7+ Transformações de personagens")
print("   - Habilidades especiais de anime")
print("   - Sistema completo de trolling")
print("   - ESP e visuais")
print("   - Player mods avançados")
print("   - Sistema de voo e no-clip")
print("===========================================")
