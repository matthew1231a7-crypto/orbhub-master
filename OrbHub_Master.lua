--[[
    Orb Hub | Master Hub
    Key: orbhub
    Discord: https://discord.gg/AG9bjcurht
    Games: Blade Ball, Swing Obby, Driving Empire, Rivals, Knockout, Fly for Brainrots
--]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Workspace        = game:GetService("Workspace")
local Lighting         = game:GetService("Lighting")
local HttpService      = game:GetService("HttpService")

local lp = Players.LocalPlayer

repeat task.wait() until game:IsLoaded()
task.wait(1)

pcall(function()
    for _, name in ipairs({"OrbHub_KeyUI", "OrbHub_Master"}) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

-------------------------------------------------------------------------
-- KEY SYSTEM
-------------------------------------------------------------------------
local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"

-- Game loadstrings
local GAMES = {
    {
        name    = "Blade Ball",
        icon    = "⚔️",
        id      = 6872265039,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/orbhub/refs/heads/main/OrbHub.lua",
        key     = "orbhub1",
        color   = Color3.fromRGB(35,125,255),
    },
    {
        name    = "Swing Obby",
        icon    = "🌀",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/swingobby-orbhub/refs/heads/main/SwingObby_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(80,200,120),
    },
    {
        name    = "Driving Empire",
        icon    = "🚗",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/drivingempire-orbhub/refs/heads/main/DrivingEmpire_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(255,160,0),
    },
    {
        name    = "Rivals",
        icon    = "⚔️",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/rivals-orbhub/refs/heads/main/Rivals_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(220,60,60),
    },
    {
        name    = "Knockout",
        icon    = "👊",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/orbhub-knockout/refs/heads/main/Knockout_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(180,80,255),
    },
    {
        name    = "Fly Brainrots",
        icon    = "✈️",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/flybrainrot-orbhub/refs/heads/main/FlyBrainrot_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(0,200,255),
    },
    {
        name    = "Cut Grass",
        icon    = "✂️",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/cutgrass-orbhub/refs/heads/main/CutGrass_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(50,200,80),
    },
    {
        name    = "Steal Brainrot",
        icon    = "🧠",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/stealbrainrot-orbhub/refs/heads/main/StealBrainrot_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(255,100,180),
    },
    {
        name    = "Bloxstrike",
        icon    = "🔫",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/bloxstrike-orbhub/refs/heads/main/Bloxstrike_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(255,80,80),
    },
    {
        name    = "Sword Factory",
        icon    = "🗡️",
        id      = 0,
        url     = "https://raw.githubusercontent.com/matthew1231a7-crypto/swordfactory-orbhub/refs/heads/main/SwordFactory_OrbHub.lua",
        key     = "orbhub",
        color   = Color3.fromRGB(150,120,255),
    },
}

-------------------------------------------------------------------------
-- KEY UI
-------------------------------------------------------------------------
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "OrbHub_KeyUI"; KeyGui.ResetOnSpawn = false
KeyGui.IgnoreGuiInset = true; KeyGui.DisplayOrder = 999
KeyGui.Parent = CoreGui

local Blur = Instance.new("BlurEffect")
Blur.Size = 20; Blur.Parent = Lighting

local Overlay = Instance.new("Frame", KeyGui)
Overlay.Size = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3 = Color3.fromRGB(4,6,10)
Overlay.BackgroundTransparency = 0.2
Overlay.BorderSizePixel = 0

local Card = Instance.new("Frame", KeyGui)
Card.Size = UDim2.new(0,360,0,290)
Card.Position = UDim2.new(0.5,-180,0.5,-145)
Card.BackgroundColor3 = Color3.fromRGB(10,13,20)
Card.BorderSizePixel = 0
Instance.new("UICorner", Card).CornerRadius = UDim.new(0,16)
local cs = Instance.new("UIStroke", Card)
cs.Color = Color3.fromRGB(35,125,255); cs.Thickness = 2

-- Animated gradient top bar
local GlowBar = Instance.new("Frame", Card)
GlowBar.Size = UDim2.new(1,0,0,5)
GlowBar.BorderSizePixel = 0
Instance.new("UICorner", GlowBar).CornerRadius = UDim.new(0,16)
local grad = Instance.new("UIGradient", GlowBar)
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35,125,255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120,60,255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(35,125,255)),
})
-- Animate gradient
task.spawn(function()
    local t=0
    while KeyGui.Parent do
        t=t+0.01
        grad.Offset=Vector2.new(math.sin(t)*0.5,0)
        task.wait(0.03)
    end
end)

