-- UTG+ Universal Transform GUI
-- Mais transformações e efeitos!

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- ============================================
-- CRIAR GUI
-- ============================================
local OldGui = game.CoreGui:FindFirstChild("UTG_Plus")
if OldGui then OldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UTG_Plus"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game.CoreGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 480, 0, 600)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -300)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 18)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

-- Stroke
local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(80, 0, 200)
Stroke.Thickness = 2
Stroke.Parent = MainFrame

-- Gradient animado no stroke
local GradientStroke = Instance.new("UIGradient")
GradientStroke.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(200, 0, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 100, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 0, 255))
})
GradientStroke.Parent = Stroke

-- Background gradient
local BgGradient = Instance.new("UIGradient")
BgGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 8, 28)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 5, 15))
})
BgGradient.Rotation = 135
BgGradient.Parent = MainFrame

-- ============================================
-- TOPBAR
-- ============================================
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 55)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 8, 35)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local TopGradient = Instance.new("UIGradient")
TopGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 0, 180)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 0, 80))
})
TopGradient.Rotation = 90
TopGradient.Parent = TopBar

-- Logo/Título
local LogoFrame = Instance.new("Frame")
LogoFrame.Size = UDim2.new(0, 40, 0, 40)
LogoFrame.Position = UDim2.new(0, 10, 0.5, -20)
LogoFrame.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
LogoFrame.Parent = TopBar
Instance.new("UICorner", LogoFrame).CornerRadius = UDim.new(0, 8)

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(1, 0, 1, 0)
LogoText.BackgroundTransparency = 1
LogoText.Text = "⚡"
LogoText.TextSize = 22
LogoText.Font = Enum.Font.GothamBold
LogoText.Parent = LogoFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 200, 0, 25)
Title.Position = UDim2.new(0, 60, 0, 8)
Title.BackgroundTransparency = 1
Title.Text = "UTG+ Transforms"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(0, 200, 0, 18)
SubTitle.Position = UDim2.new(0, 60, 0, 32)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Universal Transform GUI"
SubTitle.TextColor3 = Color3.fromRGB(160, 100, 255)
SubTitle.TextSize = 11
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = TopBar

-- Botão fechar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -42, 0.5, -16)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 80)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

-- Botão minimizar
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 32, 0, 32)
MinBtn.Position = UDim2.new(1, -80, 0.5, -16)
MinBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 0)
MinBtn.Text = "–"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 18
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

-- ============================================
-- TABS
-- ============================================
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -20, 0, 36)
TabBar.Position = UDim2.new(0, 10, 0, 62)
TabBar.BackgroundColor3 = Color3.fromRGB(18, 10, 40)
TabBar.BorderSizePixel = 0
TabBar.Parent = MainFrame
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 10)

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Padding = UDim.new(0, 4)
TabLayout.Parent = TabBar

local TabPadding = Instance.new("UIPadding")
TabPadding.PaddingLeft = UDim.new(0, 4)
TabPadding.PaddingTop = UDim.new(0, 4)
TabPadding.Parent = TabBar

-- Content area
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -20, 0, 470)
ContentFrame.Position = UDim2.new(0, 10, 0, 105)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- Status bar
local StatusBar = Instance.new("Frame")
StatusBar.Size = UDim2.new(1, -20, 0, 28)
StatusBar.Position = UDim2.new(0, 10, 1, -34)
StatusBar.BackgroundColor3 = Color3.fromRGB(15, 8, 35)
StatusBar.BorderSizePixel = 0
StatusBar.Parent = MainFrame
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 8)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -10, 1, 0)
StatusLabel.Position = UDim2.new(0, 10, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "⚡ Pronto para transformar!"
StatusLabel.TextColor3 = Color3.fromRGB(160, 100, 255)
StatusLabel.TextSize = 11
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = StatusBar

local function setStatus(msg, color)
    StatusLabel.Text = msg
    StatusLabel.TextColor3 = color or Color3.fromRGB(160, 100, 255)
end

-- ============================================
-- SISTEMA DE TABS
-- ============================================
local tabs = {}
local tabContents = {}
local activeTab = nil

local tabData = {
    {name = "🐲 Anime", key = "anime"},
    {name = "👾 Chars", key = "chars"},
    {name = "💀 Horror", key = "horror"},
    {name = "⚙️ Config", key = "config"},
}

local function createTab(data, index)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(0, 100, 0, 28)
    TabBtn.BackgroundColor3 = Color3.fromRGB(25, 15, 55)
    TabBtn.Text = data.name
    TabBtn.TextColor3 = Color3.fromRGB(180, 150, 255)
    TabBtn.TextSize = 11
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.LayoutOrder = index
    TabBtn.Parent = TabBar
    Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 8)

    local Content = Instance.new("ScrollingFrame")
    Content.Size = UDim2.new(1, 0, 1, 0)
    Content.BackgroundTransparency = 1
    Content.BorderSizePixel = 0
    Content.ScrollBarThickness = 3
    Content.ScrollBarImageColor3 = Color3.fromRGB(120, 0, 255)
    Content.Visible = false
    Content.Parent = ContentFrame

    local CLayout = Instance.new("UIListLayout")
    CLayout.SortOrder = Enum.SortOrder.LayoutOrder
    CLayout.Padding = UDim.new(0, 8)
    CLayout.Parent = Content

    local CPadding = Instance.new("UIPadding")
    CPadding.PaddingTop = UDim.new(0, 5)
    CPadding.PaddingLeft = UDim.new(0, 2)
    CPadding.PaddingRight = UDim.new(0, 2)
    CPadding.Parent = Content

    tabs[data.key] = TabBtn
    tabContents[data.key] = Content

    CLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Content.CanvasSize = UDim2.new(0, 0, 0, CLayout.AbsoluteContentSize.Y + 10)
    end)

    TabBtn.MouseButton1Click:Connect(function()
        for key, btn in pairs(tabs) do
            btn.BackgroundColor3 = Color3.fromRGB(25, 15, 55)
            btn.TextColor3 = Color3.fromRGB(180, 150, 255)
        end
        for key, content in pairs(tabContents) do
            content.Visible = false
        end
        TabBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 220)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Content.Visible = true
        activeTab = data.key
    end)

    return TabBtn, Content
end

for i, data in ipairs(tabData) do
    createTab(data, i)
end

-- Ativar primeira tab
tabs["anime"].BackgroundColor3 = Color3.fromRGB(100, 0, 220)
tabs["anime"].TextColor3 = Color3.fromRGB(255, 255, 255)
tabContents["anime"].Visible = true
activeTab = "anime"

-- ============================================
-- SISTEMA DE TRANSFORMAÇÃO
-- ============================================
local currentMorphParts = {}
local originalCharacter = {}

local function cleanMorph()
    for _, v in pairs(currentMorphParts) do
        if v and v.Parent then
            v:Destroy()
        end
    end
    currentMorphParts = {}
end

local function saveOriginal()
    local char = LocalPlayer.Character
    if not char then return end
    originalCharacter = {}
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("SpecialMesh") or part:IsA("BasePart") then
            originalCharacter[part] = {
                Color = part:IsA("BasePart") and part.Color or nil,
                Size = part:IsA("BasePart") and part.Size or nil,
            }
        end
    end
