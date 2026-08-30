--========================================================--
--              FPS BOOSTE BY DAN MSZ                     --
--                    PREMIUM V2                           --
--========================================================--

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "FPS_BOOSTE_BY_DAN_MSZ"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

--========================================================--
--                    MAIN PANEL                          --
--========================================================--

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 270, 0, 255)
Main.Position = UDim2.new(0.5, -135, 0.18, 0)
Main.BackgroundColor3 = Color3.fromRGB(12, 14, 18)
Main.BorderSizePixel = 0
Main.Parent = Gui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Thickness = 1.5
Stroke.Color = Color3.fromRGB(70, 75, 85)
Stroke.Transparency = 0.25
Stroke.Parent = Main

--========================================================--
--                       HEADER                           --
--========================================================--

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 58)
Header.BackgroundColor3 = Color3.fromRGB(18, 21, 27)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 14)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Position = UDim2.new(0, 16, 0, 8)
Title.Size = UDim2.new(1, -32, 0, 23)
Title.BackgroundTransparency = 1
Title.Text = "FPS BOOSTE"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local SubTitle = Instance.new("TextLabel")
SubTitle.Position = UDim2.new(0, 17, 0, 31)
SubTitle.Size = UDim2.new(1, -34, 0, 17)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "BY DAN MSZ  •  PREMIUM"
SubTitle.TextColor3 = Color3.fromRGB(145,150,160)
SubTitle.TextSize = 10
SubTitle.Font = Enum.Font.GothamMedium
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = Header

--========================================================--
--                    STATUS CARD                         --
--========================================================--

local Status = Instance.new("Frame")
Status.Position = UDim2.new(0, 12, 0, 68)
Status.Size = UDim2.new(1, -24, 0, 48)
Status.BackgroundColor3 = Color3.fromRGB(20,23,29)
Status.BorderSizePixel = 0
Status.Parent = Main

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 10)
StatusCorner.Parent = Status

local StatusText = Instance.new("TextLabel")
StatusText.Position = UDim2.new(0, 12, 0, 5)
StatusText.Size = UDim2.new(0.55, 0, 0, 18)
StatusText.BackgroundTransparency = 1
StatusText.Text = "STATUS"
StatusText.TextColor3 = Color3.fromRGB(140,145,155)
StatusText.TextSize = 10
StatusText.Font = Enum.Font.GothamBold
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.Parent = Status

local StatusValue = Instance.new("TextLabel")
StatusValue.Position = UDim2.new(0, 12, 0, 21)
StatusValue.Size = UDim2.new(0.7, 0, 0, 20)
StatusValue.BackgroundTransparency = 1
StatusValue.Text = "● DESATIVADO"
StatusValue.TextColor3 = Color3.fromRGB(220,80,80)
StatusValue.TextSize = 12
StatusValue.Font = Enum.Font.GothamBold
StatusValue.TextXAlignment = Enum.TextXAlignment.Left
StatusValue.Parent = Status

local FPSLabel = Instance.new("TextLabel")
FPSLabel.Position = UDim2.new(0.62, 0, 0, 9)
FPSLabel.Size = UDim2.new(0.34, 0, 0, 30)
FPSLabel.BackgroundTransparency = 1
FPSLabel.Text = "FPS\n--"
FPSLabel.TextColor3 = Color3.fromRGB(255,255,255)
FPSLabel.TextSize = 13
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextXAlignment = Enum.TextXAlignment.Right
FPSLabel.Parent = Status

--========================================================--
--                       BUTTONS                          --
--========================================================--

local function CreateButton(text, y)

    local Button = Instance.new("TextButton")

    Button.Position = UDim2.new(0, 12, 0, y)
    Button.Size = UDim2.new(1, -24, 0, 36)

    Button.BackgroundColor3 = Color3.fromRGB(27,30,37)
    Button.BorderSizePixel = 0

    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(235,235,240)
    Button.TextSize = 12
    Button.Font = Enum.Font.GothamBold

    Button.AutoButtonColor = true
    Button.Parent = Main

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,9)
    Corner.Parent = Button

    local Stroke = Instance.new("UIStroke")
    Stroke.Thickness = 1
    Stroke.Color = Color3.fromRGB(55,60,70)
    Stroke.Transparency = 0.4
    Stroke.Parent = Button

    return Button
end

