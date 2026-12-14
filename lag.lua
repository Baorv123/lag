-- Blox Fruits FPS Boost & Fix Lag Script + Dynamic Island Bar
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
-- THANH DYNAMIC ISLAND (TRÊN GIỮA, CỐ ĐỊNH)
-- ==========================================
local IslandFrame = Instance.new("Frame")
IslandFrame.Name = "DynamicIsland"
IslandFrame.Size = UDim2.new(0, 310, 0, 34)
IslandFrame.Position = UDim2.new(0.5, -155, 0, 10)
IslandFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
IslandFrame.BackgroundTransparency = 0.08
IslandFrame.BorderSizePixel = 0
IslandFrame.Active = false
IslandFrame.Draggable = false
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

local IslandGradient = Instance.new("UIGradient")
IslandGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 22, 30)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 10, 14)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 22, 30))
})
IslandGradient.Parent = IslandFrame

-- Vạch phân cách nhẹ ở giữa Dynamic Island
local Divider = Instance.new("Frame")
Divider.Name = "Divider"
Divider.Size = UDim2.new(0, 1, 0, 14)
Divider.Position = UDim2.new(0.5, 0, 0.5, -7)
Divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Divider.BackgroundTransparency = 0.78
Divider.BorderSizePixel = 0
Divider.ZIndex = 21
Divider.Parent = IslandFrame

-- Nhãn Tên tài khoản (bên trái)
local NameLabel = Instance.new("TextLabel")
NameLabel.Name = "AccountName"
NameLabel.Size = UDim2.new(0.5, -12, 1, 0)
NameLabel.Position = UDim2.new(0, 8, 0, 0)
NameLabel.BackgroundTransparency = 1
NameLabel.Text = LocalPlayer and LocalPlayer.Name or "Player"
NameLabel.TextColor3 = Color3.fromRGB(235, 242, 250)
NameLabel.Font = Enum.Font.GothamSemibold
NameLabel.TextSize = 12
NameLabel.TextTruncate = Enum.TextTruncate.AtEnd
NameLabel.TextXAlignment = Enum.TextXAlignment.Center
NameLabel.ZIndex = 21
NameLabel.Parent = IslandFrame

-- Nhãn Thời gian Giờ:Phút (bên phải, bỏ giây)
local TimeLabel = Instance.new("TextLabel")
TimeLabel.Name = "ExactTime"
TimeLabel.Size = UDim2.new(0.5, -12, 1, 0)
TimeLabel.Position = UDim2.new(0.5, 4, 0, 0)
TimeLabel.BackgroundTransparency = 1
TimeLabel.Text = "00:00"
TimeLabel.TextColor3 = Color3.fromRGB(0, 215, 255)
TimeLabel.Font = Enum.Font.GothamBold
TimeLabel.TextSize = 12
TimeLabel.TextXAlignment = Enum.TextXAlignment.Center
TimeLabel.ZIndex = 21
TimeLabel.Parent = IslandFrame

-- Lấy thời gian chuẩn định dạng HH:MM
local function GetExactTimeString()
    local ok, formatted = pcall(function()
        return os.date("%H:%M", os.time())
    end)
    if ok and formatted then
        return formatted
    end
    local dt = DateTime.now():ToLocalTime()
    return string.format("%02d:%02d", dt.Hour, dt.Minute)
end

local lastMinute = ""
RunService.Heartbeat:Connect(function()
    if not ScreenGui or not ScreenGui.Parent then
        return
    end
    if LocalPlayer and NameLabel.Text ~= LocalPlayer.Name then
        NameLabel.Text = LocalPlayer.Name
    end
    local nowStr = GetExactTimeString()
    if nowStr ~= lastMinute then
        lastMinute = nowStr
        TimeLabel.Text = nowStr
    end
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

    -- Chỉ xóa menu chọn mức giảm lag, giữ nguyên thanh Dynamic Island ở trên
    if MainFrame then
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