end

local function applyColor(colorTable, transparency)
    local char = LocalPlayer.Character
    if not char then return end
    transparency = transparency or 0
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            local bodyPart = colorTable[part.Name]
            if bodyPart then
                TweenService:Create(part, TweenInfo.new(0.5), {
                    Color = bodyPart,
                    Transparency = transparency
                }):Play()
            end
        end
    end
end

local function applySize(sizeTable)
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") and sizeTable[part.Name] then
            TweenService:Create(part, TweenInfo.new(0.5), {
                Size = sizeTable[part.Name]
            }):Play()
        end
    end
end

local function addEffect(effectType, color, parent)
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    if effectType == "fire" then
        local fire = Instance.new("Fire")
        fire.Color = color or Color3.fromRGB(255, 100, 0)
        fire.SecondaryColor = Color3.fromRGB(255, 200, 0)
        fire.Size = 3
        fire.Heat = 5
        fire.Parent = parent or hrp
        table.insert(currentMorphParts, fire)

    elseif effectType == "sparkles" then
        local sp = Instance.new("Sparkles")
        sp.SparkleColor = color or Color3.fromRGB(255, 255, 255)
        sp.Parent = parent or hrp
        table.insert(currentMorphParts, sp)

    elseif effectType == "smoke" then
        local sm = Instance.new("Smoke")
        sm.Color = color or Color3.fromRGB(100, 100, 100)
        sm.Size = 2
        sm.Opacity = 0.3
        sm.Parent = parent or hrp
        table.insert(currentMorphParts, sm)

    elseif effectType == "selection" then
        local sel = Instance.new("SelectionBox")
        sel.Color3 = color or Color3.fromRGB(255, 255, 0)
        sel.LineThickness = 0.05
        sel.Adornee = parent or hrp
        sel.Parent = parent or hrp
        table.insert(currentMorphParts, sel)

    elseif effectType == "billboard" then
        local bb = Instance.new("BillboardGui")
        bb.Size = UDim2.new(0, 100, 0, 40)
        bb.StudsOffset = Vector3.new(0, 3.5, 0)
        bb.AlwaysOnTop = true
        bb.Parent = parent or hrp
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = color or "Transform"
        lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        lbl.TextSize = 14
        lbl.Font = Enum.Font.GothamBold
        lbl.TextStrokeTransparency = 0
        lbl.Parent = bb
        table.insert(currentMorphParts, bb)
    end
end

-- ============================================
-- CRIAR CARD DE TRANSFORMAÇÃO
-- ============================================
local function createTransformCard(parent, data, index)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1, -4, 0, 85)
    Card.BackgroundColor3 = Color3.fromRGB(18, 10, 40)
    Card.BorderSizePixel = 0
    Card.LayoutOrder = index
    Card.Parent = parent
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 10)

    -- Faixa colorida lateral
    local Accent = Instance.new("Frame")
    Accent.Size = UDim2.new(0, 4, 1, 0)
    Accent.BackgroundColor3 = data.color or Color3.fromRGB(120, 0, 255)
    Accent.BorderSizePixel = 0
    Accent.Parent = Card
    Instance.new("UICorner", Accent).CornerRadius = UDim.new(0, 4)

    -- Emoji/ícone
    local Icon = Instance.new("TextLabel")
    Icon.Size = UDim2.new(0, 50, 0, 50)
    Icon.Position = UDim2.new(0, 12, 0.5, -25)
    Icon.BackgroundColor3 = Color3.fromRGB(25, 15, 55)
    Icon.Text = data.icon or "⚡"
    Icon.TextSize = 26
    Icon.Font = Enum.Font.GothamBold
    Icon.Parent = Card
    Instance.new("UICorner", Icon).CornerRadius = UDim.new(0, 10)

    -- Nome
    local NameLbl = Instance.new("TextLabel")
    NameLbl.Size = UDim2.new(0, 200, 0, 22)
    NameLbl.Position = UDim2.new(0, 72, 0, 12)
    NameLbl.BackgroundTransparency = 1
    NameLbl.Text = data.name
    NameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    NameLbl.TextSize = 14
    NameLbl.Font = Enum.Font.GothamBold
    NameLbl.TextXAlignment = Enum.TextXAlignment.Left
    NameLbl.Parent = Card

    -- Descrição
    local DescLbl = Instance.new("TextLabel")
    DescLbl.Size = UDim2.new(0, 200, 0, 18)
    DescLbl.Position = UDim2.new(0, 72, 0, 34)
    DescLbl.BackgroundTransparency = 1
    DescLbl.Text = data.desc or ""
    DescLbl.TextColor3 = Color3.fromRGB(160, 130, 220)
    DescLbl.TextSize = 11
    DescLbl.Font = Enum.Font.Gotham
    DescLbl.TextXAlignment = Enum.TextXAlignment.Left
    DescLbl.Parent = Card

    -- Tags
    local TagLbl = Instance.new("TextLabel")
    TagLbl.Size = UDim2.new(0, 200, 0, 14)
    TagLbl.Position = UDim2.new(0, 72, 0, 52)
    TagLbl.BackgroundTransparency = 1
    TagLbl.Text = data.tags or ""
    TagLbl.TextColor3 = Color3.fromRGB(100, 80, 160)
    TagLbl.TextSize = 10
    TagLbl.Font = Enum.Font.Gotham
    TagLbl.TextXAlignment = Enum.TextXAlignment.Left
    TagLbl.Parent = Card

    -- Botão aplicar
    local ApplyBtn = Instance.new("TextButton")
    ApplyBtn.Size = UDim2.new(0, 80, 0, 30)
    ApplyBtn.Position = UDim2.new(1, -90, 0.5, -15)
    ApplyBtn.BackgroundColor3 = data.color or Color3.fromRGB(100, 0, 220)
    ApplyBtn.Text = "Aplicar"
    ApplyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ApplyBtn.TextSize = 12
    ApplyBtn.Font = Enum.Font.GothamBold
    ApplyBtn.Parent = Card
    Instance.new("UICorner", ApplyBtn).CornerRadius = UDim.new(0, 8)

    -- Hover
    ApplyBtn.MouseEnter:Connect(function()
        TweenService:Create(ApplyBtn, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(
                math.min((data.color or Color3.fromRGB(100,0,220)).R * 255 + 40, 255),
                math.min((data.color or Color3.fromRGB(100,0,220)).G * 255 + 40, 255),
                math.min((data.color or Color3.fromRGB(100,0,220)).B * 255 + 40, 255)
            )
        }):Play()
    end)
    ApplyBtn.MouseLeave:Connect(function()
        TweenService:Create(ApplyBtn, TweenInfo.new(0.2), {
            BackgroundColor3 = data.color or Color3.fromRGB(100, 0, 220)
        }):Play()
    end)

    ApplyBtn.MouseButton1Click:Connect(function()
        setStatus("⚡ Aplicando: " .. data.name .. "...", Color3.fromRGB(255, 200, 0))
        cleanMorph()
        local ok, err = pcall(data.apply)
        if ok then
            setStatus("✅ " .. data.name .. " aplicado!", Color3.fromRGB(100, 255, 100))
        else
            setStatus("❌ Erro: " .. tostring(err), Color3.fromRGB(255, 80, 80))
        end
    end)

    return Card
