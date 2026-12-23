-- ============================================================
-- MYTHIC EMOTE HUB v1.0 // AUTO-FETCH EDITION (7YD7 STYLE)
-- Zero Manual IDs | 100% FE (R15 & R6 Supported)
-- Dev: fall-debug | Mobile & PC Executor Ready
-- ============================================================

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

-- Hapus UI lama jika di-execute ulang
local oldUI = CoreGui:FindFirstChild("MythicEmoteHubUI")
if oldUI then oldUI:Destroy() end

-- ============================================================
-- 1. UI EMOTE HUB (NEON GREEN COMPACT MOBILE UI)
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MythicEmoteHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 310, 0, 360)
MainFrame.Position = UDim2.new(0.5, -155, 0.5, -180)
MainFrame.BackgroundColor3 = Color3.fromRGB(14, 17, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(0, 255, 136)
MainStroke.Thickness = 1.5

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 32)
Header.BackgroundColor3 = Color3.fromRGB(20, 25, 29)
Header.BorderSizePixel = 0
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -65, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "EMOTE HUB // AUTO-FETCH"
Title.TextColor3 = Color3.fromRGB(0, 255, 136)
Title.Font = Enum.Font.Code
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local HideBtn = Instance.new("TextButton")
HideBtn.Size = UDim2.new(0, 24, 0, 22)
HideBtn.Position = UDim2.new(1, -56, 0, 5)
HideBtn.BackgroundColor3 = Color3.fromRGB(32, 38, 44)
HideBtn.Text = "-"
HideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
HideBtn.Font = Enum.Font.Code
HideBtn.TextSize = 14
HideBtn.Parent = Header
Instance.new("UICorner", HideBtn).CornerRadius = UDim.new(0, 5)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 22)
CloseBtn.Position = UDim2.new(1, -28, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.Code
CloseBtn.TextSize = 12
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

-- Floating Pill saat di-hide
local TogglePill = Instance.new("TextButton")
TogglePill.Size = UDim2.new(0, 88, 0, 26)
TogglePill.Position = UDim2.new(0, 12, 0.52, 0)
TogglePill.BackgroundColor3 = Color3.fromRGB(14, 17, 20)
TogglePill.Text = "EMOTES"
TogglePill.TextColor3 = Color3.fromRGB(0, 255, 136)
TogglePill.Font = Enum.Font.Code
TogglePill.TextSize = 12
TogglePill.Visible = false
TogglePill.Active = true
TogglePill.Draggable = true
TogglePill.Parent = ScreenGui
Instance.new("UICorner", TogglePill).CornerRadius = UDim.new(0, 6)
local PillStroke = Instance.new("UIStroke", TogglePill)
PillStroke.Color = Color3.fromRGB(0, 255, 136)
PillStroke.Thickness = 1.2

-- Search Bar
local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -16, 0, 28)
SearchBox.Position = UDim2.new(0, 8, 0, 38)
SearchBox.BackgroundColor3 = Color3.fromRGB(22, 27, 32)
SearchBox.PlaceholderText = "Cari emote (otomatis dari katalog)..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(110, 120, 130)
SearchBox.Text = ""
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.Font = Enum.Font.Code
SearchBox.TextSize = 12
SearchBox.ClearTextOnFocus = false
SearchBox.Parent = MainFrame
Instance.new("UICorner", SearchBox).CornerRadius = UDim2.new(0, 6)

-- Speed & Stop Controls
local ControlRow = Instance.new("Frame")
ControlRow.Size = UDim2.new(1, -16, 0, 28)
ControlRow.Position = UDim2.new(0, 8, 0, 72)
ControlRow.BackgroundTransparency = 1
ControlRow.Parent = MainFrame

local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Size = UDim2.new(0.48, 0, 1, 0)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(24, 30, 36)
SpeedBtn.Text = "Speed: 1.0x"
SpeedBtn.TextColor3 = Color3.fromRGB(0, 255, 136)
SpeedBtn.Font = Enum.Font.Code
SpeedBtn.TextSize = 12
SpeedBtn.Parent = ControlRow
Instance.new("UICorner", SpeedBtn).CornerRadius = UDim.new(0, 5)