local Logo = Instance.new("TextLabel", Card)
Logo.Size = UDim2.new(1,0,0,44); Logo.Position = UDim2.new(0,0,0,16)
Logo.BackgroundTransparency = 1; Logo.Text = "⚡  Orb Hub"
Logo.TextColor3 = Color3.fromRGB(35,125,255)
Logo.Font = Enum.Font.GothamBold; Logo.TextSize = 26

local SubLbl = Instance.new("TextLabel", Card)
SubLbl.Size = UDim2.new(1,0,0,18); SubLbl.Position = UDim2.new(0,0,0,58)
SubLbl.BackgroundTransparency = 1; SubLbl.Text = "The #1 Free Roblox Hub"
SubLbl.TextColor3 = Color3.fromRGB(80,100,140)
SubLbl.Font = Enum.Font.Gotham; SubLbl.TextSize = 12

local Div = Instance.new("Frame", Card)
Div.Size = UDim2.new(0.85,0,0,1); Div.Position = UDim2.new(0.075,0,0,82)
Div.BackgroundColor3 = Color3.fromRGB(25,35,55); Div.BorderSizePixel = 0

local NoteLbl = Instance.new("TextLabel", Card)
NoteLbl.Size = UDim2.new(0.85,0,0,22); NoteLbl.Position = UDim2.new(0.075,0,0,90)
NoteLbl.BackgroundTransparency = 1
NoteLbl.Text = "🔑  Enter your key to access all scripts"
NoteLbl.TextColor3 = Color3.fromRGB(140,160,200)
NoteLbl.Font = Enum.Font.Gotham; NoteLbl.TextSize = 12

local CopyBtn = Instance.new("TextButton", Card)
CopyBtn.Size = UDim2.new(0.85,0,0,34); CopyBtn.Position = UDim2.new(0.075,0,0,118)
CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
CopyBtn.TextColor3 = Color3.new(1,1,1); CopyBtn.Text = "📋  Copy Discord Link to get key"
CopyBtn.Font = Enum.Font.GothamBold; CopyBtn.TextSize = 12
CopyBtn.BorderSizePixel = 0
Instance.new("UICorner", CopyBtn).CornerRadius = UDim.new(0,8)
CopyBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    CopyBtn.Text = "✅  Copied!"; CopyBtn.BackgroundColor3 = Color3.fromRGB(50,180,100)
    task.wait(2); CopyBtn.Text = "📋  Copy Discord Link to get key"; CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
end)

local KeyBox = Instance.new("TextBox", Card)
KeyBox.Size = UDim2.new(0.85,0,0,40); KeyBox.Position = UDim2.new(0.075,0,0,162)
KeyBox.BackgroundColor3 = Color3.fromRGB(14,18,28)
KeyBox.TextColor3 = Color3.new(1,1,1); KeyBox.PlaceholderText = "Enter key here..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(55,70,100)
KeyBox.Text = ""; KeyBox.Font = Enum.Font.GothamBold; KeyBox.TextSize = 15
KeyBox.ClearTextOnFocus = false; KeyBox.BorderSizePixel = 0
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0,10)
local kbs = Instance.new("UIStroke", KeyBox)
kbs.Color = Color3.fromRGB(35,125,255); kbs.Thickness = 1.5; kbs.Transparency = 0.4

local StatusLbl = Instance.new("TextLabel", Card)
StatusLbl.Size = UDim2.new(0.85,0,0,20); StatusLbl.Position = UDim2.new(0.075,0,0,208)
StatusLbl.BackgroundTransparency = 1; StatusLbl.Text = ""
StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
StatusLbl.Font = Enum.Font.Gotham; StatusLbl.TextSize = 11
StatusLbl.TextWrapped = true