end

-- ============================================
-- BANCO DE TRANSFORMAÇÕES - ANIME
-- ============================================
local AnimeTransforms = {
    {
        name = "Naruto - Nine Tails",
        icon = "🦊",
        desc = "Modo Besta de Nove Caudas",
        tags = "#naruto #kyuubi #chakra",
        color = Color3.fromRGB(255, 80, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 120, 50),
                ["UpperTorso"] = Color3.fromRGB(255, 100, 30),
                ["LowerTorso"] = Color3.fromRGB(255, 100, 30),
                ["LeftUpperArm"] = Color3.fromRGB(255, 110, 40),
                ["RightUpperArm"] = Color3.fromRGB(255, 110, 40),
                ["LeftLowerArm"] = Color3.fromRGB(255, 110, 40),
                ["RightLowerArm"] = Color3.fromRGB(255, 110, 40),
                ["LeftHand"] = Color3.fromRGB(255, 110, 40),
                ["RightHand"] = Color3.fromRGB(255, 110, 40),
                ["LeftUpperLeg"] = Color3.fromRGB(255, 100, 30),
                ["RightUpperLeg"] = Color3.fromRGB(255, 100, 30),
                ["LeftLowerLeg"] = Color3.fromRGB(255, 100, 30),
                ["RightLowerLeg"] = Color3.fromRGB(255, 100, 30),
                ["LeftFoot"] = Color3.fromRGB(255, 100, 30),
                ["RightFoot"] = Color3.fromRGB(255, 100, 30),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("fire", Color3.fromRGB(255, 60, 0), hrp)
            addEffect("fire", Color3.fromRGB(255, 140, 0), char:FindFirstChild("Head"))
            addEffect("billboard", "🦊 Nine Tails", hrp)
            -- Speed boost
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 32 hum.JumpPower = 80 end
        end
    },
    {
        name = "Goku - Super Saiyan",
        icon = "⚡",
        desc = "Super Saiyajin - Aura dourada",
        tags = "#dragonball #goku #ssj",
        color = Color3.fromRGB(255, 220, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 220, 150),
                ["UpperTorso"] = Color3.fromRGB(255, 220, 150),
                ["LowerTorso"] = Color3.fromRGB(255, 220, 150),
                ["LeftUpperArm"] = Color3.fromRGB(255, 220, 150),
                ["RightUpperArm"] = Color3.fromRGB(255, 220, 150),
                ["LeftLowerArm"] = Color3.fromRGB(255, 220, 150),
                ["RightLowerArm"] = Color3.fromRGB(255, 220, 150),
                ["LeftHand"] = Color3.fromRGB(255, 220, 150),
                ["RightHand"] = Color3.fromRGB(255, 220, 150),
                ["LeftUpperLeg"] = Color3.fromRGB(255, 220, 150),
                ["RightUpperLeg"] = Color3.fromRGB(255, 220, 150),
                ["LeftLowerLeg"] = Color3.fromRGB(255, 220, 150),
                ["RightLowerLeg"] = Color3.fromRGB(255, 220, 150),
                ["LeftFoot"] = Color3.fromRGB(255, 220, 150),
                ["RightFoot"] = Color3.fromRGB(255, 220, 150),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(255, 255, 0), hrp)
            addEffect("fire", Color3.fromRGB(255, 220, 0), hrp)
            addEffect("billboard", "⚡ Super Saiyan", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 40 hum.JumpPower = 90 end
        end
    },
    {
        name = "Goku - Ultra Instinct",
        icon = "🌟",
        desc = "Instinto Superior - Prata e branco",
        tags = "#dragonball #goku #ultrainstinct",
        color = Color3.fromRGB(200, 220, 255),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(220, 230, 255),
                ["UpperTorso"] = Color3.fromRGB(200, 215, 255),
                ["LowerTorso"] = Color3.fromRGB(200, 215, 255),
                ["LeftUpperArm"] = Color3.fromRGB(210, 220, 255),
                ["RightUpperArm"] = Color3.fromRGB(210, 220, 255),
                ["LeftLowerArm"] = Color3.fromRGB(210, 220, 255),
                ["RightLowerArm"] = Color3.fromRGB(210, 220, 255),
                ["LeftHand"] = Color3.fromRGB(210, 220, 255),
                ["RightHand"] = Color3.fromRGB(210, 220, 255),
                ["LeftUpperLeg"] = Color3.fromRGB(200, 215, 255),
                ["RightUpperLeg"] = Color3.fromRGB(200, 215, 255),
                ["LeftLowerLeg"] = Color3.fromRGB(200, 215, 255),
                ["RightLowerLeg"] = Color3.fromRGB(200, 215, 255),
                ["LeftFoot"] = Color3.fromRGB(200, 215, 255),
                ["RightFoot"] = Color3.fromRGB(200, 215, 255),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(150, 200, 255), hrp)
            addEffect("sparkles", Color3.fromRGB(255, 255, 255), char:FindFirstChild("Head"))
            addEffect("billboard", "🌟 Ultra Instinct", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 60 hum.JumpPower = 100 end
        end
    },
    {
        name = "Ichigo - Bankai",
        icon = "🌑",
        desc = "Tensa Zangetsu - Nero e vermelho",
        tags = "#bleach #ichigo #bankai",
        color = Color3.fromRGB(20, 20, 20),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 220, 180),
                ["UpperTorso"] = Color3.fromRGB(15, 15, 15),
                ["LowerTorso"] = Color3.fromRGB(15, 15, 15),
                ["LeftUpperArm"] = Color3.fromRGB(15, 15, 15),
                ["RightUpperArm"] = Color3.fromRGB(15, 15, 15),
                ["LeftLowerArm"] = Color3.fromRGB(15, 15, 15),
                ["RightLowerArm"] = Color3.fromRGB(15, 15, 15),
                ["LeftHand"] = Color3.fromRGB(15, 15, 15),
                ["RightHand"] = Color3.fromRGB(15, 15, 15),
                ["LeftUpperLeg"] = Color3.fromRGB(15, 15, 15),
                ["RightUpperLeg"] = Color3.fromRGB(15, 15, 15),
                ["LeftLowerLeg"] = Color3.fromRGB(15, 15, 15),
                ["RightLowerLeg"] = Color3.fromRGB(15, 15, 15),
                ["LeftFoot"] = Color3.fromRGB(15, 15, 15),
                ["RightFoot"] = Color3.fromRGB(15, 15, 15),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("fire", Color3.fromRGB(0, 0, 0), hrp)
            addEffect("sparkles", Color3.fromRGB(200, 0, 0), hrp)
            addEffect("billboard", "🌑 Bankai", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 28 hum.JumpPower = 60 end
        end
    },
    {
        name = "Luffy - Gear 5",
        icon = "☁️",
        desc = "Nika - Branco e aura solar",
        tags = "#onepiece #luffy #gear5 #nika",
        color = Color3.fromRGB(255, 255, 255),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 255, 255),
                ["UpperTorso"] = Color3.fromRGB(255, 255, 255),
                ["LowerTorso"] = Color3.fromRGB(255, 255, 255),
                ["LeftUpperArm"] = Color3.fromRGB(255, 255, 255),
                ["RightUpperArm"] = Color3.fromRGB(255, 255, 255),
                ["LeftLowerArm"] = Color3.fromRGB(255, 255, 255),
                ["RightLowerArm"] = Color3.fromRGB(255, 255, 255),
                ["LeftHand"] = Color3.fromRGB(255, 255, 255),
                ["RightHand"] = Color3.fromRGB(255, 255, 255),
                ["LeftUpperLeg"] = Color3.fromRGB(255, 255, 255),
                ["RightUpperLeg"] = Color3.fromRGB(255, 255, 255),
                ["LeftLowerLeg"] = Color3.fromRGB(255, 255, 255),
                ["RightLowerLeg"] = Color3.fromRGB(255, 255, 255),
                ["LeftFoot"] = Color3.fromRGB(255, 255, 255),
                ["RightFoot"] = Color3.fromRGB(255, 255, 255),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(255, 220, 50), hrp)
            addEffect("fire", Color3.fromRGB(255, 255, 200), hrp)
            addEffect("billboard", "☁️ Gear 5 - NIKA!", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 35 hum.JumpPower = 110 end
        end
    },
    {
        name = "Tanjiro - Hinokami",
        icon = "🔥",
        desc = "Dança do Deus do Fogo - Kagura",
        tags = "#demonslayer #tanjiro #hinokami",
        color = Color3.fromRGB(255, 60, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(200, 120, 80),
                ["UpperTorso"] = Color3.fromRGB(30, 30, 80),
                ["LowerTorso"] = Color3.fromRGB(30, 30, 80),
                ["LeftUpperArm"] = Color3.fromRGB(200, 120, 80),
                ["RightUpperArm"] = Color3.fromRGB(200, 120, 80),
                ["LeftLowerArm"] = Color3.fromRGB(200, 120, 80),
                ["RightLowerArm"] = Color3.fromRGB(200, 120, 80),
                ["LeftHand"] = Color3.fromRGB(200, 120, 80),
                ["RightHand"] = Color3.fromRGB(200, 120, 80),
                ["LeftUpperLeg"] = Color3.fromRGB(30, 30, 80),
                ["RightUpperLeg"] = Color3.fromRGB(30, 30, 80),
                ["LeftLowerLeg"] = Color3.fromRGB(30, 30, 80),
                ["RightLowerLeg"] = Color3.fromRGB(30, 30, 80),
                ["LeftFoot"] = Color3.fromRGB(50, 50, 50),
                ["RightFoot"] = Color3.fromRGB(50, 50, 50),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("fire", Color3.fromRGB(255, 80, 0), hrp)
            addEffect("fire", Color3.fromRGB(255, 200, 0), char:FindFirstChild("UpperTorso"))
            addEffect("billboard", "🔥 Hinokami Kagura", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 26 hum.JumpPower = 70 end
        end
    },
    {
        name = "Zenitsu - Thunder",
        icon = "⚡",
        desc = "Primeira Forma - Trovão Bramindo",
        tags = "#demonslayer #zenitsu #thunder",
        color = Color3.fromRGB(255, 200, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 220, 150),
                ["UpperTorso"] = Color3.fromRGB(220, 150, 30),
                ["LowerTorso"] = Color3.fromRGB(220, 150, 30),
                ["LeftUpperArm"] = Color3.fromRGB(255, 220, 150),
                ["RightUpperArm"] = Color3.fromRGB(255, 220, 150),
                ["LeftLowerArm"] = Color3.fromRGB(255, 220, 150),
                ["RightLowerArm"] = Color3.fromRGB(255, 220, 150),
                ["LeftHand"] = Color3.fromRGB(255, 220, 150),
                ["RightHand"] = Color3.fromRGB(255, 220, 150),
                ["LeftUpperLeg"] = Color3.fromRGB(220, 150, 30),
                ["RightUpperLeg"] = Color3.fromRGB(220, 150, 30),
                ["LeftLowerLeg"] = Color3.fromRGB(220, 150, 30),
                ["RightLowerLeg"] = Color3.fromRGB(220, 150, 30),
                ["LeftFoot"] = Color3.fromRGB(50, 50, 50),
                ["RightFoot"] = Color3.fromRGB(50, 50, 50),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(255, 255, 0), hrp)
            addEffect("sparkles", Color3.fromRGB(255, 200, 0), char:FindFirstChild("Head"))
            addEffect("billboard", "⚡ Primeiro Trovão", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 50 hum.JumpPower = 65 end
        end
    },
    {
        name = "Sukuna - Rei das Maldições",
        icon = "👹",
        desc = "Ryomen Sukuna - Forma total",
        tags = "#jjk #sukuna #curse",
        color = Color3.fromRGB(200, 0, 50),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(180, 100, 80),
                ["UpperTorso"] = Color3.fromRGB(150, 50, 60),
                ["LowerTorso"] = Color3.fromRGB(150, 50, 60),
                ["LeftUpperArm"] = Color3.fromRGB(180, 100, 80),
                ["RightUpperArm"] = Color3.fromRGB(180, 100, 80),
                ["LeftLowerArm"] = Color3.fromRGB(180, 100, 80),
                ["RightLowerArm"] = Color3.fromRGB(180, 100, 80),
                ["LeftHand"] = Color3.fromRGB(180, 100, 80),
                ["RightHand"] = Color3.fromRGB(180, 100, 80),
                ["LeftUpperLeg"] = Color3.fromRGB(150, 50, 60),
                ["RightUpperLeg"] = Color3.fromRGB(150, 50, 60),
                ["LeftLowerLeg"] = Color3.fromRGB(150, 50, 60),
                ["RightLowerLeg"] = Color3.fromRGB(150, 50, 60),
                ["LeftFoot"] = Color3.fromRGB(150, 50, 60),
                ["RightFoot"] = Color3.fromRGB(150, 50, 60),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("fire", Color3.fromRGB(180, 0, 0), hrp)
            addEffect("sparkles", Color3.fromRGB(255, 0, 80), hrp)
            addEffect("billboard", "👹 Rei das Maldições", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 22 hum.JumpPower = 55 end
        end
    },
    {
        name = "Gojo - Infinito",
        icon = "🔵",
        desc = "Infinidade Vazia - Seis Olhos",
        tags = "#jjk #gojo #infinity #sixeyes",
        color = Color3.fromRGB(100, 180, 255),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(240, 240, 255),
                ["UpperTorso"] = Color3.fromRGB(10, 10, 10),
                ["LowerTorso"] = Color3.fromRGB(10, 10, 10),
                ["LeftUpperArm"] = Color3.fromRGB(240, 240, 255),
                ["RightUpperArm"] = Color3.fromRGB(240, 240, 255),
                ["LeftLowerArm"] = Color3.fromRGB(240, 240, 255),
                ["RightLowerArm"] = Color3.fromRGB(240, 240, 255),
                ["LeftHand"] = Color3.fromRGB(240, 240, 255),
                ["RightHand"] = Color3.fromRGB(240, 240, 255),
                ["LeftUpperLeg"] = Color3.fromRGB(10, 10, 10),
                ["RightUpperLeg"] = Color3.fromRGB(10, 10, 10),
                ["LeftLowerLeg"] = Color3.fromRGB(10, 10, 10),
                ["RightLowerLeg"] = Color3.fromRGB(10, 10, 10),
                ["LeftFoot"] = Color3.fromRGB(10, 10, 10),
                ["RightFoot"] = Color3.fromRGB(10, 10, 10),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(100, 180, 255), hrp)
            addEffect("sparkles", Color3.fromRGB(200, 220, 255), char:FindFirstChild("Head"))
            addEffect("billboard", "🔵 Infinidade Vazia", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 30 hum.JumpPower = 75 end
        end
    },
    {
        name = "Naruto - Baryon Mode",
        icon = "☢️",
        desc = "Modo Bárion - Energia Nuclear",
        tags = "#naruto #baryonmode #boruto",
        color = Color3.fromRGB(255, 150, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 160, 50),
                ["UpperTorso"] = Color3.fromRGB(255, 130, 30),
                ["LowerTorso"] = Color3.fromRGB(255, 130, 30),
                ["LeftUpperArm"] = Color3.fromRGB(255, 150, 40),
                ["RightUpperArm"] = Color3.fromRGB(255, 150, 40),
                ["LeftLowerArm"] = Color3.fromRGB(255, 150, 40),
                ["RightLowerArm"] = Color3.fromRGB(255, 150, 40),
                ["LeftHand"] = Color3.fromRGB(255, 150, 40),
                ["RightHand"] = Color3.fromRGB(255, 150, 40),
                ["LeftUpperLeg"] = Color3.fromRGB(255, 130, 30),
                ["RightUpperLeg"] = Color3.fromRGB(255, 130, 30),
                ["LeftLowerLeg"] = Color3.fromRGB(255, 130, 30),
                ["RightLowerLeg"] = Color3.fromRGB(255, 130, 30),
                ["LeftFoot"] = Color3.fromRGB(255, 130, 30),
                ["RightFoot"] = Color3.fromRGB(255, 130, 30),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("fire", Color3.fromRGB(255, 80, 0), hrp)
            addEffect("fire", Color3.fromRGB(255, 200, 0), char:FindFirstChild("Head"))
            addEffect("sparkles", Color3.fromRGB(255, 100, 0), hrp)
            addEffect("billboard", "☢️ Baryon Mode", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 45 hum.JumpPower = 95 end
        end
    },
}

-- ============================================
-- BANCO DE TRANSFORMAÇÕES - CHARS
-- ============================================
local CharTransforms = {
    {
        name = "Fantasma",
        icon = "👻",
        desc = "Invisível com aura espectral",
        tags = "#ghost #invisible #spectral",
        color = Color3.fromRGB(200, 230, 255),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    TweenService:Create(part, TweenInfo.new(1), {
                        Transparency = 0.7,
                        Color = Color3.fromRGB(200, 220, 255)
                    }):Play()
                end
            end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(180, 220, 255), hrp)
            addEffect("billboard", "👻 Fantasma", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 20 end
        end
    },
    {
        name = "Gigante",
        icon = "🗿",
        desc = "Tamanho 3x maior",
        tags = "#giant #big #size",
        color = Color3.fromRGB(100, 150, 80),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.BodyDepthScale.Value = 3
                hum.BodyHeightScale.Value = 3
                hum.BodyWidthScale.Value = 3
                hum.HeadScale.Value = 3
            end
            addEffect("billboard", "🗿 GIGANTE", char:FindFirstChild("HumanoidRootPart"))
        end
    },
    {
        name = "Miniatura",
        icon = "🐭",
        desc = "Tamanho bem pequenininho",
        tags = "#mini #small #tiny",
        color = Color3.fromRGB(255, 180, 200),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.BodyDepthScale.Value = 0.3
                hum.BodyHeightScale.Value = 0.3
                hum.BodyWidthScale.Value = 0.3
                hum.HeadScale.Value = 0.3
            end
            addEffect("billboard", "🐭 Miniatura", char:FindFirstChild("HumanoidRootPart"))
        end
    },
    {
        name = "Chamas Vivas",
        icon = "🔥",
        desc = "Corpo inteiro em chamas",
        tags = "#fire #flames #burn",
        color = Color3.fromRGB(255, 80, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 60, 0),
                ["UpperTorso"] = Color3.fromRGB(255, 40, 0),
                ["LowerTorso"] = Color3.fromRGB(200, 30, 0),
                ["LeftUpperArm"] = Color3.fromRGB(255, 50, 0),
                ["RightUpperArm"] = Color3.fromRGB(255, 50, 0),
                ["LeftLowerArm"] = Color3.fromRGB(255, 60, 0),
                ["RightLowerArm"] = Color3.fromRGB(255, 60, 0),
                ["LeftHand"] = Color3.fromRGB(255, 80, 0),
                ["RightHand"] = Color3.fromRGB(255, 80, 0),
                ["LeftUpperLeg"] = Color3.fromRGB(220, 40, 0),
                ["RightUpperLeg"] = Color3.fromRGB(220, 40, 0),
                ["LeftLowerLeg"] = Color3.fromRGB(200, 30, 0),
                ["RightLowerLeg"] = Color3.fromRGB(200, 30, 0),
                ["LeftFoot"] = Color3.fromRGB(180, 20, 0),
                ["RightFoot"] = Color3.fromRGB(180, 20, 0),
            })
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    addEffect("fire", Color3.fromRGB(255, 60, 0), part)
                end
            end
            addEffect("billboard", "🔥 Chamas Vivas", char:FindFirstChild("HumanoidRootPart"))
        end
    },
    {
        name = "Robô",
        icon = "🤖",
        desc = "Transformação metálica robótica",
        tags = "#robot #metal #cyber",
        color = Color3.fromRGB(150, 200, 220),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    TweenService:Create(part, TweenInfo.new(0.5), {
                        Color = Color3.fromRGB(180, 200, 210),
                        Material = Enum.Material.Metal
                    }):Play()
                end
            end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(0, 200, 255), hrp)
            addEffect("billboard", "🤖 Modo Robô", hrp)
        end
    },
    {
        name = "Alienígena",
        icon = "👽",
        desc = "Pele verde extraterrestre",
        tags = "#alien #green #ufo",
        color = Color3.fromRGB(0, 200, 80),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(50, 220, 80),
                ["UpperTorso"] = Color3.fromRGB(30, 200, 60),
                ["LowerTorso"] = Color3.fromRGB(30, 200, 60),
                ["LeftUpperArm"] = Color3.fromRGB(40, 210, 70),
                ["RightUpperArm"] = Color3.fromRGB(40, 210, 70),
                ["LeftLowerArm"] = Color3.fromRGB(40, 210, 70),
                ["RightLowerArm"] = Color3.fromRGB(40, 210, 70),
                ["LeftHand"] = Color3.fromRGB(50, 220, 80),
                ["RightHand"] = Color3.fromRGB(50, 220, 80),
                ["LeftUpperLeg"] = Color3.fromRGB(30, 200, 60),
                ["RightUpperLeg"] = Color3.fromRGB(30, 200, 60),
                ["LeftLowerLeg"] = Color3.fromRGB(30, 200, 60),
                ["RightLowerLeg"] = Color3.fromRGB(30, 200, 60),
                ["LeftFoot"] = Color3.fromRGB(30, 200, 60),
                ["RightFoot"] = Color3.fromRGB(30, 200, 60),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(0, 255, 100), hrp)
            addEffect("billboard", "👽 Alienígena", hrp)
        end
    },
    {
        name = "Vampiro",
        icon = "🧛",
        desc = "Pele pálida - Senhor das trevas",
        tags = "#vampire #dark #blood",
        color = Color3.fromRGB(100, 0, 30),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(220, 200, 210),
                ["UpperTorso"] = Color3.fromRGB(20, 10, 30),
                ["LowerTorso"] = Color3.fromRGB(20, 10, 30),
                ["LeftUpperArm"] = Color3.fromRGB(220, 200, 210),
                ["RightUpperArm"] = Color3.fromRGB(220, 200, 210),
                ["LeftLowerArm"] = Color3.fromRGB(220, 200, 210),
                ["RightLowerArm"] = Color3.fromRGB(220, 200, 210),
                ["LeftHand"] = Color3.fromRGB(220, 200, 210),
                ["RightHand"] = Color3.fromRGB(220, 200, 210),
                ["LeftUpperLeg"] = Color3.fromRGB(20, 10, 30),
                ["RightUpperLeg"] = Color3.fromRGB(20, 10, 30),
                ["LeftLowerLeg"] = Color3.fromRGB(20, 10, 30),
                ["RightLowerLeg"] = Color3.fromRGB(20, 10, 30),
                ["LeftFoot"] = Color3.fromRGB(20, 10, 30),
                ["RightFoot"] = Color3.fromRGB(20, 10, 30),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("smoke", Color3.fromRGB(50, 0, 20), hrp)
            addEffect("sparkles", Color3.fromRGB(150, 0, 50), hrp)
            addEffect("billboard", "🧛 Conde Vampiro", hrp)
        end
    },
    {
        name = "Anjo",
        icon = "😇",
        desc = "Aura celestial e radiante",
        tags = "#angel #holy #heaven #white",
        color = Color3.fromRGB(255, 240, 200),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(255, 245, 230),
                ["UpperTorso"] = Color3.fromRGB(255, 255, 255),
                ["LowerTorso"] = Color3.fromRGB(255, 255, 255),
                ["LeftUpperArm"] = Color3.fromRGB(255, 245, 230),
                ["RightUpperArm"] = Color3.fromRGB(255, 245, 230),
                ["LeftLowerArm"] = Color3.fromRGB(255, 245, 230),
                ["RightLowerArm"] = Color3.fromRGB(255, 245, 230),
                ["LeftHand"] = Color3.fromRGB(255, 245, 230),
                ["RightHand"] = Color3.fromRGB(255, 245, 230),
                ["LeftUpperLeg"] = Color3.fromRGB(255, 255, 255),
                ["RightUpperLeg"] = Color3.fromRGB(255, 255, 255),
                ["LeftLowerLeg"] = Color3.fromRGB(255, 255, 255),
                ["RightLowerLeg"] = Color3.fromRGB(255, 255, 255),
                ["LeftFoot"] = Color3.fromRGB(255, 255, 255),
                ["RightFoot"] = Color3.fromRGB(255, 255, 255),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(255, 220, 100), hrp)
            addEffect("sparkles", Color3.fromRGB(255, 255, 200), char:FindFirstChild("Head"))
            addEffect("billboard", "😇 Anjo Celestial", hrp)
        end
    },
    {
        name = "Demônio",
        icon = "😈",
        desc = "Aura demoníaca ardente",
        tags = "#demon #devil #hell #dark",
        color = Color3.fromRGB(150, 0, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(180, 30, 30),
                ["UpperTorso"] = Color3.fromRGB(100, 0, 0),
                ["LowerTorso"] = Color3.fromRGB(100, 0, 0),
                ["LeftUpperArm"] = Color3.fromRGB(150, 20, 20),
                ["RightUpperArm"] = Color3.fromRGB(150, 20, 20),
                ["LeftLowerArm"] = Color3.fromRGB(150, 20, 20),
                ["RightLowerArm"] = Color3.fromRGB(150, 20, 20),
                ["LeftHand"] = Color3.fromRGB(120, 10, 10),
                ["RightHand"] = Color3.fromRGB(120, 10, 10),
                ["LeftUpperLeg"] = Color3.fromRGB(100, 0, 0),
                ["RightUpperLeg"] = Color3.fromRGB(100, 0, 0),
                ["LeftLowerLeg"] = Color3.fromRGB(80, 0, 0),
                ["RightLowerLeg"] = Color3.fromRGB(80, 0, 0),
                ["LeftFoot"] = Color3.fromRGB(60, 0, 0),
                ["RightFoot"] = Color3.fromRGB(60, 0, 0),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("fire", Color3.fromRGB(200, 0, 0), hrp)
            addEffect("fire", Color3.fromRGB(255, 50, 0), char:FindFirstChild("Head"))
            addEffect("smoke", Color3.fromRGB(50, 0, 0), hrp)
            addEffect("billboard", "😈 Demônio", hrp)
        end
    },
    {
        name = "Esqueleto",
        icon = "💀",
        desc = "Ossos brancos sem carne",
        tags = "#skeleton #bones #dead #undead",
        color = Color3.fromRGB(230, 230, 220),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(240, 235, 220),
                ["UpperTorso"] = Color3.fromRGB(235, 230, 215),
                ["LowerTorso"] = Color3.fromRGB(235, 230, 215),
                ["LeftUpperArm"] = Color3.fromRGB(238, 233, 218),
                ["RightUpperArm"] = Color3.fromRGB(238, 233, 218),
                ["LeftLowerArm"] = Color3.fromRGB(238, 233, 218),
                ["RightLowerArm"] = Color3.fromRGB(238, 233, 218),
                ["LeftHand"] = Color3.fromRGB(240, 235, 220),
                ["RightHand"] = Color3.fromRGB(240, 235, 220),
                ["LeftUpperLeg"] = Color3.fromRGB(235, 230, 215),
                ["RightUpperLeg"] = Color3.fromRGB(235, 230, 215),
                ["LeftLowerLeg"] = Color3.fromRGB(235, 230, 215),
                ["RightLowerLeg"] = Color3.fromRGB(235, 230, 215),
                ["LeftFoot"] = Color3.fromRGB(235, 230, 215),
                ["RightFoot"] = Color3.fromRGB(235, 230, 215),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("smoke", Color3.fromRGB(150, 150, 130), hrp)
            addEffect("billboard", "💀 Esqueleto", hrp)
        end
    },
}