local StopBtn = Instance.new("TextButton")
StopBtn.Size = UDim2.new(0.48, 0, 1, 0)
StopBtn.Position = UDim2.new(0.52, 0, 0, 0)
StopBtn.BackgroundColor3 = Color3.fromRGB(160, 40, 50)
StopBtn.Text = "STOP EMOTE"
StopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StopBtn.Font = Enum.Font.Code
StopBtn.TextSize = 12
StopBtn.Parent = ControlRow
Instance.new("UICorner", StopBtn).CornerRadius = UDim.new(0, 5)

-- Status Label
local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, -16, 0, 18)
StatusLbl.Position = UDim2.new(0, 8, 0, 103)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "Mengambil daftar emote dari Roblox Catalog..."
StatusLbl.TextColor3 = Color3.fromRGB(160, 175, 190)
StatusLbl.Font = Enum.Font.Code
StatusLbl.TextSize = 11
StatusLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusLbl.Parent = MainFrame

-- List Emote (ScrollingFrame)
local EmoteScroll = Instance.new("ScrollingFrame")
EmoteScroll.Size = UDim2.new(1, -16, 1, -132)
EmoteScroll.Position = UDim2.new(0, 8, 0, 124)
EmoteScroll.BackgroundColor3 = Color3.fromRGB(10, 12, 14)
EmoteScroll.BorderSizePixel = 0
EmoteScroll.ScrollBarThickness = 4
EmoteScroll.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 136)
EmoteScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
EmoteScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
EmoteScroll.Parent = MainFrame
Instance.new("UICorner", EmoteScroll).CornerRadius = UDim.new(0, 6)

local GridLayout = Instance.new("UIGridLayout", EmoteScroll)
GridLayout.CellSize = UDim2.new(0.48, 0, 0, 32)
GridLayout.CellPadding = UDim2.new(0.03, 0, 0, 6)
GridLayout.SortOrder = Enum.SortOrder.LayoutOrder

local Pad = Instance.new("UIPadding", EmoteScroll)
Pad.PaddingTop = UDim.new(0, 6)
Pad.PaddingLeft = UDim.new(0, 6)
Pad.PaddingRight = UDim.new(0, 6)
Pad.PaddingBottom = UDim.new(0, 6)

-- ============================================================
-- 2. SISTEM PEMUTAR EMOTE FE (100% REPLICATED KE SERVER)
-- ============================================================
local CurrentTrack = nil
local SpeedLevels = {0.5, 1.0, 1.5, 2.0, 4.0}
local SpeedIdx = 2
local CurrentSpeed = 1.0

local function StopEmote()
    if CurrentTrack then
        pcall(function()
            CurrentTrack:Stop()
            CurrentTrack:Destroy()
        end)
        CurrentTrack = nil
    end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
            if track.Name == "MythicFEEmote" then
                track:Stop()
            end
        end
    end
end

local function PlayEmoteAsset(assetId, emoteName)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then
        StatusLbl.Text = "[ERR] Karakter belum siap!"
        return
    end

    StopEmote()

    -- Metode 1: Gunakan HumanoidDescription:PlayEmote (Bawaan resmi R15 FE)
    local desc = hum:FindFirstChildOfClass("HumanoidDescription")
    if desc and hum.RigType == Enum.HumanoidRigType.R15 then
        local ok = pcall(function()
            desc:AddEmote(emoteName, tonumber(assetId))
            hum:PlayEmote(emoteName)
        end)
        if ok then
            task.wait(0.1)
            for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
                if track.Priority == Enum.AnimationPriority.Action or track.Length > 0 then
                    CurrentTrack = track
                    track:AdjustSpeed(CurrentSpeed)
                end
            end
            StatusLbl.Text = "Playing (FE): " .. emoteName
            return
        end
    end

    -- Metode 2: Fallback LoadAnimation langsung (Universal)
    local anim = Instance.new("Animation")
    anim.Name = "MythicFEEmote"
    anim.AnimationId = "rbxassetid://" .. tostring(assetId)

    local animator = hum:FindFirstChildOfClass("Animator") or hum
    local ok, track = pcall(function()
        return animator:LoadAnimation(anim)
    end)

    if ok and track then
        track.Name = "MythicFEEmote"
        track.Priority = Enum.AnimationPriority.Action
        track.Looped = true
        track:Play()
        track:AdjustSpeed(CurrentSpeed)
        CurrentTrack = track
        StatusLbl.Text = "Playing: " .. emoteName
    else
        StatusLbl.Text = "[INFO] Emote ini khusus R15 / tidak didukung map."
    end