local PerformanceButton = CreateButton(
    "⚡  ATIVAR PERFORMANCE",
    124
)

local TextureButton = CreateButton(
    "◈  REDUZIR TEXTURAS",
    166
)

local ParticleButton = CreateButton(
    "✦  REMOVER PARTÍCULAS",
    208
)

--========================================================--
--                  PERFORMANCE MODE                     --
--========================================================--

local Enabled = false

local function PerformanceMode()

    Lighting.GlobalShadows = false
    Lighting.FogEnd = 100000

    for _,v in ipairs(Lighting:GetChildren()) do

        if v:IsA("BloomEffect")
        or v:IsA("BlurEffect")
        or v:IsA("ColorCorrectionEffect")
        or v:IsA("DepthOfFieldEffect")
        or v:IsA("SunRaysEffect") then

            v.Enabled = false
        end
    end

    for _,v in ipairs(Workspace:GetDescendants()) do

        if v:IsA("BasePart") then
            v.CastShadow = false
        end

        if v:IsA("ParticleEmitter")
        or v:IsA("Trail")
        or v:IsA("Beam") then

            v.Enabled = false
        end
    end
end

PerformanceButton.MouseButton1Click:Connect(function()

    Enabled = not Enabled

    if Enabled then

        PerformanceMode()

        PerformanceButton.Text = "✓  PERFORMANCE ATIVADA"
        PerformanceButton.BackgroundColor3 =
            Color3.fromRGB(27,80,55)

        StatusValue.Text = "● ATIVADO"
        StatusValue.TextColor3 =
            Color3.fromRGB(70,220,130)

    else

        PerformanceButton.Text =
            "⚡  ATIVAR PERFORMANCE"

        PerformanceButton.BackgroundColor3 =
            Color3.fromRGB(27,30,37)

        StatusValue.Text =
            "● DESATIVADO"

        StatusValue.TextColor3 =
            Color3.fromRGB(220,80,80)

    end
end)

--========================================================--
--                   REDUZIR TEXTURAS                    --
--========================================================--

TextureButton.MouseButton1Click:Connect(function()

    for _,v in ipairs(Workspace:GetDescendants()) do

        if v:IsA("Decal")
        or v:IsA("Texture") then

            v.Transparency = 1

        elseif v:IsA("MeshPart") then

            pcall(function()
                v.TextureID = ""
            end)

        end
    end

    TextureButton.Text = "✓  TEXTURAS REDUZIDAS"
    TextureButton.BackgroundColor3 =
        Color3.fromRGB(27,80,55)
end)

--========================================================--
--                  REMOVER PARTÍCULAS                   --
--========================================================--

ParticleButton.MouseButton1Click:Connect(function()

    for _,v in ipairs(Workspace:GetDescendants()) do

        if v:IsA("ParticleEmitter")
        or v:IsA("Trail")
        or v:IsA("Beam")
        or v:IsA("Smoke")
        or v:IsA("Fire")
        or v:IsA("Sparkles") then

            v.Enabled = false
        end
    end

    ParticleButton.Text = "✓  PARTÍCULAS REMOVIDAS"
    ParticleButton.BackgroundColor3 =
        Color3.fromRGB(27,80,55)
end)

--========================================================--
--                     FPS COUNTER                       --
--========================================================--

local Frames = 0
local Last = os.clock()

RunService.RenderStepped:Connect(function()

    Frames += 1

    local Now = os.clock()

    if Now - Last >= 1 then

        FPSLabel.Text =
            "FPS\n" .. tostring(Frames)

        Frames = 0
        Last = Now

    end
end)

--========================================================--
--                    DRAG MOBILE                        --
--========================================================--

local Dragging = false
local DragStart
local StartPosition

Header.InputBegan:Connect(function(Input)

    if Input.UserInputType == Enum.UserInputType.Touch
    or Input.UserInputType == Enum.UserInputType.MouseButton1 then

        Dragging = true
        DragStart = Input.Position
        StartPosition = Main.Position

        Input.Changed:Connect(function()

            if Input.UserInputState == Enum.UserInputState.End then
                Dragging = false
            end

        end)
    end
end)

Header.InputChanged:Connect(function(Input)

    if Dragging and
        (Input.UserInputType == Enum.UserInputType.Touch
        or Input.UserInputType == Enum.UserInputType.MouseMovement) then

        local Delta =
            Input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)