-- ============================================
-- BANCO DE TRANSFORMAÇÕES - HORROR
-- ============================================
local HorrorTransforms = {
    {
        name = "SCP-096",
        icon = "😱",
        desc = "A criatura - Muito rápido e assustador",
        tags = "#scp #096 #horror #creature",
        color = Color3.fromRGB(220, 210, 200),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(220, 210, 200),
                ["UpperTorso"] = Color3.fromRGB(210, 200, 190),
                ["LowerTorso"] = Color3.fromRGB(210, 200, 190),
                ["LeftUpperArm"] = Color3.fromRGB(215, 205, 195),
                ["RightUpperArm"] = Color3.fromRGB(215, 205, 195),
                ["LeftLowerArm"] = Color3.fromRGB(215, 205, 195),
                ["RightLowerArm"] = Color3.fromRGB(215, 205, 195),
                ["LeftHand"] = Color3.fromRGB(200, 190, 180),
                ["RightHand"] = Color3.fromRGB(200, 190, 180),
                ["LeftUpperLeg"] = Color3.fromRGB(210, 200, 190),
                ["RightUpperLeg"] = Color3.fromRGB(210, 200, 190),
                ["LeftLowerLeg"] = Color3.fromRGB(210, 200, 190),
                ["RightLowerLeg"] = Color3.fromRGB(210, 200, 190),
                ["LeftFoot"] = Color3.fromRGB(200, 190, 180),
                ["RightFoot"] = Color3.fromRGB(200, 190, 180),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("smoke", Color3.fromRGB(180, 170, 160), hrp)
            addEffect("billboard", "😱 SCP-096", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = 100
                hum.JumpPower = 80
                hum.BodyDepthScale.Value = 1.3
                hum.BodyHeightScale.Value = 1.8
                hum.BodyWidthScale.Value = 0.7
            end
        end
    },
    {
        name = "Afogado",
        icon = "🌊",
        desc = "Azul e translúcido - Fantasma da água",
        tags = "#water #drowned #ghost #blue",
        color = Color3.fromRGB(0, 100, 180),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    TweenService:Create(part, TweenInfo.new(1), {
                        Color = Color3.fromRGB(50, 130, 200),
                        Transparency = 0.4,
                        Material = Enum.Material.Glass
                    }):Play()
                end
            end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("smoke", Color3.fromRGB(0, 100, 180), hrp)
            addEffect("billboard", "🌊 Afogado", hrp)
        end
    },
    {
        name = "Zumbi",
        icon = "🧟",
        desc = "Verde podre com efeito de fumaça",
        tags = "#zombie #undead #green #rot",
        color = Color3.fromRGB(80, 130, 60),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            applyColor({
                ["Head"] = Color3.fromRGB(100, 150, 70),
                ["UpperTorso"] = Color3.fromRGB(70, 120, 50),
                ["LowerTorso"] = Color3.fromRGB(70, 120, 50),
                ["LeftUpperArm"] = Color3.fromRGB(85, 135, 60),
                ["RightUpperArm"] = Color3.fromRGB(85, 135, 60),
                ["LeftLowerArm"] = Color3.fromRGB(80, 130, 55),
                ["RightLowerArm"] = Color3.fromRGB(80, 130, 55),
                ["LeftHand"] = Color3.fromRGB(75, 125, 50),
                ["RightHand"] = Color3.fromRGB(75, 125, 50),
                ["LeftUpperLeg"] = Color3.fromRGB(70, 120, 50),
                ["RightUpperLeg"] = Color3.fromRGB(70, 120, 50),
                ["LeftLowerLeg"] = Color3.fromRGB(65, 115, 45),
                ["RightLowerLeg"] = Color3.fromRGB(65, 115, 45),
                ["LeftFoot"] = Color3.fromRGB(60, 110, 40),
                ["RightFoot"] = Color3.fromRGB(60, 110, 40),
            })
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("smoke", Color3.fromRGB(60, 100, 40), hrp)
            addEffect("billboard", "🧟 Zumbi", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 10 end
        end
    },
    {
        name = "Void Walker",
        icon = "🌀",
        desc = "Ser do vazio - Preto absoluto",
        tags = "#void #dark #black #shadow",
        color = Color3.fromRGB(10, 0, 30),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    TweenService:Create(part, TweenInfo.new(0.8), {
                        Color = Color3.fromRGB(5, 0, 15),
                        Transparency = 0.2
                    }):Play()
                end
            end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("sparkles", Color3.fromRGB(80, 0, 150), hrp)
            addEffect("smoke", Color3.fromRGB(20, 0, 40), hrp)
            addEffect("billboard", "🌀 Void Walker", hrp)
        end
    },
    {
        name = "Lava Titan",
        icon = "🌋",
        desc = "Titã de lava e rocha",
        tags = "#lava #titan #rock #magma",
        color = Color3.fromRGB(200, 60, 0),
        apply = function()
            local char = LocalPlayer.Character
            if not char then return end
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    TweenService:Create(part, TweenInfo.new(0.5), {
                        Color = Color3.fromRGB(40, 20, 15),
                        Material = Enum.Material.Rock
                    }):Play()
                end
            end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            addEffect("fire", Color3.fromRGB(255, 80, 0), hrp)
            addEffect("fire", Color3.fromRGB(255, 40, 0), char:FindFirstChild("UpperTorso"))
            addEffect("sparkles", Color3.fromRGB(255, 150, 0), hrp)
            addEffect("billboard", "🌋 Lava Titan", hrp)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.BodyDepthScale.Value = 2
                hum.BodyHeightScale.Value = 2
                hum.BodyWidthScale.Value = 2
                hum.WalkSpeed = 14
            end
        end
    },
}

-- ============================================
-- POPULAR TABS COM CARDS
-- ============================================
for i, data in ipairs(AnimeTransforms) do
    createTransformCard(tabContents["anime"], data, i)
end

for i, data in ipairs(CharTransforms) do
    createTransformCard(tabContents["chars"], data, i)
end

for i, data in ipairs(HorrorTransforms) do
    createTransformCard(tabContents["horror"], data, i)
end

-- ============================================
-- TAB CONFIG
-- ============================================
local configContent = tabContents["config"]

local function createConfigItem(parent, labelText, index)
    local Item = Instance.new("Frame")
    Item.Size = UDim2.new(1, -4, 0, 50)
    Item.BackgroundColor3 = Color3.fromRGB(18, 10, 40)
    Item.BorderSizePixel = 0
    Item.LayoutOrder = index
    Item.Parent = parent
    Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 8)

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.6, 0, 1, 0)
    Lbl.Position = UDim2.new(0, 12, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = labelText
    Lbl.TextColor3 = Color3.fromRGB(220, 200, 255)
    Lbl.TextSize = 13
    Lbl.Font = Enum.Font.GothamBold
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Item

    return Item
end

-- Reset Transform
local ResetItem = createConfigItem(configContent, "↩️  Resetar Transformação", 1)
local ResetBtn = Instance.new("TextButton")
ResetBtn.Size = UDim2.new(0, 90, 0, 30)
ResetBtn.Position = UDim2.new(1, -100, 0.5, -15)
ResetBtn.BackgroundColor3 = Color3.fromRGB(200, 80, 0)
ResetBtn.Text = "Resetar"
ResetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ResetBtn.TextSize = 12
ResetBtn.Font = Enum.Font.GothamBold
ResetBtn.Parent = ResetItem
Instance.new("UICorner", ResetBtn).CornerRadius = UDim.new(0, 8)

ResetBtn.MouseButton1Click:Connect(function()
    cleanMorph()
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = 16
            hum.JumpPower = 50
            hum.BodyDepthScale.Value = 1
            hum.BodyHeightScale.Value = 1
            hum.BodyWidthScale.Value = 1
            hum.HeadScale.Value = 1
        end
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                TweenService:Create(part, TweenInfo.new(0.5), {
                    Transparency = 0,
                    Material = Enum.Material.SmoothPlastic
                }):Play()
            end
        end
    end
    setStatus("↩️ Transformação resetada!", Color3.fromRGB(255, 200, 0))
end)

-- Speed Slider
local SpeedItem = createConfigItem(configContent, "🏃 WalkSpeed: 16", 2)
local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0, 80, 0, 30)
SpeedBox.Position = UDim2.new(1, -100, 0.5, -15)
SpeedBox.BackgroundColor3 = Color3.fromRGB(25, 15, 55)
SpeedBox.Text = "16"
SpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBox.TextSize = 14
SpeedBox.Font = Enum.Font.GothamBold
SpeedBox.Parent = SpeedItem
Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0, 8)

