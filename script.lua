local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local player = Players.LocalPlayer

local url = "webhooks"

-- Avatar / links
local avatar = "https://www.roblox.com/headshot-thumbnail/image?userId="..player.UserId.."&width=420&height=420&format=png"
local profile = "https://www.roblox.com/users/"..player.UserId.."/profile"
local gameLink = "https://www.roblox.com/games/"..game.PlaceId

-- Executor
local executor = "Desconhecido"
pcall(function()
    if identifyexecutor then
        executor = identifyexecutor()
    end
end)

-- Nome do jogo
local gameName = "Desconhecido"
pcall(function()
    gameName = MarketplaceService:GetProductInfo(game.PlaceId).Name
end)

-- Players no servidor
local playerCount = #Players:GetPlayers()

-- Dispositivo
local device = "PC"
if game:GetService("UserInputService").TouchEnabled then
    device = "Mobile"
end

-- País
local country = "Desconhecido"
pcall(function()
    local response = request({
        Url = "http://ip-api.com/json",
        Method = "GET"
    })
    local data = HttpService:JSONDecode(response.Body)
    country = data.country
end)

-- Contador execuções
_G.execCount = (_G.execCount or 0) + 1

-- Embed
local data = {
    username = "Script Logger",
    embeds = {{
        title = "🚀 Script Executado",
        color = 16711680,

        thumbnail = {
            url = avatar
        },

        fields = {

            {name="👤 Jogador", value=player.Name, inline=true},
            {name="🆔 UserId", value=tostring(player.UserId), inline=true},
            {name="📅 Idade", value=player.AccountAge.." dias", inline=true},

            {name="🌍 País", value=country, inline=true},
            {name="📱 Dispositivo", value=device, inline=true},
            {name="⚙️ Executor", value=executor, inline=true},

            {name="🎮 Jogo", value=gameName, inline=true},
            {name="👥 Players no servidor", value=tostring(playerCount), inline=true},
            {name="🖥 ServerId", value=game.JobId, inline=false},

            {name="🔗 Perfil", value=profile, inline=false},
            {name="🎮 Link do jogo", value=gameLink, inline=false},

            {name="📊 Execuções", value=tostring(_G.execCount), inline=true},
            {name="⏰ Hora", value=os.date("%d/%m/%Y %H:%M:%S"), inline=true}

        }
    }}
}

pcall(function()
    request({
        Url = url,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = HttpService:JSONEncode(data)
    })
end) 
𝗟𝗞
lopeszk7
Oreozin, Orochi, Oruam, Evinha, JP Diazz

𝗟𝗞 [PLF],  — 17/01/2026 11:53
Aimbot
 
local Workspace = game:GetService("Workspace") local CoreGui = game:GetService("CoreGui") local Players = game:GetService("Players") local Noclip = Instance.new("ScreenGui") local BG = Instance.new("Frame") local Title = Instance.new("TextLabel") local Toggle = Instance.new("TextButton") local StatusPF = Instance.new("TextLabel") local Status = Instance.new("TextLabel") local Credit = Instance.new("TextLabel") local Plr = Players.LocalPlayer local Clipon = false Noclip.Name = "Noclip" Noclip.Parent = game.CoreGui BG.Name = "BG" BG.Parent = Noclip BG.BackgroundColor3 = Color3.new(0.0980392, 0.0980392, 0.0980392) BG.BorderColor3 = Color3.new(0.0588235, 0.0588235, 0.0588235) BG.BorderSizePixel = 2 BG.Position = UDim2.new(0.149479166, 0, 0.82087779, 0) BG.Size = UDim2.new(0, 210, 0, 127) BG.Active = true BG.Draggable = true Title.Name = "Title" Title.Parent = BG Title.BackgroundColor3 = Color3.new(0.266667, 0.00392157, 0.627451) Title.BorderColor3 = Color3.new(0.180392, 0, 0.431373) Title.BorderSizePixel = 2 Title.Size = UDim2.new(0, 210, 0, 33) Title.Font = Enum.Font.Highway Title.Text = "Noclip" Title.TextColor3 = Color3.new(1, 1, 1) Title.FontSize = Enum.FontSize.Size32 Title.TextSize = 30 Title.TextStrokeColor3 = Color3.new(0.180392, 0, 0.431373) Title.TextStrokeTransparency = 0 Toggle.Parent = BG Toggle.BackgroundColor3 = Color3.new(0.266667, 0.00392157, 0.627451) Toggle.BorderColor3 = Color3.new(0.180392, 0, 0.431373) Toggle.BorderSizePixel = 2 Toggle.Position = UDim2.new(0.152380958, 0, 0.374192119, 0) Toggle.Size = UDim2.new(0, 146, 0, 36) Toggle.Font = Enum.Font.Highway Toggle.FontSize = Enum.FontSize.Size28 Toggle.Text = "Toggle" Toggle.TextColor3 = Color3.new(1, 1, 1) Toggle.TextSize = 25 Toggle.TextStrokeColor3 = Color3.new(0.180392, 0, 0.431373) Toggle.TextStrokeTransparency = 0 StatusPF.Name = "StatusPF" StatusPF.Parent = BG StatusPF.BackgroundColor3 = Color3.new(1, 1, 1) StatusPF.BackgroundTransparency = 1 StatusPF.Position = UDim2.new(0.314285725, 0, 0.708661377, 0) StatusPF.Size = UDim2.new(0, 56, 0, 20) StatusPF.Font = Enum.Font.Highway StatusPF.FontSize = Enum.FontSize.Size24 StatusPF.Text = "Status:" StatusPF.TextColor3 = Color3.new(1, 1, 1) StatusPF.TextSize = 20 StatusPF.TextStrokeColor3 = Color3.new(0.333333, 0.333333, 0.333333) StatusPF.TextStrokeTransparency = 0 StatusPF.TextWrapped = true Status.Name = "Status" Status.Parent = BG Status.BackgroundColor3 = Color3.new(1, 1, 1) Status.BackgroundTransparency = 1 Status.Position = UDim2.new(0.580952346, 0, 0.708661377, 0) Status.Size = UDim2.new(0, 56, 0, 20) Status.Font = Enum.Font.Highway Status.FontSize = Enum.FontSize.Size14 Status.Text = "off" Status.TextColor3 = Color3.new(0.666667, 0, 0) Status.TextScaled = true Status.TextSize = 14 Status.TextStrokeColor3 = Color3.new(0.180392, 0, 0.431373) Status.TextWrapped = true Status.TextXAlignment = Enum.TextXAlignment.Left Credit.Name = "Credit" Credit.Parent = BG Credit.BackgroundColor3 = Color3.new(1, 1, 1) Credit.BackgroundTransparency = 1 Credit.Position = UDim2.new(0.195238099, 0, 0.866141737, 0) Credit.Size = UDim2.new(0, 128, 0, 17) Credit.Font = Enum.Font.SourceSans Credit.FontSize = Enum.FontSize.Size18 Credit.Text = "Created by KingLuna" Credit.TextColor3 = Color3.new(1, 1, 1) Credit.TextSize = 16 Credit.TextStrokeColor3 = Color3.new(0.196078, 0.196078, 0.196078) Credit.TextStrokeTransparency = 0 Credit.TextWrapped = true Toggle.MouseButton1Click:connect(function() 	if Status.Text == "off" then 		Clipon = true 		Status.Text = "on" 		Status.TextColor3 = Color3.new(0,185,0) 		Stepped = game:GetService("RunService").Stepped:Connect(function() 			if not Clipon == false then 				for a, b in pairs(Workspace:GetChildren()) do if b.Name == Plr.Name then for i, v in pairs(Workspace[Plr.Name]:GetChildren()) do if v:IsA("BasePart") then v.CanCollide = false end end end end 			else 				Stepped:Disconnect() 			end 		end) 	elseif Status.Text == "on" then 		Clipon = false 		Status.Text = "off" 		Status.TextColor3 = Color3.new(170,0,0) 	end end)
message.txt
5 KB
Esp esqueleto



