-- TAKIS TELEPORT — UI demo only
-- For a Roblox Studio project you own.
-- This demo checks a local key and displays ACTIVE status.
-- It does NOT teleport players or bypass anti-cheat systems.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local KEY = "TAKIS_0692"

local gui = Instance.new("ScreenGui")
gui.Name = "TakisTeleportDemo"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 150)
frame.Position = UDim2.new(0.5, -135, 0, 24)
frame.BackgroundColor3 = Color3.fromRGB(12, 17, 27)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(55, 85, 125)
stroke.Thickness = 1
stroke.Parent = frame

local function label(text, size, position, color)
    local item = Instance.new("TextLabel")
    item.BackgroundTransparency = 1
    item.Size = size
    item.Position = position
    item.Font = Enum.Font.Gotham
    item.Text = text
    item.TextColor3 = color or Color3.fromRGB(235, 241, 250)
    item.TextSize = 13
    item.Parent = frame
    return item
end

label("TAKIS TELEPORT", UDim2.new(1, -24, 0, 28), UDim2.fromOffset(12, 8),
    Color3.fromRGB(115, 180, 255)).Font = Enum.Font.GothamBold

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -24, 0, 34)
keyBox.Position = UDim2.fromOffset(12, 43)
keyBox.BackgroundColor3 = Color3.fromRGB(25, 34, 49)
keyBox.BorderSizePixel = 0
keyBox.PlaceholderText = "Enter license key"
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.PlaceholderColor3 = Color3.fromRGB(145, 155, 170)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 13
keyBox.ClearTextOnFocus = false
keyBox.Parent = frame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 6)

local activate = Instance.new("TextButton")
activate.Size = UDim2.new(1, -24, 0, 32)
activate.Position = UDim2.fromOffset(12, 85)
activate.BackgroundColor3 = Color3.fromRGB(40, 105, 190)
activate.BorderSizePixel = 0
activate.Text = "ACTIVATE"
activate.TextColor3 = Color3.fromRGB(255, 255, 255)
activate.Font = Enum.Font.GothamBold
activate.TextSize = 12
activate.Parent = frame
Instance.new("UICorner", activate).CornerRadius = UDim.new(0, 6)

local status = label("STATUS: LOCKED", UDim2.new(1, -24, 0, 20),
    UDim2.fromOffset(12, 122), Color3.fromRGB(255, 190, 95))
status.TextXAlignment = Enum.TextXAlignment.Left

activate.MouseButton1Click:Connect(function()
    if keyBox.Text == KEY then
        status.Text = "STATUS: ACTIVE"
        status.TextColor3 = Color3.fromRGB(80, 220, 145)
        activate.Text = "ACTIVATED"
        activate.AutoButtonColor = false
        activate.BackgroundColor3 = Color3.fromRGB(35, 115, 80)
    else
        status.Text = "STATUS: INVALID KEY"
        status.TextColor3 = Color3.fromRGB(255, 105, 105)
    end
end)
