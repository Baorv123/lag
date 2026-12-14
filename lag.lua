-- Blox Fruits FPS Boost & Fix Lag Script
-- By kudou

local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Terrain = Workspace:FindFirstChildOfClass("Terrain")

-- Xóa GUI cũ nếu đã chạy trước đó
if CoreGui:FindFirstChild("KudouFixLag") then
    CoreGui:FindFirstChild("KudouFixLag"):Destroy()
end

-- Khởi tạo ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KudouFixLag"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- Khung giao diện ngang (Horizontal Bar)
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

    -- Xóa hoàn toàn giao diện sau khi chọn
    ScreenGui:Destroy()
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