local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Função que cria linhas do esqueleto
local function CreateLine()
    local line = Drawing.new("Line")
    line.Color = Color3.fromRGB(0, 255, 0)
    line.Thickness = 2
    line.Transparency = 1
    return line
end

-- Função que cria texto do nome
local function CreateNameText(name)
    local txt = Drawing.new("Text")
    txt.Text = name
    txt.Size = 16
    txt.Center = true
    txt.Outline = true
    txt.Color = Color3.fromRGB(255,255,255)
    txt.Transparency = 1
    txt.Visible = false
    return txt
end

-- Armazena linhas e textos para cada player
local Skeletons = {}
local NameTexts = {}

-- Conexões para desenhar esqueleto
local Connections = {
    {"Head","UpperTorso"},
    {"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"},
    {"LeftUpperArm","LeftLowerArm"},
    {"LeftLowerArm","LeftHand"},
    {"UpperTorso","RightUpperArm"},
    {"RightUpperArm","RightLowerArm"},
    {"RightLowerArm","RightHand"},
    {"LowerTorso","LeftUpperLeg"},
    {"LeftUpperLeg","LeftLowerLeg"},
    {"LeftLowerLeg","LeftFoot"},
    {"LowerTorso","RightUpperLeg"},
    {"RightUpperLeg","RightLowerLeg"},
    {"RightLowerLeg","RightFoot"},
}

-- Atualiza o esqueleto e nome
local function UpdateSkeleton(player)
    if player == LocalPlayer then return end
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local head = char and char:FindFirstChild("Head")

    if not (char and hrp and humanoid and humanoid.Health > 0 and head) then
        if Skeletons[player] then
            for , line in ipairs(Skeletons[player]) do
                line.Visible = false
            end
        end
        if NameTexts[player] then
            NameTexts[player].Visible = false
        end
        return
    end

    -- Criar linhas se não existir
    if not Skeletons[player] then
        Skeletons[player] = {}
        for i = 1, #Connections do
            table.insert(Skeletons[player], CreateLine())
        end
    end

    -- Criar nome se não existir
    if not NameTexts[player] then
        NameTexts[player] = CreateNameText(player.Name)
    end
    local nameText = NameTexts[player]

    -- Atualizar linhas
    for i, conn in ipairs(Connections) do
        local part1 = char:FindFirstChild(conn[1])
        local part2 = char:FindFirstChild(conn[2])
        local line = Skeletons[player][i]

        if part1 and part2 then
            local pos1, vis1 = Camera:WorldToViewportPoint(part1.Position)
            local pos2, vis2 = Camera:WorldToViewportPoint(part2.Position)

            if vis1 and vis2 then
                line.Visible = true
                line.From = Vector2.new(pos1.X, pos1.Y)
                line.To = Vector2.new(pos2.X, pos2.Y)
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    end

    -- Atualizar nome acima da cabeça
    local headPos, onScreen = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.7, 0))
    if onScreen then
        nameText.Visible = true
        nameText.Position = Vector2.new(headPos.X, headPos.Y - 16)
        nameText.Text = player.Name
    else
        nameText.Visible = false
    end