SpeedBox.FocusLost:Connect(function()
    local val = tonumber(SpeedBox.Text)
    if val then
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = math.clamp(val, 0, 500) end
        end
        setStatus("🏃 Speed: " .. val, Color3.fromRGB(100, 255, 150))
    end
end)

-- JumpPower
local JumpItem = createConfigItem(configContent, "🦘 JumpPower: 50", 3)
local JumpBox = Instance.new("TextBox")
JumpBox.Size = UDim2.new(0, 80, 0, 30)
JumpBox.Position = UDim2.new(1, -100, 0.5, -15)
JumpBox.BackgroundColor3 = Color3.fromRGB(25, 15, 55)
JumpBox.Text = "50"
JumpBox.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpBox.TextSize = 14
JumpBox.Font = Enum.Font.GothamBold
JumpBox.Parent = JumpItem
Instance.new("UICorner", JumpBox).CornerRadius = UDim.new(0, 8)

JumpBox.FocusLost:Connect(function()
    local val = tonumber(JumpBox.Text)
    if val then
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.JumpPower = math.clamp(val, 0, 500) end
        end
        setStatus("🦘 Jump: " .. val, Color3.fromRGB(100, 255, 150))
    end
end)

-- Godmode
local GodItem = createConfigItem(configContent, "🛡️ Godmode", 4)
local GodBtn = Instance.new("TextButton")
GodBtn.Size = UDim2.new(0, 90, 0, 30)
GodBtn.Position = UDim2.new(1, -100, 0.5, -15)
GodBtn.BackgroundColor3 = Color3.fromRGB(30, 120, 30)
GodBtn.Text = "OFF"
GodBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GodBtn.TextSize = 12
GodBtn.Font = Enum.Font.GothamBold
GodBtn.Parent = GodItem
Instance.new("UICorner", GodBtn).CornerRadius = UDim.new(0, 8)

