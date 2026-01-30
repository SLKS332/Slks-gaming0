-- SLKS GAMING MENU | ESP + FLY | MOBILE
-- Made by SLKS

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local cam = workspace.CurrentCamera

-- ================= GUI =================
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "SLKS_Menu"
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 220, 0, 180)
main.Position = UDim2.new(0, 20, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(25,25,25)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,35)
title.Text = "SLKS GAMING"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(40,40,40)

local function btn(text, y)
	local b = Instance.new("TextButton", main)
	b.Size = UDim2.new(0.9,0,0,40)
	b.Position = UDim2.new(0.05,0,0,y)
	b.Text = text
	b.TextScaled = true
	b.BackgroundColor3 = Color3.fromRGB(60,60,60)
	b.TextColor3 = Color3.new(1,1,1)
	b.BorderSizePixel = 0
	return b
end

local espBtn = btn("ESP : OFF", 45)
local flyBtn = btn("FLY : OFF", 95)

-- ================= ESP =================
local espOn = false
local espCache = {}

local function addESP(plr)
	if plr == player then return end
	local function charAdded(char)
		local head = char:WaitForChild("Head",5)
		if not head then return end

		local bill = Instance.new("BillboardGui", head)
		bill.Size = UDim2.new(0,100,0,40)
		bill.AlwaysOnTop = true
		bill.Name = "SLKS_ESP"

		local txt = Instance.new("TextLabel", bill)
		txt.Size = UDim2.new(1,0,1,0)
		txt.BackgroundTransparency = 1
		txt.Text = plr.Name
		txt.TextColor3 = Color3.new(1,0,0)
		txt.TextScaled = true

		espCache[plr] = bill
	end

	if plr.Character then charAdded(plr.Character) end
	plr.CharacterAdded:Connect(charAdded)
end

local function clearESP()
	for _,v in pairs(espCache) do
		if v then v:Destroy() end
	end
	espCache = {}
end

espBtn.MouseButton1Click:Connect(function()
	espOn = not espOn
	espBtn.Text = espOn and "ESP : ON" or "ESP : OFF"
	clearESP()
	if espOn then
		for _,p in pairs(Players:GetPlayers()) do
			addESP(p)
		end
	end
end)

-- ================= FLY =================
local flying = false
local bv, bg

local function startFly()
	local char = player.Character
	if not char then return end
	local hrp = char:WaitForChild("HumanoidRootPart")

	bv = Instance.new("BodyVelocity", hrp)
	bv.MaxForce = Vector3.new(9e9,9e9,9e9)

	bg = Instance.new("BodyGyro", hrp)
	bg.MaxTorque = Vector3.new(9e9,9e9,9e9)

	flying = true
end

local function stopFly()
	if bv then bv:Destroy() end
	if bg then bg:Destroy() end
	flying = false
end

flyBtn.MouseButton1Click:Connect(function()
	if flying then
		stopFly()
		flyBtn.Text = "FLY : OFF"
	else
		startFly()
		flyBtn.Text = "FLY : ON"
	end
end)

RunService.RenderStepped:Connect(function()
	if flying and bv and bg then
		bv.Velocity = cam.CFrame.LookVector * 60
		bg.CFrame = cam.CFrame
	end
end)