end

-- Loop principal
RunService.RenderStepped:Connect(function()
    for , player in ipairs(Players:GetPlayers()) do
        UpdateSkeleton(player)
    end
end)

-- Remover quando player sai
Players.PlayerRemoving:Connect(function(player)
    if Skeletons[player] then
        for _, line in ipairs(Skeletons[player]) do
            line:Remove()
        end
        Skeletons[player] = nil
    end
    if NameTexts[player] then
        NameTexts[player]:Remove()
        NameTexts[player] = nil
    end
end) 
Anti afk

loadstring(game:HttpGet("https://raw.githubusercontent.com/krissisis898-dev/Roblox-/refs/heads/main/Roblox%20Anti%20AFK-Script%20(updatet)", true))() 
𝗟𝗞 [PLF],  — 24/01/2026 14:26
HitBox
loadstring(game:HttpGet("https://pastefy.app/ItfO0tdg/raw"))()
𝗟𝗞 [PLF],  — 25/01/2026 01:43
-- LKscripts GUI com AutoClicker usando VirtualInputManager + ESP Esqueleto + Anti-AFK + Bind e Cronômetro AFK
-- Cole este LocalScript no seu executor

-- Serviços
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

message.txt
30 KB
𝗟𝗞 [PLF],  — 02/02/2026 19:50
TEleport loadstring(game:HttpGet("https://pastebin.com/raw/U2LP0mzJ"))()
𝗟𝗞 [PLF],  — 09/02/2026 20:48
aimbot 
PLAYER  = game.Players.LocalPlayer
MOUSE   = PLAYER:GetMouse()
CC      = game.Workspace.CurrentCamera

ENABLED      = false
ESP_ENABLED  = false

message.txt
8 KB
𝗟𝗞 [PLF],  — 08/03/2026 15:44
https://unclothy.com/pt/dashboard
𝗟𝗞 [PLF],  — 08/03/2026 18:31
Logs dc
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local player = Players.LocalPlayer

local url = "webhooks"

-- Avatar / links
local avatar = "https://www.roblox.com/headshot-thumbnail/image?userId="..player.UserId.."&width=420&height=420&format=png"
local profile = "https://www.roblox.com/users/"..player.UserId.."/profile"
local gameLink = "https://www.roblox.com/games/"..game.PlaceId

-- Executor
local executor = "Desconhecido"
pcall(function()
    if identifyexecutor then
        executor = identifyexecutor()
    end
end)

-- Nome do jogo
local gameName = "Desconhecido"
pcall(function()
    gameName = MarketplaceService:GetProductInfo(game.PlaceId).Name
end)

-- Players no servidor
local playerCount = #Players:GetPlayers()

-- Dispositivo
local device = "PC"
if game:GetService("UserInputService").TouchEnabled then
    device = "Mobile"
end

-- País
local country = "Desconhecido"
pcall(function()
    local response = request({
        Url = "http://ip-api.com/json",
        Method = "GET"
    })
    local data = HttpService:JSONDecode(response.Body)
    country = data.country
end)

-- Contador execuções
_G.execCount = (_G.execCount or 0) + 1

-- Embed
local data = {
    username = "Script Logger",
    embeds = {{
        title = "🚀 Script Executado",
        color = 16711680,

        thumbnail = {
            url = avatar
        },

        fields = {

            {name="👤 Jogador", value=player.Name, inline=true},
            {name="🆔 UserId", value=tostring(player.UserId), inline=true},
            {name="📅 Idade", value=player.AccountAge.." dias", inline=true},

            {name="🌍 País", value=country, inline=true},
            {name="📱 Dispositivo", value=device, inline=true},
            {name="⚙️ Executor", value=executor, inline=true},

            {name="🎮 Jogo", value=gameName, inline=true},
            {name="👥 Players no servidor", value=tostring(playerCount), inline=true},
            {name="🖥 ServerId", value=game.JobId, inline=false},

            {name="🔗 Perfil", value=profile, inline=false},
            {name="🎮 Link do jogo", value=gameLink, inline=false},

            {name="📊 Execuções", value=tostring(_G.execCount), inline=true},
            {name="⏰ Hora", value=os.date("%d/%m/%Y %H:%M:%S"), inline=true}

        }
    }}
}

pcall(function()
    request({
        Url = url,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = HttpService:JSONEncode(data)
    })
end) 
IP-API.com - Geolocation API
Free IP Geolocation API - lookup any IP address
﻿
-- LKscripts GUI com AutoClicker usando VirtualInputManager + ESP Esqueleto + Anti-AFK + Bind e Cronômetro AFK
-- Cole este LocalScript no seu executor

-- Serviços
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VIM = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- Estado (inclui ESP, Anti-AFK e binds)
local state = {
    fly = false,
    noclip = false,
    flySpeed = 60,
    hitbox = false,
    hitboxSize = 14,
    target = nil,
    autoclick = false,
    autoclickDelay = 0.06,
    esp = false,
    antiAfk = false,
}

-- Bind padrão para abrir/fechar painel e fly
local guiToggleKey = Enum.KeyCode.K -- tecla fixa para abrir/fechar painel
local flyBind = Enum.KeyCode.F -- bind inicial do Fly (pode ser alterado pela UI)
local capturingFlyBind = false -- flag quando esperando input para bind

-- Controle de tempo AFK
local lastInput = tick() -- tempo do último input do usuário
local function updateLastInput()
    lastInput = tick()