local SubmitBtn = Instance.new("TextButton", Card)
SubmitBtn.Size = UDim2.new(0.85,0,0,40); SubmitBtn.Position = UDim2.new(0.075,0,0,232)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(35,125,255)
SubmitBtn.TextColor3 = Color3.new(1,1,1); SubmitBtn.Text = "🔓  Unlock Hub"
SubmitBtn.Font = Enum.Font.GothamBold; SubmitBtn.TextSize = 15
SubmitBtn.BorderSizePixel = 0
Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0,10)

local keyPassed = false
local function shakeCard()
    local orig = Card.Position
    for i = 1,8 do
        Card.Position = orig + UDim2.new(0,(i%2==0 and 7 or -7),0,0)
        task.wait(0.04)
    end
    Card.Position = orig
end

local function checkKey()
    local entered = KeyBox.Text:lower():gsub("%s+","")
    if entered == VALID_KEY then
        keyPassed = true
        StatusLbl.TextColor3 = Color3.fromRGB(50,200,100)
        StatusLbl.Text = "✅ Access granted! Loading hub..."
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(50,180,100)
        SubmitBtn.Text = "✅ Verified"
        -- Fade out
        TweenService:Create(Overlay, TweenInfo.new(0.5), {BackgroundTransparency=1}):Play()
        TweenService:Create(Card, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size=UDim2.new(0,0,0,0),Position=UDim2.new(0.5,0,0.5,0)}):Play()
        task.wait(0.6); Blur:Destroy(); KeyGui:Destroy()
    else
        shakeCard()
        StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
        StatusLbl.Text = "❌ Wrong key! Join our Discord to get it."
        TweenService:Create(cs, TweenInfo.new(0.15), {Color=Color3.fromRGB(220,50,50)}):Play()
        task.wait(0.5)
        TweenService:Create(cs, TweenInfo.new(0.3), {Color=Color3.fromRGB(35,125,255)}):Play()
    end
end
SubmitBtn.MouseButton1Click:Connect(checkKey)
KeyBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.1) until keyPassed

-------------------------------------------------------------------------
-- GAME SELECTOR HUB
-------------------------------------------------------------------------
local HubGui = Instance.new("ScreenGui")
HubGui.Name = "OrbHub_Master"; HubGui.ResetOnSpawn = false
HubGui.IgnoreGuiInset = true; HubGui.DisplayOrder = 998
HubGui.Parent = CoreGui

-- Toggle button
local ToggleBtn = Instance.new("TextButton", HubGui)
ToggleBtn.Size = UDim2.new(0,50,0,50)
ToggleBtn.Position = UDim2.new(0.05,0,0.2,0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(11,14,20)
ToggleBtn.Text = "⚡"; ToggleBtn.TextSize = 22
ToggleBtn.BorderSizePixel = 0
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0,10)
local tStroke = Instance.new("UIStroke", ToggleBtn)
tStroke.Color = Color3.fromRGB(35,125,255); tStroke.Thickness = 2

-- Main window
local Win = Instance.new("Frame", HubGui)
Win.Size = UDim2.new(0,420,0,520)
Win.Position = UDim2.new(0.5,-210,0.5,-260)
Win.BackgroundColor3 = Color3.fromRGB(9,12,18)
Win.BackgroundTransparency = 0.05
Win.BorderSizePixel = 0
Win.Visible = false
Instance.new("UICorner", Win).CornerRadius = UDim.new(0,14)
local winStroke = Instance.new("UIStroke", Win)
winStroke.Color = Color3.fromRGB(35,125,255); winStroke.Thickness = 2

-- Gradient top bar
local WinBar = Instance.new("Frame", Win)
WinBar.Size = UDim2.new(1,0,0,5); WinBar.BorderSizePixel = 0
Instance.new("UICorner", WinBar).CornerRadius = UDim.new(0,14)
local wGrad = Instance.new("UIGradient", WinBar)
wGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35,125,255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120,60,255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(35,125,255)),
})
task.spawn(function()
    local t=0
    while HubGui.Parent do
        t=t+0.008
        wGrad.Offset=Vector2.new(math.sin(t)*0.5,0)
        task.wait(0.03)
    end
end)

