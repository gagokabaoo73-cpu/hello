-- Visual-only example
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local UIListLayout = Instance.new("UIListLayout")

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

Frame.Size = UDim2.new(0, 150, 0, 250)
Frame.Position = UDim2.new(0, 10, 0.5, -125)
Frame.Parent = ScreenGui

UIListLayout.Parent = Frame

local multipliers = {10,20,30,50,100,250}

for _,mult in ipairs(multipliers) do
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,0,0,35)
    Button.Text = mult .. "x"
    Button.Parent = Frame

    Button.MouseButton1Click:Connect(function()
        print("Visual multiplier selected:", mult)

        -- Example:
        -- Find your crop UI label and multiply its displayed value.
        -- This does NOT change the actual crop weight.
    end)
end
