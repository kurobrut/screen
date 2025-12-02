local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "AdoptMeLoadingUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

-- Background
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(255, 182, 193)
bg.Parent = gui

-- Adopt Me Gradient (Pink ? Lavender ? Sky Blue)
local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 182, 193)), -- pastel pink
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 160, 255)), -- lavender
	ColorSequenceKeypoint.new(1, Color3.fromRGB(135, 206, 250)) -- sky blue
})
gradient.Rotation = 90
gradient.Parent = bg

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.1, 0)
title.Position = UDim2.new(0, 0, 0.28, 0)
title.BackgroundTransparency = 1
title.Text = "? Loading the World... ?"
title.Font = Enum.Font.FredokaOne
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Parent = bg

-- Tip label
local tip = Instance.new("TextLabel")
tip.Size = UDim2.new(1, 0, 0.06, 0)
tip.Position = UDim2.new(0, 0, 0.39, 0)
tip.BackgroundTransparency = 1
tip.Text = "Adopt Me magic is loading... ??"
tip.Font = Enum.Font.GothamBold
tip.TextScaled = true
tip.TextColor3 = Color3.fromRGB(255, 255, 255)
tip.Parent = bg

-- Adopt Me tip list
local tips = {
	"Your pets are waking up! ??",
	"Preparing your toys! ??",
	"Bringing sunshine to the map ??",
	"Brushing the unicorns ??",
	"Polishing your stroller ?",
	"Sorting your inventory ??",
	"Hatching eggs... almost ready ??",
	"Feeding the giraffes ??",
	"Loading your daily login streak ??",
	"Sparkling your house ?"
}

task.spawn(function()
	local index = 1
	while gui.Parent do
		tip.Text = tips[index]
		index = (index % #tips) + 1
		task.wait(2)
	end
end)

-- Loading Bar Background (Peach)
local barBG = Instance.new("Frame")
barBG.Size = UDim2.new(0.6, 0, 0.025, 0)
barBG.Position = UDim2.new(0.2, 0, 0.50, 0)
barBG.BackgroundColor3 = Color3.fromRGB(255, 200, 155)
barBG.BackgroundTransparency = 0.2
barBG.BorderSizePixel = 0
barBG.Parent = bg

local bgCorner = Instance.new("UICorner")
bgCorner.CornerRadius = UDim.new(0, 12)
bgCorner.Parent = barBG

-- Loading Fill (Sunny Yellow)
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 245, 110) -- soft yellow
barFill.BorderSizePixel = 0
barFill.Parent = barBG

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(0, 12)
fillCorner.Parent = barFill

-- Percentage Label
local percentLabel = Instance.new("TextLabel")
percentLabel.Size = UDim2.new(1, 0, 0.05, 0)
percentLabel.Position = UDim2.new(0, 0, 0.54, 0)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "0%"
percentLabel.Font = Enum.Font.Gotham
percentLabel.TextScaled = true
percentLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
percentLabel.Parent = bg


-- Progress Animation
task.spawn(function()
	for i = 1, 100 do
		barFill.Size = UDim2.new(i / 100, 0, 1, 0)
		percentLabel.Text = i .. "%"
		task.wait(0.07)
	end
	fadeOut()
end)