-- Header
local WinHeader = Instance.new("Frame", Win)
WinHeader.Size = UDim2.new(1,0,0,55)
WinHeader.BackgroundTransparency = 1

local WinTitle = Instance.new("TextLabel", WinHeader)
WinTitle.Size = UDim2.new(0.7,0,1,0); WinTitle.Position = UDim2.new(0.05,0,0,0)
WinTitle.BackgroundTransparency = 1; WinTitle.Text = "⚡  Orb Hub"
WinTitle.TextColor3 = Color3.fromRGB(35,125,255)
WinTitle.Font = Enum.Font.GothamBold; WinTitle.TextSize = 22
WinTitle.TextXAlignment = Enum.TextXAlignment.Left

local WinSub = Instance.new("TextLabel", WinHeader)
WinSub.Size = UDim2.new(0.7,0,0,18); WinSub.Position = UDim2.new(0.05,0,0.6,0)
WinSub.BackgroundTransparency = 1; WinSub.Text = "Select a game to load"
WinSub.TextColor3 = Color3.fromRGB(70,90,130)
WinSub.Font = Enum.Font.Gotham; WinSub.TextSize = 11
WinSub.TextXAlignment = Enum.TextXAlignment.Left

-- Game count badge
local CountBadge = Instance.new("Frame", WinHeader)
CountBadge.Size = UDim2.new(0,80,0,24)
CountBadge.Position = UDim2.new(1,-90,0.3,0)
CountBadge.BackgroundColor3 = Color3.fromRGB(20,30,50)
Instance.new("UICorner", CountBadge).CornerRadius = UDim.new(0,12)
local countLbl = Instance.new("TextLabel", CountBadge)
countLbl.Size = UDim2.new(1,0,1,0); countLbl.BackgroundTransparency=1
countLbl.Text = #GAMES.." games"; countLbl.TextColor3=Color3.fromRGB(35,125,255)
countLbl.Font=Enum.Font.GothamBold; countLbl.TextSize=11

-- Divider
local WinDiv = Instance.new("Frame", Win)
WinDiv.Size = UDim2.new(0.9,0,0,1); WinDiv.Position = UDim2.new(0.05,0,0,58)
WinDiv.BackgroundColor3 = Color3.fromRGB(20,28,45); WinDiv.BorderSizePixel=0

-- Status bar at bottom
local StatusBar = Instance.new("Frame", Win)
StatusBar.Size = UDim2.new(1,0,0,38); StatusBar.Position = UDim2.new(0,0,1,-38)
StatusBar.BackgroundColor3 = Color3.fromRGB(8,10,16); StatusBar.BorderSizePixel=0
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0,14)
local StatusBarLbl = Instance.new("TextLabel", StatusBar)
StatusBarLbl.Size = UDim2.new(1,-20,1,0); StatusBarLbl.Position = UDim2.new(0,10,0,0)
StatusBarLbl.BackgroundTransparency=1
StatusBarLbl.Text = "💬  discord.gg/AG9bjcurht  |  Key: orbhub"
StatusBarLbl.TextColor3=Color3.fromRGB(60,80,120)
StatusBarLbl.Font=Enum.Font.Gotham; StatusBarLbl.TextSize=11
StatusBarLbl.TextXAlignment=Enum.TextXAlignment.Left

-- Game grid (scrollable)
local Grid = Instance.new("ScrollingFrame", Win)
Grid.Size = UDim2.new(1,-10,1,-108); Grid.Position = UDim2.new(0,5,0,65)
Grid.BackgroundTransparency=1; Grid.BorderSizePixel=0
Grid.ScrollBarThickness=3; Grid.ScrollBarImageColor3=Color3.fromRGB(35,125,255)
Grid.AutomaticCanvasSize=Enum.AutomaticSize.Y

local GridLayout = Instance.new("UIGridLayout", Grid)
GridLayout.CellSize = UDim2.new(0,180,0,80)
GridLayout.CellPadding = UDim2.new(0,8,0,8)
GridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Instance.new("UIPadding", Grid).PaddingTop = UDim.new(0,6)

