--// Sound Global 
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer

--// ============================================
-- SONS DO JOGO
--// ============================================
local SONS = {
    { nome = "Angry",           caminho = "Angry" },
    { nome = "Crash",           caminho = "Crash" },
    { nome = "CrazyA",          caminho = "CrazyA" },
    { nome = "CrazyPor",        caminho = "CrazyPor" },
    { nome = "Pop",             caminho = "Pop" },
    { nome = "SharkMinnows",    caminho = "SharkMinnows" },
    { nome = "Splosion",        caminho = "Splosion" },
    { nome = "Success",         caminho = "Success" },
    { nome = "TypewriterSound", caminho = "TypewriterSound" },
    { nome = "Valkyries",       caminho = "Valkyries" },

    { nome = "Beep",            caminho = "SharkMinnows.Beep" },
    { nome = "CountGo",         caminho = "SharkMinnows.CountGo" },
    { nome = "Crash (Minnows)", caminho = "SharkMinnows.Crash" },
    { nome = "Grind",           caminho = "SharkMinnows.Grind" },
    { nome = "Roar",            caminho = "SharkMinnows.Roar" },
    { nome = "Siren",           caminho = "SharkMinnows.Siren" },
}

local sonsValidos = {}
for _, s in ipairs(SONS) do
    local som = SoundService
    for parte in string.gmatch(s.caminho, "[^%.]+") do
        som = som and som:FindFirstChild(parte)
    end

    if som and som:IsA("Sound") then
        table.insert(sonsValidos, { nome = s.nome, som = som })
    end
end

--// ============================================
-- REMOTE
--// ============================================
local defaultServerSoundEvent = ReplicatedStorage:FindFirstChild("DefaultSoundEvents")
defaultServerSoundEvent = defaultServerSoundEvent and defaultServerSoundEvent:FindFirstChild("DefaultServerSoundEvent")

if not defaultServerSoundEvent then
    warn("❌ DefaultServerSoundEvent não encontrado")
    return
end

--// ============================================
-- GUI (visual Ducky / Shark Impulse)
--// ============================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SoundGlobalGui"
screenGui.Parent = CoreGui
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 160)
frame.Position = UDim2.new(0, 20, 0.5, -80)
frame.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

-- ============================================
-- TÍTULO
-- ============================================
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Text = "🔊 Sound Global"
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

-- ============================================
-- SELETOR DE SOM (label + valor)
-- ============================================
local somLabel = Instance.new("TextLabel")
somLabel.Size = UDim2.new(1, -20, 0, 14)
somLabel.Position = UDim2.new(0, 10, 0, 32)
somLabel.BackgroundTransparency = 1
somLabel.TextColor3 = Color3.fromRGB(180, 180, 200)
somLabel.Text = "🎵 Current Sound:"
somLabel.Font = Enum.Font.Gotham
somLabel.TextSize = 10
somLabel.TextXAlignment = Enum.TextXAlignment.Left
somLabel.Parent = frame

local somBtn = Instance.new("TextButton")
somBtn.Size = UDim2.new(1, -20, 0, 32)
somBtn.Position = UDim2.new(0, 10, 0, 48)
somBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 100)
somBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
somBtn.Text = "🎵 " .. (sonsValidos[1] and sonsValidos[1].nome or "?")
somBtn.Font = Enum.Font.GothamBold
somBtn.TextSize = 13
somBtn.BorderSizePixel = 0
somBtn.AutoButtonColor = false
somBtn.Parent = frame
Instance.new("UICorner", somBtn).CornerRadius = UDim.new(0, 8)

somBtn.MouseEnter:Connect(function()
    TweenService:Create(somBtn, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(80, 80, 130),
    }):Play()
end)

somBtn.MouseLeave:Connect(function()
    TweenService:Create(somBtn, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(60, 60, 100),
    }):Play()
end)

-- ============================================
-- BOTÃO TOCAR (igual ao 🦆 Spawnar)
-- ============================================
local playBtn = Instance.new("TextButton")
playBtn.Size = UDim2.new(1, -20, 0, 44)
playBtn.Position = UDim2.new(0, 10, 0, 88)
playBtn.BackgroundColor3 = Color3.fromRGB(220, 120, 0)
playBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
playBtn.Text = "🔊 Play Sound"
playBtn.Font = Enum.Font.GothamBold
playBtn.TextSize = 14
playBtn.BorderSizePixel = 0
playBtn.AutoButtonColor = false
playBtn.Parent = frame
Instance.new("UICorner", playBtn).CornerRadius = UDim.new(0, 8)

playBtn.MouseEnter:Connect(function()
    TweenService:Create(playBtn, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(250, 150, 30),
    }):Play()
end)

playBtn.MouseLeave:Connect(function()
    TweenService:Create(playBtn, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(220, 120, 0),
    }):Play()
end)

-- ============================================
-- TOCAR
-- ============================================
local somAtual = 1

local function tocar(som)
    if not som then return end

    if not som.IsLoaded then
        task.spawn(function()
            while not som.IsLoaded do
                task.wait()
            end
        end)
    end

    som.Volume = 1.5
    som.PlaybackSpeed = 1
    som.Pitch = 1
    som.Looped = false

    som:Play()

    local soundParams = {
        SoundId = som.SoundId,
        Volume = som.Volume,
        PlaybackSpeed = som.PlaybackSpeed,
        Pitch = som.Pitch,
        Looped = som.Looped,
    }

    pcall(function()
        defaultServerSoundEvent:FireServer(soundParams)
    end)
end

-- ============================================
-- CONTROLES
-- ============================================
somBtn.MouseButton1Click:Connect(function()
    somAtual = somAtual % #sonsValidos + 1
    local s = sonsValidos[somAtual]
    somBtn.Text = "🎵 " .. s.nome
end)

playBtn.MouseButton1Click:Connect(function()
    -- Flash visual
    TweenService:Create(playBtn, TweenInfo.new(0.08), {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    }):Play()
    task.delay(0.08, function()
        TweenService:Create(playBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(220, 120, 0),
        }):Play()
    end)

    local s = sonsValidos[somAtual]
    tocar(s.som)
end)

print("✅ Sound Global carregado (" .. #sonsValidos .. " sons) — visual Ducky")
