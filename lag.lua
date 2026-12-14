-- Blox Fruits FPS Boost & Fix Lag Script + Interactive Dynamic Island
-- By kudou

local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Terrain = Workspace:FindFirstChildOfClass("Terrain")

local LocalPlayer = Players.LocalPlayer

-- Xóa GUI cũ nếu đã chạy trước đó
if CoreGui:FindFirstChild("KudouFixLag") then
    CoreGui:FindFirstChild("KudouFixLag"):Destroy()
end

-- Khởi tạo ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KudouFixLag"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = CoreGui

-- ==========================================
-- DYNAMIC ISLAND (TRÊN GIỮA, CỐ ĐỊNH, CÓ TƯƠNG TÁC)
-- ==========================================
local ISLAND_BG_COLOR = Color3.fromRGB(12, 12, 16)
local COMPACT_SIZE = UDim2.new(0, 128, 0, 32)
local EXPANDED_SIZE = UDim2.new(0, 276, 0, 36)

local IslandFrame = Instance.new("Frame")
IslandFrame.Name = "DynamicIsland"
IslandFrame.Size = COMPACT_SIZE
IslandFrame.Position = UDim2.new(0.5, -64, 0, 10)
IslandFrame.BackgroundColor3 = ISLAND_BG_COLOR
IslandFrame.BackgroundTransparency = 0.05
IslandFrame.BorderSizePixel = 0
IslandFrame.Active = false
IslandFrame.Draggable = false
IslandFrame.ClipsDescendants = true
IslandFrame.ZIndex = 20
IslandFrame.Parent = ScreenGui

local IslandCorner = Instance.new("UICorner")
IslandCorner.CornerRadius = UDim.new(1, 0)
IslandCorner.Parent = IslandFrame

local IslandStroke = Instance.new("UIStroke")
IslandStroke.Color = Color3.fromRGB(0, 200, 255)
IslandStroke.Thickness = 1.2
IslandStroke.Transparency = 0.25
IslandStroke.Parent = IslandFrame

-- Nút/vùng tương tác trong suốt trên Dynamic Island (hỗ trợ cả nhấn nhanh lẫn giữ)
local IslandButton = Instance.new("TextButton")
IslandButton.Name = "IslandHitbox"
IslandButton.Size = UDim2.new(1, 0, 1, 0)
IslandButton.BackgroundTransparency = 1
IslandButton.Text = ""
IslandButton.AutoButtonColor = false
IslandButton.ZIndex = 25
IslandButton.Parent = IslandFrame

-- Chế độ thu gọn: Hiển thị thời gian liên tục đổi màu (luôn sáng và tách biệt với nền tối)
local TimeLabel = Instance.new("TextLabel")
TimeLabel.Name = "TimeLabel"
TimeLabel.Size = UDim2.new(1, -16, 1, 0)
TimeLabel.Position = UDim2.new(0, 8, 0, 0)
TimeLabel.BackgroundTransparency = 1
TimeLabel.Text = "00:00:00"
TimeLabel.TextColor3 = Color3.fromRGB(0, 230, 255)
TimeLabel.Font = Enum.Font.GothamBold
TimeLabel.TextSize = 13
TimeLabel.TextXAlignment = Enum.TextXAlignment.Center
TimeLabel.ZIndex = 22
TimeLabel.Parent = IslandFrame

-- Chế độ mở rộng (khi nhấn hoặc giữ): Hiện tên acc + trạng thái Online
local InfoContainer = Instance.new("Frame")
InfoContainer.Name = "InfoContainer"
InfoContainer.Size = UDim2.new(1, -24, 1, 0)
InfoContainer.Position = UDim2.new(0, 12, 0, 0)
InfoContainer.BackgroundTransparency = 1
InfoContainer.Visible = false
InfoContainer.ZIndex = 22
InfoContainer.Parent = IslandFrame

local AccNameLabel = Instance.new("TextLabel")
AccNameLabel.Name = "AccNameLabel"
AccNameLabel.Size = UDim2.new(0.68, -6, 1, 0)
AccNameLabel.Position = UDim2.new(0, 0, 0, 0)
AccNameLabel.BackgroundTransparency = 1
AccNameLabel.Text = LocalPlayer and LocalPlayer.Name or "Player"
AccNameLabel.TextColor3 = Color3.fromRGB(240, 246, 255)
AccNameLabel.Font = Enum.Font.GothamBold
AccNameLabel.TextSize = 12
AccNameLabel.TextTruncate = Enum.TextTruncate.AtEnd
AccNameLabel.TextXAlignment = Enum.TextXAlignment.Left
AccNameLabel.ZIndex = 23
AccNameLabel.Parent = InfoContainer

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Name = "StatusLabel"
StatusLabel.Size = UDim2.new(0.32, 0, 1, 0)
StatusLabel.Position = UDim2.new(0.68, 0, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Online"
StatusLabel.TextColor3 = Color3.fromRGB(70, 245, 140)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextSize = 12
StatusLabel.TextXAlignment = Enum.TextXAlignment.Right
StatusLabel.ZIndex = 23
StatusLabel.Parent = InfoContainer

-- Trạng thái mở/đóng của Dynamic Island
local isExpanded = false
local isHolding = false
local expandToken = 0

local function SetIslandExpanded(expanded)
    if isExpanded == expanded then
        return
    end
    isExpanded = expanded

    local targetSize = expanded and EXPANDED_SIZE or COMPACT_SIZE
    local targetWidth = expanded and 276 or 128
    local targetPos = UDim2.new(0.5, -targetWidth / 2, 0, 10)

    if expanded then
        if LocalPlayer then
            AccNameLabel.Text = LocalPlayer.Name
        end
        TimeLabel.Visible = false
        InfoContainer.Visible = true
    else
        InfoContainer.Visible = false
        TimeLabel.Visible = true
    end

    IslandFrame.Size = targetSize
    IslandFrame.Position = targetPos
end

-- Nhấn: bật/tắt thông tin; Giữ: mở khi đang giữ và thu lại khi thả
IslandButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isHolding = true
        expandToken += 1
        local currentToken = expandToken
        SetIslandExpanded(true)

        task.delay(0.35, function()
            if currentToken == expandToken and isHolding then
                SetIslandExpanded(true)
            end
        end)
    end
end)

IslandButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if isHolding then
            isHolding = false
            task.delay(0.8, function()
                if not isHolding then
                    SetIslandExpanded(false)
                end
            end)
        end
    end
end)

-- Lấy thời gian chuẩn định dạng HH:MM:SS
local function GetExactTimeString()
    local ok, formatted = pcall(function()
        return os.date("%H:%M:%S", os.time())
    end)
    if ok and formatted then
        return formatted
    end
    local dt = DateTime.now():ToLocalTime()
    return string.format("%02d:%02d:%02d", dt.Hour, dt.Minute, dt.Second)
end

-- Đổi màu thời gian liên tục nhưng luôn giữ độ sáng cao (V >= 0.85, S >= 0.65) để không trùng nền tối
local hue = 0
RunService.RenderStepped:Connect(function(dt)
    if not ScreenGui or not ScreenGui.Parent then
        return
    end

    if LocalPlayer and AccNameLabel.Text ~= LocalPlayer.Name then
        AccNameLabel.Text = LocalPlayer.Name
    end

    TimeLabel.Text = GetExactTimeString()

    hue = (hue + dt * 0.22) % 1
    local dynamicColor = Color3.fromHSV(hue, 0.72, 0.98)
    TimeLabel.TextColor3 = dynamicColor
    IslandStroke.Color = dynamicColor
end)

-- ==========================================
-- KHUNG CHỌN MỨC GIẢM LAG (GIỮ NGUYÊN)
-- ==========================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 440, 0, 95)
MainFrame.Position = UDim2.new(0.5, -220, 0.4, -47)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 200, 255)
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

-- Tiêu đề
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 32)
Title.BackgroundTransparency = 1
Title.Text = "BLOX FRUITS FIX LAG - BY KUDOU"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame

-- Khung chứa 4 nút bấm nằm ngang
local ButtonContainer = Instance.new("Frame")
ButtonContainer.Size = UDim2.new(1, -20, 0, 48)
ButtonContainer.Position = UDim2.new(0, 10, 0, 36)
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.Parent = ButtonContainer

-- Hàm xử lý giảm lag theo mức độ
local function ApplyFixLag(level)
    -- Mức 25%: Tắt bóng đổ, giảm chất lượng nước và ánh sáng cơ bản
    if level >= 25 then
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        if Terrain then
            Terrain.WaterWaveSize = 0
            Terrain.WaterWaveSpeed = 0
            Terrain.WaterReflectance = 0
            Terrain.WaterTransparency = 0
        end
    end

    -- Mức 50%: Tắt toàn bộ hiệu ứng ánh sáng hậu kỳ (Blur, Bloom, SunRays...) & giảm vật liệu
    if level >= 50 then
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") or v:IsA("Atmosphere") or v:IsA("Sky") then
                v:Destroy()
            end
        end
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
                v.CastShadow = false
            end
        end
    end

    -- Mức 75%: Xóa toàn bộ hiệu ứng hạt (Particle, Trail, Fire, Smoke, Sparkles)
    if level >= 75 then
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
            elseif v:IsA("Explosion") then
                v.BlastPressure = 1
                v.BlastRadius = 1
            end
        end
    end

    -- Mức 100% (Tối đa): Xóa Decal, Texture, Mesh chi tiết, SurfaceAppearance và chặn hiệu ứng mới sinh ra
    if level >= 100 then
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("Decal") or v:IsA("Texture") or v:IsA("SurfaceAppearance") then
                v:Destroy()
            elseif v:IsA("SpecialMesh") then
                v.TextureId = ""
            elseif v:IsA("MeshPart") then
                v.TextureID = ""
            end
        end

        -- Tự động dọn hiệu ứng chiêu thức khi đánh nhau / farm quái
        Workspace.DescendantAdded:Connect(function(v)
            task.wait()
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v:Destroy()
            elseif v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.CastShadow = false
            end
        end)
    end

    -- Chỉ xóa menu chọn mức giảm lag, giữ lại Dynamic Island
    if MainFrame and MainFrame.Parent then
        MainFrame:Destroy()
    end
end

-- Danh sách các nút và màu sắc tương ứng
local levels = {
    {Text = "25%", Val = 25, Color = Color3.fromRGB(46, 204, 113)},
    {Text = "50%", Val = 50, Color = Color3.fromRGB(241, 196, 15)},
    {Text = "75%", Val = 75, Color = Color3.fromRGB(230, 126, 34)},
    {Text = "100%", Val = 100, Color = Color3.fromRGB(231, 76, 60)}
}

for _, info in ipairs(levels) do
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 97, 0, 42)
    Btn.BackgroundColor3 = info.Color
    Btn.Text = info.Text
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 15
    Btn.AutoButtonColor = true
    Btn.Parent = ButtonContainer

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        ApplyFixLag(info.Val)
    end)
end