-- Loading indicator
local LoadingFrame = Instance.new("Frame", HubGui)
LoadingFrame.Size = UDim2.new(1,0,1,0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(4,6,10)
LoadingFrame.BackgroundTransparency = 1
LoadingFrame.Visible = false
LoadingFrame.ZIndex = 10

local LoadingCard = Instance.new("Frame", LoadingFrame)
LoadingCard.Size = UDim2.new(0,280,0,120)
LoadingCard.Position = UDim2.new(0.5,-140,0.5,-60)
LoadingCard.BackgroundColor3 = Color3.fromRGB(10,13,20)
LoadingCard.BorderSizePixel=0; LoadingCard.ZIndex=10
Instance.new("UICorner", LoadingCard).CornerRadius = UDim.new(0,14)
Instance.new("UIStroke", LoadingCard).Color = Color3.fromRGB(35,125,255)

local LoadingTitle = Instance.new("TextLabel", LoadingCard)
LoadingTitle.Size = UDim2.new(1,0,0.5,0); LoadingTitle.BackgroundTransparency=1
LoadingTitle.Text = "⚡  Loading script..."; LoadingTitle.TextColor3=Color3.fromRGB(35,125,255)
LoadingTitle.Font=Enum.Font.GothamBold; LoadingTitle.TextSize=16; LoadingTitle.ZIndex=10

local LoadingSub = Instance.new("TextLabel", LoadingCard)
LoadingSub.Size = UDim2.new(1,0,0.4,0); LoadingSub.Position = UDim2.new(0,0,0.55,0)
LoadingSub.BackgroundTransparency=1; LoadingSub.Text="Please wait..."
LoadingSub.TextColor3=Color3.fromRGB(80,100,140)
LoadingSub.Font=Enum.Font.Gotham; LoadingSub.TextSize=13; LoadingSub.ZIndex=10

-- Build game cards
for _, game in ipairs(GAMES) do
    local isCurrent = game.id ~= 0 and game:GetService and true or false

    local GameCard = Instance.new("TextButton", Grid)
    GameCard.Size = UDim2.new(0,180,0,80)
    GameCard.BackgroundColor3 = Color3.fromRGB(14,18,28)
    GameCard.BorderSizePixel=0; GameCard.Text=""
    Instance.new("UICorner", GameCard).CornerRadius = UDim.new(0,10)
    local gStroke = Instance.new("UIStroke", GameCard)
    gStroke.Color = game.color; gStroke.Thickness=1; gStroke.Transparency=0.7

    -- Icon
    local IconLbl = Instance.new("TextLabel", GameCard)
    IconLbl.Size = UDim2.new(0,36,0,36); IconLbl.Position = UDim2.new(0,10,0.5,-18)
    IconLbl.BackgroundColor3 = Color3.fromRGB(10,14,22)
    IconLbl.Text=game.icon; IconLbl.TextSize=20
    IconLbl.Font=Enum.Font.GothamBold; IconLbl.BorderSizePixel=0
    Instance.new("UICorner", IconLbl).CornerRadius = UDim.new(0,8)

    -- Name
    local NameLbl = Instance.new("TextLabel", GameCard)
    NameLbl.Size = UDim2.new(0,118,0,22); NameLbl.Position = UDim2.new(0,52,0,14)
    NameLbl.BackgroundTransparency=1; NameLbl.Text=game.name
    NameLbl.TextColor3=Color3.new(1,1,1); NameLbl.Font=Enum.Font.GothamBold
    NameLbl.TextSize=13; NameLbl.TextXAlignment=Enum.TextXAlignment.Left

    -- Key label
    local KeyLbl = Instance.new("TextLabel", GameCard)
    KeyLbl.Size = UDim2.new(0,118,0,16); KeyLbl.Position = UDim2.new(0,52,0,38)
    KeyLbl.BackgroundTransparency=1; KeyLbl.Text="🔑 "..game.key
    KeyLbl.TextColor3=Color3.fromRGB(80,100,140); KeyLbl.Font=Enum.Font.Gotham
    KeyLbl.TextSize=10; KeyLbl.TextXAlignment=Enum.TextXAlignment.Left

    -- Load button
    local LoadBtn = Instance.new("TextButton", GameCard)
    LoadBtn.Size = UDim2.new(0,100,0,20); LoadBtn.Position = UDim2.new(0,50,0,56)
    LoadBtn.BackgroundColor3 = game.color
    LoadBtn.BackgroundTransparency=0.5; LoadBtn.Text="▶  Load"
    LoadBtn.TextColor3=Color3.new(1,1,1); LoadBtn.Font=Enum.Font.GothamBold
    LoadBtn.TextSize=11; LoadBtn.BorderSizePixel=0
    Instance.new("UICorner", LoadBtn).CornerRadius = UDim.new(0,6)

    -- Hover effect
    GameCard.MouseEnter:Connect(function()
        TweenService:Create(GameCard, TweenInfo.new(0.15), {BackgroundColor3=Color3.fromRGB(18,24,38)}):Play()
        TweenService:Create(gStroke, TweenInfo.new(0.15), {Transparency=0}):Play()
    end)
    GameCard.MouseLeave:Connect(function()
        TweenService:Create(GameCard, TweenInfo.new(0.15), {BackgroundColor3=Color3.fromRGB(14,18,28)}):Play()
        TweenService:Create(gStroke, TweenInfo.new(0.15), {Transparency=0.7}):Play()
    end)

    -- Load script on click
    local function loadScript()
        LoadingTitle.Text = game.icon.."  Loading "..game.name.."..."
        LoadingSub.Text = "Downloading script..."
        LoadingFrame.Visible = true
        TweenService:Create(LoadingFrame, TweenInfo.new(0.2), {BackgroundTransparency=0.3}):Play()

        task.spawn(function()
            task.wait(0.3)
            local ok, err = pcall(function()
                local src = game:HttpGet(game.url)
                LoadingSub.Text = "Executing script..."
                task.wait(0.3)
                loadstring(src)()
            end)

            if ok then
                LoadingSub.Text = "✅ Loaded successfully!"
                LoadingSub.TextColor3 = Color3.fromRGB(50,200,100)
                task.wait(1.5)
            else
                LoadingSub.Text = "❌ Failed: "..tostring(err):sub(1,40)
                LoadingSub.TextColor3 = Color3.fromRGB(220,70,70)
                task.wait(2.5)
            end

            LoadingSub.TextColor3 = Color3.fromRGB(80,100,140)
            TweenService:Create(LoadingFrame, TweenInfo.new(0.2), {BackgroundTransparency=1}):Play()
            task.wait(0.2)
            LoadingFrame.Visible = false
        end)
    end

    LoadBtn.MouseButton1Click:Connect(loadScript)
    GameCard.MouseButton1Click:Connect(loadScript)
end

-- Drag window
local dragging, dragStart, startPos
WinHeader.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
        dragging=true; dragStart=i.Position; startPos=Win.Position
        i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dragging=false end end)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d=i.Position-dragStart
        Win.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
    end
end)

-- Drag toggle button
local tDragging, tDragStart, tStartPos
ToggleBtn.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
        tDragging=true; tDragStart=i.Position; tStartPos=ToggleBtn.Position
        i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then tDragging=false end end)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if tDragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d=i.Position-tDragStart
        ToggleBtn.Position=UDim2.new(tStartPos.X.Scale,tStartPos.X.Offset+d.X,tStartPos.Y.Scale,tStartPos.Y.Offset+d.Y)
    end
end)

-- Toggle hub open/close
ToggleBtn.MouseButton1Click:Connect(function()
    Win.Visible = not Win.Visible
    if Win.Visible then
        Win.Size = UDim2.new(0,0,0,0)
        Win.Position = UDim2.new(0.5,0,0.5,0)
        TweenService:Create(Win, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size=UDim2.new(0,420,0,520),
            Position=UDim2.new(0.5,-210,0.5,-260),
        }):Play()
    end
end)

-- Animate hub entrance
Win.Visible = true
Win.Size = UDim2.new(0,0,0,0)
Win.Position = UDim2.new(0.5,0,0.5,0)
TweenService:Create(Win, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size=UDim2.new(0,420,0,520),
    Position=UDim2.new(0.5,-210,0.5,-260),
}):Play()