end

-- Berhenti otomatis saat karakter mulai berjalan (seperti emote asli Roblox)
RunService.Heartbeat:Connect(function()
    if CurrentTrack and CurrentTrack.IsPlaying then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.MoveDirection.Magnitude > 0.1 then
            StopEmote()
            StatusLbl.Text = "Emote berhenti (karakter bergerak)."
        end
    end
end)

-- ============================================================
-- 3. AUTO-FETCH DAFTAR EMOTE DARI ROBLOX CATALOG API
-- ============================================================
local EmoteButtons = {}

local function CreateEmoteButton(name, id)
    local btn = Instance.new("TextButton")
    btn.Name = name:lower()
    btn.BackgroundColor3 = Color3.fromRGB(22, 28, 33)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(220, 235, 225)
    btn.Font = Enum.Font.Code
    btn.TextSize = 11
    btn.TextTruncate = Enum.TextTruncate.AtEnd
    btn.Parent = EmoteScroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    local st = Instance.new("UIStroke", btn)
    st.Color = Color3.fromRGB(0, 130, 75)

    btn.MouseButton1Click:Connect(function()
        PlayEmoteAsset(id, name)
    end)
    table.insert(EmoteButtons, btn)
end

local function FetchCatalogEmotes()
    local totalLoaded = 0
    local cursor = ""

    -- Ambil 3 halaman (hingga ~90 emote populer langsung dari server katalog Roblox)
    for page = 1, 3 do
        local url = "https://catalog.roblox.com/v1/search/items/details?Category=12&Subcategory=39&Limit=30&SortType=2"
        if cursor ~= "" then
            url = url .. "&Cursor=" .. cursor
        end

        local ok, raw = pcall(function()
            return game:HttpGet(url)
        end)

        if ok and raw then
            local decOk, data = pcall(function()
                return HttpService:JSONDecode(raw)
            end)
            if decOk and data and data.data then
                for _, item in ipairs(data.data) do
                    if item.id and item.name then
                        CreateEmoteButton(item.name, item.id)
                        totalLoaded += 1
                    end
                end
                cursor = data.nextPageCursor or ""
                if cursor == "" then break end
            else
                break
            end
        else
            break
        end
    end

    if totalLoaded > 0 then
        StatusLbl.Text = "Siap! " .. totalLoaded .. " emote dimuat otomatis."
    else
        -- Fallback daftar bawaan jika API katalog diblokir jaringan
        local fallback = {
            {"Stadium", 3360686498}, {"Tilt", 3360689775}, {"Salute", 3360689775},
            {"Godlike", 3823158750}, {"Dorky Dance", 4212455378}, {"Floss Dance", 5917459365},
            {"Take The L", 3333499508}, {"Griddy / Stride", 10714347256}
        }
        for _, em in ipairs(fallback) do
            CreateEmoteButton(em[1], em[2])
        end
        StatusLbl.Text = "Mode Offline: " .. #fallback .. " emote dimuat."
    end
end

-- ============================================================
-- 4. EVENT UI (SEARCH, SPEED, HIDE/CLOSE)
-- ============================================================
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = SearchBox.Text:lower()
    for _, btn in ipairs(EmoteButtons) do
        btn.Visible = (q == "" or btn.Name:find(q, 1, true) ~= nil)
    end
end)

SpeedBtn.MouseButton1Click:Connect(function()
    SpeedIdx = (SpeedIdx % #SpeedLevels) + 1
    CurrentSpeed = SpeedLevels[SpeedIdx]
    SpeedBtn.Text = string.format("Speed: %.1fx", CurrentSpeed)
    if CurrentTrack then
        CurrentTrack:AdjustSpeed(CurrentSpeed)
    end
end)

StopBtn.MouseButton1Click:Connect(function()
    StopEmote()
    StatusLbl.Text = "Emote dihentikan."
end)

HideBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    TogglePill.Visible = true
end)

TogglePill.MouseButton1Click:Connect(function()
    TogglePill.Visible = false
    MainFrame.Visible = true
end)

CloseBtn.MouseButton1Click:Connect(function()
    StopEmote()
    ScreenGui:Destroy()
end)

task.spawn(FetchCatalogEmotes)