end

-- Atualiza referências quando respawn local
player.CharacterAdded:Connect(function(c)
    char = c
    hrp = char:WaitForChild("HumanoidRootPart")
    -- Se estiver voando, re-iniciar objetos
    if state.fly then
        if bv then bv:Destroy() bv = nil end
        if bg then bg:Destroy() bg = nil end
        startFly()
    end
end)

-- Util: pega root do target
local function getTargetRoot(model)
    if not model then return nil end
    if model == char then return nil end
    return model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
end

-- Hitbox visual
local function applyHitbox()
    if not state.target then return end
    local root = getTargetRoot(state.target)
    if not root then return end
    local existing = root:FindFirstChild("HitboxBox")
    if existing and existing:IsA("BoxHandleAdornment") then
        existing.Size = Vector3.new(state.hitboxSize, state.hitboxSize, state.hitboxSize)
        return
    end
    local box = Instance.new("BoxHandleAdornment")
    box.Name = "HitboxBox"
    box.Adornee = root
    box.Size = Vector3.new(state.hitboxSize, state.hitboxSize, state.hitboxSize)
    box.Color3 = Color3.fromRGB(255, 0, 0)
    box.Transparency = 0.4
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Parent = root
end

local function removeHitbox()
    if not state.target then return end
    for _, v in pairs(state.target:GetDescendants()) do
        if v.Name == "HitboxBox" then
            v:Destroy()
        end
    end
end

-- Fly
local bv, bg
function startFly()
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
    if not hrp then return end
    bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bv.Parent = hrp
    bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
    bg.Parent = hrp
end
local function stopFly()
    if bv then bv:Destroy() bv = nil end
    if bg then bg:Destroy() bg = nil end
end
RunService.RenderStepped:Connect(function()
    if not state.fly or not bv or not bg then return end
    local cam = workspace.CurrentCamera
    local dir = Vector3.new(0,0,0)
    if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end
    if dir.Magnitude > 0 then
        bv.Velocity = dir.Unit * state.flySpeed
    else
        bv.Velocity = Vector3.zero
    end
    bg.CFrame = workspace.CurrentCamera.CFrame
end)

-- Noclip
RunService.Stepped:Connect(function()
    if state.noclip and char then
        for _, p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then
                p.CanCollide = false
            end
        end
    end
end)

-- Ativar Tool (algumas ferramentas precisam disso para que o clique ataque)
local function activateTool()
    local tool = char and char:FindFirstChildOfClass("Tool")
    if tool then
        pcall(function() tool:Activate() end)
    end
end

-- ANTI-AFK: usa VirtualUser no evento Idled, respeitando state.antiAfk
player.Idled:Connect(function()
    if state.antiAfk then
        pcall(function()
            VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        end)
    end
end)

-- GUI helper: toggle estilo imagem
local function createToggle(parent, pos, initial, callback)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.fromOffset(54, 30)
    container.Position = pos
    container.BackgroundTransparency = 1

    local bg = Instance.new("Frame", container)
    bg.Size = UDim2.fromScale(1,1)
    bg.Position = UDim2.fromScale(0,0)
    bg.BackgroundColor3 = initial and Color3.fromRGB(60,60,60) or Color3.fromRGB(200,200,200)
    bg.BorderSizePixel = 0
    local bgCorner = Instance.new("UICorner", bg)
    bgCorner.CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame", bg)
    knob.Size = UDim2.fromOffset(26,26)
    knob.Position = initial and UDim2.fromOffset(26,2) or UDim2.fromOffset(2,2)
    knob.BackgroundColor3 = Color3.fromRGB(255,255,255)
    local knobCorner = Instance.new("UICorner", knob)
    knobCorner.CornerRadius = UDim.new(1,0)

    local function update(v)
        local goal = {}
        goal.BackgroundColor3 = v and Color3.fromRGB(60,60,60) or Color3.fromRGB(200,200,200)
        TweenService:Create(bg, TweenInfo.new(0.12), goal):Play()
        local knobGoal = {Position = v and UDim2.fromOffset(26,2) or UDim2.fromOffset(2,2)}
        TweenService:Create(knob, TweenInfo.new(0.12), knobGoal):Play()
    end

    local value = initial
    bg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            value = not value
            update(value)
            callback(value)
        end
    end)

    return {
        frame = container,
        set = function(v) value = v; update(v) end,
        get = function() return value end
    }
end

-- GUI principal (LKscripts)
local gui = Instance.new("ScreenGui")
gui.Name = "LKscriptsGui"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromOffset(380,420)
frame.Position = UDim2.fromOffset(40,120)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true
frame.Name = "MainFrame"
local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0,8)

-- Header
local header = Instance.new("Frame", frame)
header.Size = UDim2.new(1,0,0,36)
header.Position = UDim2.fromOffset(0,0)
header.BackgroundTransparency = 1

local title = Instance.new("TextLabel", header)
title.Text = "LKscripts"
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(240,240,240)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Position = UDim2.fromOffset(12,0)

