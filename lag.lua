-- Blox Fruits Ultra FPS Boost & Maximum Fix Lag Script
-- By kudou

local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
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

-- Khung giao diện ngang (Horizontal Bar) - Giữ nguyên thiết kế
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

-- Hàm dọn dẹp 1 đối tượng siêu mạnh
local function StripObject(v, level)
    pcall(function()
        if level >= 25 then
            if v:IsA("BasePart") then
                v.CastShadow = false
            end
        end

        if level >= 50 then
            if v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
                if v:IsA("Part") or v:IsA("WedgePart") or v:IsA("CornerWedgePart") then
                    v.TopSurface = Enum.SurfaceType.Smooth
                    v.BottomSurface = Enum.SurfaceType.Smooth
                    v.LeftSurface = Enum.SurfaceType.Smooth
                    v.RightSurface = Enum.SurfaceType.Smooth
                    v.FrontSurface = Enum.SurfaceType.Smooth
                    v.BackSurface = Enum.SurfaceType.Smooth
                end
            elseif v:IsA("PostEffect") or v:IsA("Atmosphere") or v:IsA("Sky") or v:IsA("Clouds") then
                v:Destroy()
            end
        end

        if level >= 75 then
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
                v:Destroy()
            elseif v:IsA("Explosion") then
                v.BlastPressure = 0
                v.BlastRadius = 0
                v.Visible = false
            elseif v:IsA("PointLight") or v:IsA("SpotLight") or v:IsA("SurfaceLight") then
                v.Enabled = false
                v:Destroy()
            end
        end

        if level >= 100 then
            if v:IsA("Decal") or v:IsA("Texture") or v:IsA("SurfaceAppearance") or v:IsA("WrapLayer") or v:IsA("WrapTarget") then
                v:Destroy()
            elseif v:IsA("SpecialMesh") then
                v.TextureId = ""
            elseif v:IsA("MeshPart") then
                v.TextureID = ""
                v.RenderFidelity = Enum.RenderFidelity.Performance
            elseif v:IsA("Clothing") or v:IsA("ShirtGraphic") then
                v:Destroy()
            elseif v:IsA("BillboardGui") or v:IsA("SurfaceGui") then
                -- Giữ lại các UI quan trọng của nhân vật/NPC nếu cần, xóa hiệu ứng nổi nặng
                if v.Name ~= "HealthBar" and v.Name ~= "NameTag" then
                    v.Enabled = false
                end
            elseif v:IsA("Sound") and level >= 100 then
                -- Không xóa âm thanh cốt lõi, chỉ giảm các âm thanh môi trường nặng
                if v.Name:lower():find("ambience") or v.Name:lower():find("wind") or v.Name:lower():find("water") then
                    v.Volume = 0
                end
            end
        end
    end)
end

-- Hàm xử lý giảm lag theo mức độ
local function ApplyFixLag(level)
    pcall(function()
        if level >= 25 then
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            Lighting.FogStart = 9e9
            Lighting.Brightness = 1
            if sethiddenproperty then
                sethiddenproperty(Lighting, "Technology", Enum.Technology.Compatibility)
            end
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            if Terrain then
                Terrain.WaterWaveSize = 0
                Terrain.WaterWaveSpeed = 0
                Terrain.WaterReflectance = 0
                Terrain.WaterTransparency = 1
                Terrain.Decoration = false
            end
        end

        if level >= 50 then
            for _, v in ipairs(Lighting:GetChildren()) do
                StripObject(v, level)
            end
        end

        if level >= 100 then
            if setfpscap then
                setfpscap(240)
            end
        end
    end)

    -- Quét toàn bộ Workspace theo từng cụm nhỏ để không bị treo máy lúc mới bấm
    task.spawn(function()
        local descendants = Workspace:GetDescendants()
        for i = 1, #descendants do
            StripObject(descendants[i], level)
            if i % 800 == 0 then
                task.wait()
            end
        end
    end)

    -- Mức 75% & 100%: Tự động dọn liên tục các hiệu ứng/chiêu thức mới xuất hiện khi đánh nhau/farm
    if level >= 75 then
        Workspace.DescendantAdded:Connect(function(v)
            task.defer(function()
                StripObject(v, level)
            end)
        end)

        -- Vòng lặp quét định kỳ dọn rác hiệu ứng sót lại (mỗi 4 giây ở mức 100%, 8 giây ở mức 75%)
        task.spawn(function()
            local interval = (level >= 100) and 4 or 8
            while task.wait(interval) do
                for _, v in ipairs(Workspace:GetChildren()) do
                    if v.Name == "Effects" or v.Name == "Debris" or v.Name == "Trash" then
                        pcall(function()
                            v:ClearAllChildren()
                        end)
                    end
                end
            end
        end)
    end

    -- Xóa hoàn toàn giao diện sau khi chọn
    ScreenGui:Destroy()
end

-- Danh sách các nút và màu sắc tương ứng - Giữ nguyên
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
