-- 🌤️ SKYHUB ULTIMATE BLUE AURORA

local player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")

local gui = Instance.new("ScreenGui")
gui.Name = "SkyHub"
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- =========================
-- 🌤️ FRAME
-- =========================
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0, 320, 0, 220)
frame.Position = UDim2.new(0.5, -160, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(15, 25, 60)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.ClipsDescendants = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 16)

-- =========================
-- 🌈 AURORA GRADIENT
-- =========================
local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80,180,255)),
    ColorSequenceKeypoint.new(0.3, Color3.fromRGB(180,120,255)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(120,255,200)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,120,200))
})
grad.Parent = frame

task.spawn(function()
    while gui.Parent do
        for i = 0, 360 do
            grad.Rotation = i
            task.wait(0.02)
        end
    end
end)

-- =========================
-- ⭐ STARS
-- =========================
for i = 1, 75 do
    local star = Instance.new("Frame")
    star.Size = UDim2.new(0, math.random(1,3), 0, math.random(1,3))
    star.Position = UDim2.new(math.random(),0,math.random(),0)
    star.BackgroundColor3 = Color3.fromRGB(255,255,255)
    star.BackgroundTransparency = math.random(2,8)/10
    star.BorderSizePixel = 0
    star.Parent = frame
    Instance.new("UICorner", star).CornerRadius = UDim.new(1,0)

    TweenService:Create(star,
        TweenInfo.new(math.random(2,4), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        {BackgroundTransparency = 0.2}
    ):Play()
end

-- =========================
-- ☁️ CLOUDS
-- =========================
for i = 1, 12 do
    local cloud = Instance.new("TextLabel")
    cloud.BackgroundTransparency = 1
    cloud.Text = "☁️"
    cloud.TextSize = math.random(20, 38)
    cloud.Parent = frame

    cloud.Position = UDim2.new(math.random(5,95)/100,0,math.random(10,80)/100,0)

    TweenService:Create(cloud,
        TweenInfo.new(math.random(6,10), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        {
            Position = UDim2.new(math.random(5,95)/100,0,math.random(10,80)/100,0)
        }
    ):Play()
end

-- =========================
-- ⚡ LIGHTNING
-- =========================
task.spawn(function()
    while gui.Parent do
        task.wait(math.random(3,6))

        local flash = Instance.new("Frame")
        flash.Size = UDim2.new(1,0,1,0)
        flash.BackgroundColor3 = Color3.fromRGB(255,255,255)
        flash.BackgroundTransparency = 0.85
        flash.Parent = frame

        TweenService:Create(flash, TweenInfo.new(0.15), {
            BackgroundTransparency = 1
        }):Play()

        task.wait(0.2)
        flash:Destroy()
    end
end)

-- =========================
-- 🚀 ROCKET ORBIT (OVAL)
-- =========================
local rocket = Instance.new("TextLabel")
rocket.Size = UDim2.new(0, 50, 0, 50)
rocket.BackgroundTransparency = 1
rocket.Text = "🚀"
rocket.TextSize = 34
rocket.Parent = frame

task.spawn(function()
    local angle = 0
    while gui.Parent do
        angle = angle + 0.05

        local cx, cy = 0.5, 0.35
        local rx, ry = 0.45, 0.18

        rocket.Position = UDim2.new(
            cx + math.cos(angle) * rx,
            -25,
            cy + math.sin(angle) * ry,
            -25
        )

        task.wait(0.03)
    end
end)

-- =========================
-- 💜 TITLE SKYHUB
-- =========================
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Position = UDim2.new(0, 0, 0, 6)
title.BackgroundTransparency = 1
title.Text = "SKYHUB"
title.TextColor3 = Color3.fromRGB(180, 90, 255)
title.TextSize = 34
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Center
title.Parent = frame

local glow = Instance.new("UIStroke")
glow.Color = Color3.fromRGB(220, 140, 255)
glow.Thickness = 2.5
glow.Transparency = 0.25
glow.Parent = title

-- =========================
-- ❌ CLOSE BUTTON
-- =========================
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 24, 0, 24)
close.Position = UDim2.new(1, -28, 0, 8)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(255,70,70)
close.TextColor3 = Color3.fromRGB(255,255,255)
close.Parent = frame
Instance.new("UICorner", close).CornerRadius = UDim.new(1,0)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- =========================
-- 🚀 BUTTON
-- =========================
local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -30, 0, 45)
button.Position = UDim2.new(0, 15, 1, -55)
button.Text = "EXECUTE SKYHUB"
button.BackgroundColor3 = Color3.fromRGB(80,140,255)
button.TextColor3 = Color3.fromRGB(255,255,255)
button.Font = Enum.Font.GothamBold
button.TextSize = 16
button.Parent = frame
Instance.new("UICorner", button).CornerRadius = UDim.new(0,12)

-- =========================
-- 🔁 RENAMER (PATSTORE → SKYHUB / SKY)
-- =========================
local function renameElement(v)
    if v:IsA("TextLabel") or v:IsA("TextButton") then
        local txt = string.lower(v.Text)

        if string.find(txt, "patstore") then
            v.Text = "🌌 SKYHUB"
        end

        if txt == "ps" then
            v.Text = "SKY"
        end
    end

    if v:IsA("ImageLabel") or v:IsA("ImageButton") then
        local nm = string.lower(v.Name)

        if string.find(nm, "patstore") or string.find(nm, "ps") then
            v.Image = ""
        end
    end
end

local function scanAll()
    for _, v in pairs(game:GetDescendants()) do
        renameElement(v)
    end
end

game.DescendantAdded:Connect(function(v)
    task.wait()
    renameElement(v)
end)

-- =========================
-- 🚀 EXECUTE
-- =========================
button.MouseButton1Click:Connect(function()
    gui:Destroy()

    -- ⚠️ LOADER TETAP DIPERTAHANKAN
    loadstring(game:HttpGet("https://patstoresc.duckdns.org/files/v1/loaders/596c09eb7e304a8988a8eb2fdaf381ec.lua"))()

    task.wait(1)
    scanAll()
end)