-- Close button (X)
local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.fromOffset(34,24)
closeBtn.Position = UDim2.new(1,-40,0,6)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(200,60,60)
closeBtn.TextColor3 = Color3.new(1,1,1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.AutoButtonColor = true
local closeCorner = Instance.new("UICorner", closeBtn)
closeCorner.CornerRadius = UDim.new(0,6)
closeBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

-- Minimize button (-)
local minimizeBtn = Instance.new("TextButton", header)
minimizeBtn.Size = UDim2.fromOffset(34,24)
minimizeBtn.Position = UDim2.new(1,-80,0,6)
minimizeBtn.Text = "-"
minimizeBtn.BackgroundColor3 = Color3.fromRGB(120,120,120)
minimizeBtn.TextColor3 = Color3.new(1,1,1)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 18
local minCorner = Instance.new("UICorner", minimizeBtn)
minCorner.CornerRadius = UDim.new(0,6)

local content = Instance.new("Frame", frame)
content.Size = UDim2.new(1,0,1,-36)
content.Position = UDim2.fromOffset(0,36)
content.BackgroundTransparency = 1

local collapsed = false
minimizeBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    if collapsed then
        frame.Size = UDim2.fromOffset(380,42)
        content.Visible = false
        minimizeBtn.Text = "+"
    else
        frame.Size = UDim2.fromOffset(380,420)
        content.Visible = true
        minimizeBtn.Text = "-"
    end
end)

-- Tabs (Farm, Exploits)
local tabsFrame = Instance.new("Frame", content)
tabsFrame.Size = UDim2.fromOffset(360,36)
tabsFrame.Position = UDim2.fromOffset(10,6)
tabsFrame.BackgroundTransparency = 1

local function makeTabButton(parent, text, x)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.fromOffset(170,30)
    b.Position = UDim2.fromOffset(x,3)
    b.Text = text
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 14
    b.TextColor3 = Color3.fromRGB(230,230,230)
    b.BackgroundColor3 = Color3.fromRGB(45,45,45)
    local c = Instance.new("UICorner", b)
    c.CornerRadius = UDim.new(0,6)
    return b
end

local farmTabBtn = makeTabButton(tabsFrame, "Farm", 0)
local exploitsTabBtn = makeTabButton(tabsFrame, "Exploits", 180)

local farmFrame = Instance.new("Frame", content)
farmFrame.Size = UDim2.fromOffset(360,300)
farmFrame.Position = UDim2.fromOffset(10,48)
farmFrame.BackgroundColor3 = Color3.fromRGB(24,24,24)
local farmCorner = Instance.new("UICorner", farmFrame)
farmCorner.CornerRadius = UDim.new(0,6)

local exploitsFrame = Instance.new("Frame", content)
exploitsFrame.Size = UDim2.fromOffset(360,300)
exploitsFrame.Position = UDim2.fromOffset(10,48)
exploitsFrame.BackgroundColor3 = Color3.fromRGB(24,24,24)
exploitsFrame.Visible = false
local expCorner = Instance.new("UICorner", exploitsFrame)
expCorner.CornerRadius = UDim.new(0,6)

local function selectTab(name)
    if name == "Farm" then
        farmFrame.Visible = true
        exploitsFrame.Visible = false
    else
        farmFrame.Visible = false
        exploitsFrame.Visible = true
    end
end
farmTabBtn.MouseButton1Click:Connect(function() selectTab("Farm") end)
exploitsTabBtn.MouseButton1Click:Connect(function() selectTab("Exploits") end)