local godmode = false
local godConn

GodBtn.MouseButton1Click:Connect(function()
    godmode = not godmode
    if godmode then
        GodBtn.Text = "ON"
        GodBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        godConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum.Health = hum.MaxHealth end
            end
        end)
        setStatus("🛡️ Godmode ATIVADO!", Color3.fromRGB(50, 255, 50))
    else
        GodBtn.Text = "OFF"
        GodBtn.BackgroundColor3 = Color3.fromRGB(30, 120, 30)
        if godConn then godConn:Disconnect() end
        setStatus("🛡️ Godmode desativado", Color3.fromRGB(255, 150, 50))
    end
end)

-- Fly Toggle
local FlyItem = createConfigItem(configContent, "✈️ Fly Mode", 5)
local FlyBtn = Instance.new("TextButton")
FlyBtn.Size = UDim2.new(0, 90, 0, 30)
FlyBtn.Position = UDim2.new(1, -100, 0.5, -15)
FlyBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 160)
FlyBtn.Text = "OFF"
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.TextSize = 12
FlyBtn.Font = Enum.Font.GothamBold
FlyBtn.Parent = FlyItem
Instance.new("UICorner", FlyBtn).CornerRadius = UDim.new(0, 8)

local flying = false
local flyBV, flyBG, flyConn