-- Helpers UI
local function addLabel(parent, text, y)
    local l = Instance.new("TextLabel", parent)
    l.Size = UDim2.fromOffset(200,20)
    l.Position = UDim2.fromOffset(12,y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(220,220,220)
    l.Font = Enum.Font.Gotham
    l.TextSize = 14
    l.TextXAlignment = Enum.TextXAlignment.Left
    return l
end
local function addButton(parent, text, y, cb)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.fromOffset(160,28)
    b.Position = UDim2.fromOffset(12,y)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    b.TextColor3 = Color3.fromRGB(240,240,240)
    b.BackgroundColor3 = Color3.fromRGB(55,55,55)
    local c = Instance.new("UICorner", b)
    c.CornerRadius = UDim.new(0,6)
    b.MouseButton1Click:Connect(cb)
    return b
end

-- Farm Tab UI
addLabel(farmFrame, "Farm - Auto Clicker, Hitbox e Anti-AFK", 8)

-- AutoClicker toggle
local acLabel = addLabel(farmFrame, "Auto Clicker", 40)
local acToggle = createToggle(farmFrame, UDim2.fromOffset(300,36), false, function(v)
    state.autoclick = v
end)

-- Speed control (TextBox para digitar delay)
local speedLabel = addLabel(farmFrame, "Velocidade AutoClick (seg)", 80)

local acInput = Instance.new("TextBox", farmFrame)
acInput.Size = UDim2.fromOffset(120,28)
acInput.Position = UDim2.fromOffset(12,110)
acInput.BackgroundColor3 = Color3.fromRGB(50,50,50)
acInput.TextColor3 = Color3.fromRGB(220,220,220)
acInput.Font = Enum.Font.Gotham
acInput.TextSize = 14
acInput.ClearTextOnFocus = false
acInput.Text = string.format("%.2f", state.autoclickDelay)
local acCorner = Instance.new("UICorner", acInput)
acCorner.CornerRadius = UDim.new(0,6)

local acSetBtn = addButton(farmFrame, "Aplicar", 110, function()
    local v = tonumber(acInput.Text)
    if v and v >= 0.01 then
        state.autoclickDelay = v
        acInput.Text = string.format("%.2f", state.autoclickDelay)
    else
        acInput.Text = string.format("%.2f", state.autoclickDelay)
    end
end)
acSetBtn.Position = UDim2.fromOffset(140,110)

local acValue = Instance.new("TextLabel", farmFrame)
acValue.Size = UDim2.fromOffset(120,24)
acValue.Position = UDim2.fromOffset(172,110)
acValue.BackgroundTransparency = 1
acValue.TextColor3 = Color3.fromRGB(220,220,220)
acValue.Font = Enum.Font.Gotham
acValue.TextSize = 14
acValue.Text = tostring(state.autoclickDelay)
spawn(function()
    while gui.Parent do
        acValue.Text = string.format("%.2f", state.autoclickDelay)
        task.wait(0.15)
    end
end)

-- Hitbox controls (TextBox para digitar tamanho)
addLabel(farmFrame, "Hitbox", 150)
local hbToggle = createToggle(farmFrame, UDim2.fromOffset(300,146), state.hitbox, function(v)
    state.hitbox = v
    if v then
        applyHitbox()
    else
        removeHitbox()
    end
end)

local hbInput = Instance.new("TextBox", farmFrame)
hbInput.Size = UDim2.fromOffset(120,28)
hbInput.Position = UDim2.fromOffset(12,180)
hbInput.BackgroundColor3 = Color3.fromRGB(50,50,50)
hbInput.TextColor3 = Color3.fromRGB(220,220,220)
hbInput.Font = Enum.Font.Gotham
hbInput.TextSize = 14
hbInput.ClearTextOnFocus = false
hbInput.Text = tostring(state.hitboxSize)
local hbCorner = Instance.new("UICorner", hbInput)
hbCorner.CornerRadius = UDim.new(0,6)

local hbSetBtn = addButton(farmFrame, "Aplicar", 180, function()
    local v = tonumber(hbInput.Text)
    if v and v >= 6 then
        state.hitboxSize = v
        hbInput.Text = tostring(state.hitboxSize)
        if state.hitbox then applyHitbox() end
    else
        hbInput.Text = tostring(state.hitboxSize)
    end
end)
hbSetBtn.Position = UDim2.fromOffset(140,180)

addButton(farmFrame, "Selecionar NPC (olhando)", 220, function()
    local cam = workspace.CurrentCamera
    local ray = cam:ViewportPointToRay(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
    local res = workspace:Raycast(ray.Origin, ray.Direction * 500)
    if res and res.Instance then
        local model = res.Instance:FindFirstAncestorOfClass("Model")
        if model and model ~= char then
            state.target = model
            if state.hitbox then
                applyHitbox()
            end
        end
    end
end)

-- Anti-AFK toggle (adicionado na aba Farm)
addLabel(farmFrame, "Anti-AFK", 260)
local afkToggle = createToggle(farmFrame, UDim2.fromOffset(300,256), state.antiAfk, function(v)
    state.antiAfk = v
    if v then
        print("ANTI-AFK ATIVO")
    else
        print("ANTI-AFK DESATIVADO")
    end
end)

-- AFK timer label (mostra tempo desde último input)
local afkTimeLabel = Instance.new("TextLabel", farmFrame)
afkTimeLabel.Size = UDim2.fromOffset(320,20)
afkTimeLabel.Position = UDim2.fromOffset(12,300)
afkTimeLabel.BackgroundTransparency = 1
afkTimeLabel.TextColor3 = Color3.fromRGB(200,200,200)
afkTimeLabel.Font = Enum.Font.Gotham
afkTimeLabel.TextSize = 14
afkTimeLabel.TextXAlignment = Enum.TextXAlignment.Left
afkTimeLabel.Text = "AFK: 00:00"

spawn(function()
    while gui.Parent do
        local delta = math.max(0, tick() - lastInput)
        local s = math.floor(delta % 60)
        local m = math.floor((delta / 60) % 60)
        afkTimeLabel.Text = string.format("AFK: %02d:%02d    (Anti-AFK: %s)", m, s, state.antiAfk and "ON" or "OFF")
        task.wait(0.5)
    end
end)

-- Exploits Tab UI
addLabel(exploitsFrame, "Exploits - Fly, Noclip e ESP", 8)

local flyLabel = addLabel(exploitsFrame, "Fly", 40)
local flyToggle = createToggle(exploitsFrame, UDim2.fromOffset(300,36), state.fly, function(v)
    state.fly = v
    if v then startFly() else stopFly() end
end)

addLabel(exploitsFrame, "Velocidade Fly", 80)

-- TextBox para digitar velocidade de fly diretamente
local flyInput = Instance.new("TextBox", exploitsFrame)
flyInput.Size = UDim2.fromOffset(120,28)
flyInput.Position = UDim2.fromOffset(12,110)
flyInput.BackgroundColor3 = Color3.fromRGB(50,50,50)
flyInput.TextColor3 = Color3.fromRGB(220,220,220)
flyInput.Font = Enum.Font.Gotham
flyInput.TextSize = 14
flyInput.ClearTextOnFocus = false
flyInput.Text = tostring(state.flySpeed)
local flyCorner = Instance.new("UICorner", flyInput)
flyCorner.CornerRadius = UDim.new(0,6)

local flySetBtn = addButton(exploitsFrame, "Aplicar", 110, function()
    local v = tonumber(flyInput.Text)
    if v and v >= 10 then
        state.flySpeed = v
        flyInput.Text = tostring(state.flySpeed)
    else
        flyInput.Text = tostring(state.flySpeed)
    end
end)
flySetBtn.Position = UDim2.fromOffset(140,110)

local flyVal = Instance.new("TextLabel", exploitsFrame)
flyVal.Size = UDim2.fromOffset(120,24)
flyVal.Position = UDim2.fromOffset(172,110)
flyVal.BackgroundTransparency = 1
flyVal.TextColor3 = Color3.fromRGB(220,220,220)
flyVal.Font = Enum.Font.Gotham
flyVal.TextSize = 14
flyVal.Text = tostring(state.flySpeed)
spawn(function()
    while gui.Parent do
        flyVal.Text = tostring(state.flySpeed)
        task.wait(0.15)
    end
end)

-- Fly Bind UI (ao lado do Fly)
addLabel(exploitsFrame, "Fly Bind", 150)
local flyBindBox = Instance.new("TextLabel", exploitsFrame)
flyBindBox.Size = UDim2.fromOffset(120,28)
flyBindBox.Position = UDim2.fromOffset(12,180)
flyBindBox.BackgroundColor3 = Color3.fromRGB(50,50,50)
flyBindBox.TextColor3 = Color3.fromRGB(220,220,220)
flyBindBox.Font = Enum.Font.Gotham
flyBindBox.TextSize = 14
flyBindBox.Text = tostring(flyBind.Name)
local flyBindCorner = Instance.new("UICorner", flyBindBox)
flyBindCorner.CornerRadius = UDim.new(0,6)

local setFlyBindBtn = addButton(exploitsFrame, "Definir", 180, function()
    capturingFlyBind = true
    flyBindBox.Text = "Pressione uma tecla..."
end)
setFlyBindBtn.Position = UDim2.fromOffset(140,180)

-- Noclip
addLabel(exploitsFrame, "Noclip", 220)
local noclipToggle = createToggle(exploitsFrame, UDim2.fromOffset(300,216), state.noclip, function(v)
    state.noclip = v
end)

-- ESP (Esqueleto) toggle
addLabel(exploitsFrame, "ESP Esqueleto", 260)
local espToggle = createToggle(exploitsFrame, UDim2.fromOffset(300,256), state.esp, function(v)
    state.esp = v
    if not v then
        -- limpar desenhos quando desligado
        for p, t in pairs(Skeletons) do
            if t then
                for _, line in ipairs(t.Lines) do
                    pcall(function() line:Remove() end)
                end
                pcall(function() t.Name:Remove() end)
                Skeletons[p] = nil
            end
        end
    end
end)

-- Keybinds para ajustar flySpeed (mantidos como atalhos rápidos) e binds gerais
UIS.InputBegan:Connect(function(i, gp)
    if gp then return end

    -- atualiza último input do usuário
    updateLastInput()

    -- se estamos capturando bind do fly, usa a tecla pressionada
    if capturingFlyBind then
        if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode then
            flyBind = i.KeyCode
            flyBindBox.Text = tostring(flyBind.Name)
        end
        capturingFlyBind = false
        return
    end

    -- toggle GUI com tecla guiToggleKey (K por padrão)
    if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode == guiToggleKey then
        frame.Visible = not frame.Visible
        return
    end

    -- atalhos rápidos para ajustar flySpeed
    if i.UserInputType == Enum.UserInputType.Keyboard then
        if i.KeyCode == Enum.KeyCode.Equals then
            state.flySpeed = state.flySpeed + 10
            flyInput.Text = tostring(state.flySpeed)
            return
        elseif i.KeyCode == Enum.KeyCode.Minus then
            state.flySpeed = math.max(10, state.flySpeed - 10)
            flyInput.Text = tostring(state.flySpeed)
            return
        end
    end

    -- bind do fly (qualquer tecla definida)
    if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode == flyBind then
        state.fly = not state.fly
        if state.fly then startFly() else stopFly() end
        flyToggle.set(state.fly)
        return
    end
end)

-- Também contar outros tipos de input (movimento do mouse etc.)
UIS.InputChanged:Connect(function(i)
    updateLastInput()
end)

-- Função que verifica se o mouse está sobre a GUI (para evitar cliques no painel)
local function isMouseOverGui()
    local mpos = UIS:GetMouseLocation() -- Vector2
    local fp = frame.AbsolutePosition
    local fs = frame.AbsoluteSize
    if mpos.X >= fp.X and mpos.X <= fp.X + fs.X and mpos.Y >= fp.Y and mpos.Y <= fp.Y + fs.Y then
        return true
    end
    return false
end

-- AUTCLICKER (VIM)
task.spawn(function()
    repeat task.wait() until frame and frame.Parent and frame.AbsoluteSize.X > 0

    local cam = workspace.CurrentCamera

    while true do
        if state.autoclick then
            if isMouseOverGui() then
                task.wait(0.1)
            else
                local clickX, clickY = cam.ViewportSize.X/2, cam.ViewportSize.Y/2

                if state.target then
                    local root = getTargetRoot(state.target)
                    if root then
                        local vp, onScreen = cam:WorldToViewportPoint(root.Position)
                        if onScreen then
                            clickX = math.clamp(vp.X, 0, cam.ViewportSize.X)
                            clickY = math.clamp(vp.Y, 0, cam.ViewportSize.Y)

                            -- se a posição cair sobre o painel, usa centro
                            local fp = frame.AbsolutePosition
                            local fs = frame.AbsoluteSize
                            if clickX >= fp.X and clickX <= fp.X + fs.X and clickY >= fp.Y and clickY <= fp.Y + fs.Y then
                                clickX = cam.ViewportSize.X/2
                                clickY = cam.ViewportSize.Y/2
                            end
                        else
                            clickX, clickY = cam.ViewportSize.X/2, cam.ViewportSize.Y/2
                        end
                    end
                end

                -- ativa tool antes do clique
                activateTool()

                pcall(function()
                    VIM:SendMouseButtonEvent(clickX, clickY, 0, true, game, 0)
                    task.wait(0.02)
                    VIM:SendMouseButtonEvent(clickX, clickY, 0, false, game, 0)
                end)

                task.wait(state.autoclickDelay or 0.06)
            end
        else
            task.wait(0.12)
        end
    end
end)

-- ESP Esqueleto (Drawing) - implementação integrada
-- Conexões de ossos (R15 padrão; se o avatar usar R6 alguns nomes podem não existir)
local Connections = {
    {"Head","UpperTorso"},
    {"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"},
    {"LeftUpperArm","LeftLowerArm"},
    {"LeftLowerArm","LeftHand"},
    {"UpperTorso","RightUpperArm"},
    {"RightUpperArm","RightLowerArm"},
    {"RightLowerArm","RightHand"},
    {"LowerTorso","LeftUpperLeg"},
    {"LeftUpperLeg","LeftLowerLeg"},
    {"LeftLowerLeg","LeftFoot"},
    {"LowerTorso","RightUpperLeg"},
    {"RightUpperLeg","RightLowerLeg"},
    {"RightLowerLeg","RightFoot"},
}

-- Cria linha (Drawing)
local function CreateLine()
    local ok, line = pcall(function()
        local l = Drawing.new("Line")
        l.Color = Color3.fromRGB(0, 255, 0)
        l.Thickness = 2
        l.Transparency = 1
        return l
    end)
    if ok then return line end
    return nil
end

-- Cria texto (Drawing)
local function CreateName()
    local ok, text = pcall(function()
        local t = Drawing.new("Text")
        t.Size = 16
        t.Center = true
        t.Outline = true
        t.Color = Color3.fromRGB(255, 255, 255)
        t.Transparency = 1
        return t
    end)
    if ok then return text end
    return nil
end

-- Armazena linhas e nome para cada player
local Skeletons = {}

-- Atualiza o esqueleto e o nome de um player
local function UpdateSkeleton(plr)
    if not state.esp then return end
    if plr == player then return end
    local charP = plr.Character
    if not charP then
        if Skeletons[plr] then
            for _, line in ipairs(Skeletons[plr].Lines) do
                pcall(function() line.Visible = false end)
            end
            pcall(function() Skeletons[plr].Name.Visible = false end)
        end
        return
    end
    local humanoid = charP:FindFirstChildOfClass("Humanoid")
    local head = charP:FindFirstChild("Head")
    local hrpP = charP:FindFirstChild("HumanoidRootPart")
    if not (humanoid and humanoid.Health > 0 and head and hrpP) then
        if Skeletons[plr] then
            for _, line in ipairs(Skeletons[plr].Lines) do
                pcall(function() line.Visible = false end)
            end
            pcall(function() Skeletons[plr].Name.Visible = false end)
        end
        return
    end

    if not Skeletons[plr] then
        Skeletons[plr] = {Lines = {}, Name = CreateName()}
        for i = 1, #Connections do
            local ln = CreateLine()
            table.insert(Skeletons[plr].Lines, ln)
        end
    end

    local cam = workspace.CurrentCamera
    for i, conn in ipairs(Connections) do
        local part1 = charP:FindFirstChild(conn[1])
        local part2 = charP:FindFirstChild(conn[2])
        local line = Skeletons[plr].Lines[i]
        if line and part1 and part2 then
            local pos1, vis1 = cam:WorldToViewportPoint(part1.Position)
            local pos2, vis2 = cam:WorldToViewportPoint(part2.Position)
            if vis1 and vis2 then
                pcall(function()
                    line.Visible = true
                    line.From = Vector2.new(pos1.X, pos1.Y)
                    line.To = Vector2.new(pos2.X, pos2.Y)
                end)
            else
                pcall(function() line.Visible = false end)
            end
        else
            if line then pcall(function() line.Visible = false end) end
        end
    end

    -- Nome acima da cabeça
    local headPos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(head.Position)
    local nameText = Skeletons[plr].Name
    if nameText then
        if onScreen then
            pcall(function()
                nameText.Visible = true
                nameText.Text = plr.Name
                nameText.Position = Vector2.new(headPos.X, headPos.Y - 25)
                nameText.Color = Color3.fromRGB(255,255,255)
            end)
        else
            pcall(function() nameText.Visible = false end)
        end
    end
end

-- Atualiza todos no RenderStepped (quando habilitado)
RunService.RenderStepped:Connect(function()
    if not state.esp then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        UpdateSkeleton(plr)
    end
end)

-- Limpeza quando player sai
Players.PlayerRemoving:Connect(function(plr)
    if Skeletons[plr] then
        for _, line in ipairs(Skeletons[plr].Lines) do
            pcall(function() line:Remove() end)
        end
        pcall(function() Skeletons[plr].Name:Remove() end)
        Skeletons[plr] = nil
    end
end)

-- Se novos players entrarem, garantir limpeza/estado inicial
Players.PlayerAdded:Connect(function(plr)
    if Skeletons[plr] then
        for _, line in ipairs(Skeletons[plr].Lines) do
            pcall(function() line:Remove() end)
        end
        pcall(function() Skeletons[plr].Name:Remove() end)
        Skeletons[plr] = nil
    end
end)

print("LKscripts carregado (AutoClicker VIM integrado + ESP + Anti-AFK + Binds)")

-- Inicializa toggles visuais
flyToggle.set(state.fly)
noclipToggle.set(state.noclip)
hbToggle.set(state.hitbox)
acToggle.set(state.autoclick)
espToggle.set(state.esp)
afkToggle.set(state.antiAfk)
message.txt
30 KB