local function startFly()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    flyBV = Instance.new("BodyVelocity")
    flyBV.Velocity = Vector3.zero
    flyBV.MaxForce = Vector3.new(1e5,1e5,1e5)
    flyBV.Parent = hrp
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e5,1e5,1e5)
    flyBG.P = 1e4
    flyBG.Parent = hrp
    flying = true
    flyConn = RunService.Heartbeat:Connect(function()
        if not flying then return end
        local cam = workspace.CurrentCamera
        local dir = Vector3.zero
        local UIS = UserInputService
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end
        flyBV.Velocity = dir * 60
        if dir.Magnitude > 0 then flyBG.CFrame = CFrame.new(Vector3.zero, dir) end
    end)
end

local function stopFly()
    flying = false
    if flyBV then flyBV:Destroy() end
    if flyBG then flyBG:Destroy() end
    if flyConn then flyConn:Disconnect() end
end

FlyBtn.MouseButton1Click:Connect(function()
    if flying then
        stopFly()
        FlyBtn.Text = "OFF"
        FlyBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 160)
        setStatus("✈️ Fly desativado", Color3.fromRGB(255, 150, 50))
    else
        startFly()
        FlyBtn.Text = "ON"
        FlyBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 255)
        setStatus("✈️ Fly ATIVADO! WASD + Space/Ctrl", Color3.fromRGB(50, 200, 255))
    end
end)

-- ============================================
-- ANIMAÇÃO DO STROKE (gradiente rotativo)
-- ============================================
local rotation = 0
RunService.Heartbeat:Connect(function()
    rotation = (rotation + 1) % 360
    GradientStroke.Rotation = rotation
end)

-- ============================================
-- DRAG
-- ============================================
local dragging, dragStart, startPos

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ============================================
-- MINIMIZE / CLOSE
-- ============================================
local minimized = false
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {
        Size = minimized and UDim2.new(0, 480, 0, 55) or UDim2.new(0, 480, 0, 600)
    }):Play()
    MinBtn.Text = minimized and "□" or "–"
end)

-- ============================================
-- NOTIFICAÇÃO INICIAL
-- ============================================
print("✅ UTG+ Carregado! " .. #AnimeTransforms + #CharTransforms + #HorrorTransforms .. " transformações disponíveis!")
setStatus("✅ " .. #AnimeTransforms + #CharTransforms + #HorrorTransforms .. " transformações carregadas!", Color3.fromRGB(100, 255, 150))
