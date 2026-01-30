--// HUTAD HUB v0.1 DEMO
--// Made for learning

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local hrp

------------------------------------------------
-- LOADING UI
------------------------------------------------
local gui = Instance.new("ScreenGui", game.CoreGui)

local loadFrame = Instance.new("Frame", gui)
loadFrame.Size = UDim2.new(0,300,0,120)
loadFrame.Position = UDim2.new(0.5,-150,0.5,-60)
loadFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
loadFrame.BorderSizePixel = 0

local title = Instance.new("TextLabel", loadFrame)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "HUTAD HUB"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextScaled = true

local barBg = Instance.new("Frame", loadFrame)
barBg.Size = UDim2.new(0.9,0,0,20)
barBg.Position = UDim2.new(0.05,0,0.6,0)
barBg.BackgroundColor3 = Color3.fromRGB(40,40,40)
barBg.BorderSizePixel = 0

local bar = Instance.new("Frame", barBg)
bar.Size = UDim2.new(0,0,1,0)
bar.BackgroundColor3 = Color3.fromRGB(0,170,255)
bar.BorderSizePixel = 0

for i=1,100 do
	bar.Size = UDim2.new(i/100,0,1,0)
	task.wait(0.02)
end

loadFrame:Destroy()

------------------------------------------------
-- MAIN UI
------------------------------------------------
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,420,0,280)
main.Position = UDim2.new(0.5,-210,0.5,-140)
main.BackgroundColor3 = Color3.fromRGB(25,25,25)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

local header = Instance.new("TextLabel", main)
header.Size = UDim2.new(1,0,0,40)
header.BackgroundColor3 = Color3.fromRGB(30,30,30)
header.Text = "HUTAD HUB | v0.1 DEMO"
header.TextColor3 = Color3.new(1,1,1)
header.Font = Enum.Font.GothamBold
header.TextScaled = true

-- Minimize
local miniBtn = Instance.new("TextButton", header)
miniBtn.Size = UDim2.new(0,40,0,40)
miniBtn.Position = UDim2.new(1,-40,0,0)
miniBtn.Text = "-"
miniBtn.Font = Enum.Font.GothamBold
miniBtn.TextScaled = true

local circle = Instance.new("TextButton", gui)
circle.Size = UDim2.new(0,50,0,50)
circle.Position = UDim2.new(0,20,0.5,-25)
circle.Text = "H"
circle.Visible = false
circle.BackgroundColor3 = Color3.fromRGB(0,170,255)
circle.TextScaled = true
circle.Font = Enum.Font.GothamBold

miniBtn.MouseButton1Click:Connect(function()
	main.Visible = false
	circle.Visible = true
end)

circle.MouseButton1Click:Connect(function()
	main.Visible = true
	circle.Visible = false
end)

------------------------------------------------
-- TABS
------------------------------------------------
local tabs = Instance.new("Frame", main)
tabs.Size = UDim2.new(0,110,1,-40)
tabs.Position = UDim2.new(0,0,0,40)
tabs.BackgroundColor3 = Color3.fromRGB(30,30,30)

local pages = Instance.new("Frame", main)
pages.Size = UDim2.new(1,-110,1,-40)
pages.Position = UDim2.new(0,110,0,40)
pages.BackgroundTransparency = 1

local function newPage()
	local f = Instance.new("Frame", pages)
	f.Size = UDim2.new(1,0,1,0)
	f.Visible = false
	f.BackgroundTransparency = 1
	return f
end

local p1 = newPage()
local p2 = newPage()
local p3 = newPage()
p1.Visible = true

local function tabBtn(text, y, page)
	local b = Instance.new("TextButton", tabs)
	b.Size = UDim2.new(1,0,0,40)
	b.Position = UDim2.new(0,0,0,y)
	b.Text = text
	b.Font = Enum.Font.Gotham
	b.TextScaled = true

	b.MouseButton1Click:Connect(function()
		p1.Visible = false
		p2.Visible = false
		p3.Visible = false
		page.Visible = true
	end)
end

tabBtn("CẬP NHẬT",0,p1)
tabBtn("PLAYER",40,p2)
tabBtn("SETTING",80,p3)

------------------------------------------------
-- TAB 1: INFO
------------------------------------------------
local info = Instance.new("TextLabel", p1)
info.Size = UDim2.new(1,-20,1,-20)
info.Position = UDim2.new(0,10,0,10)
info.BackgroundTransparency = 1
info.TextWrapped = true
info.TextYAlignment = Top
info.Text = [[
HUTAD HUB v0.1 DEMO

- Fly (manual move)
- ESP Name + Studs
- Anti AFK

Demo only – dùng tự chịu ban.
]]
info.TextColor3 = Color3.new(1,1,1)
info.Font = Enum.Font.Gotham
info.TextScaled = true

------------------------------------------------
-- TAB 2: PLAYER (FLY + ESP)
------------------------------------------------
-- FLY
local fly = false
local speed = 3
local bv

local flyBtn = Instance.new("TextButton", p2)
flyBtn.Size = UDim2.new(0,150,0,35)
flyBtn.Position = UDim2.new(0,10,0,10)
flyBtn.Text = "FLY : OFF"

flyBtn.MouseButton1Click:Connect(function()
	fly = not fly
	flyBtn.Text = fly and "FLY : ON" or "FLY : OFF"

	if fly then
		hrp = player.Character and player.Character:WaitForChild("HumanoidRootPart")
		bv = Instance.new("BodyVelocity", hrp)
		bv.MaxForce = Vector3.new(1e5,1e5,1e5)
	else
		if bv then bv:Destroy() end
	end
end)

RunService.RenderStepped:Connect(function()
	if fly and bv and hrp then
		local move = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then move += workspace.CurrentCamera.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then move -= workspace.CurrentCamera.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then move -= workspace.CurrentCamera.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then move += workspace.CurrentCamera.CFrame.RightVector end
		bv.Velocity = move * (speed*10)
	end
end)

-- Speed
for i=1,10 do
	local b = Instance.new("TextButton", p2)
	b.Size = UDim2.new(0,30,0,30)
	b.Position = UDim2.new(0,10+(i-1)*35,0,55)
	b.Text = tostring(i)
	b.MouseButton1Click:Connect(function()
		speed = i
	end)
end

------------------------------------------------
-- ESP (NAME + STUDS)
------------------------------------------------
local espName = false
local espStuds = false
local espObjs = {}

local function addESP(plr)
	if plr == player then return end
	plr.CharacterAdded:Connect(function(c)
		local head = c:WaitForChild("Head")
		local bill = Instance.new("BillboardGui", head)
		bill.Size = UDim2.new(0,200,0,50)
		bill.StudsOffset = Vector3.new(0,2.5,0)
		bill.AlwaysOnTop = true

		local name = Instance.new("TextLabel", bill)
		name.Size = UDim2.new(1,0,0.5,0)
		name.BackgroundTransparency = 1
		name.TextColor3 = Color3.new(1,1,1)
		name.TextScaled = true
		name.Text = plr.Name

		local dist = Instance.new("TextLabel", bill)
		dist.Position = UDim2.new(0,0,0.5,0)
		dist.Size = UDim2.new(1,0,0.5,0)
		dist.BackgroundTransparency = 1
		dist.TextColor3 = Color3.fromRGB(200,200,200)
		dist.TextScaled = true

		espObjs[plr] = {bill,name,dist}
	end)
end

for _,p in pairs(Players:GetPlayers()) do addESP(p) end
Players.PlayerAdded:Connect(addESP)

RunService.RenderStepped:Connect(function()
	for plr,v in pairs(espObjs) do
		if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			v[2].Visible = espName
			v[3].Visible = espName and espStuds
			if espStuds then
				local d = (player.Character.HumanoidRootPart.Position - plr.Character.HumanoidRootPart.Position).Magnitude
				v[3].Text = math.floor(d).." studs"
			end
		end
	end
end)

local espBtn = Instance.new("TextButton", p2)
espBtn.Size = UDim2.new(0,150,0,35)
espBtn.Position = UDim2.new(0,10,0,95)
espBtn.Text = "ESP NAME : OFF"

espBtn.MouseButton1Click:Connect(function()
	espName = not espName
	espBtn.Text = espName and "ESP NAME : ON" or "ESP NAME : OFF"
	if not espName then espStuds = false end
end)

local studBtn = Instance.new("TextButton", p2)
studBtn.Size = UDim2.new(0,150,0,35)
studBtn.Position = UDim2.new(0,170,0,95)
studBtn.Text = "STUDS : OFF"

studBtn.MouseButton1Click:Connect(function()
	if espName then
		espStuds = not espStuds
		studBtn.Text = espStuds and "STUDS : ON" or "STUDS : OFF"
	end
end)

------------------------------------------------
-- TAB 3: SETTING
------------------------------------------------
local afk = false
local afkBtn = Instance.new("TextButton", p3)
afkBtn.Size = UDim2.new(0,180,0,40)
afkBtn.Position = UDim2.new(0,10,0,10)
afkBtn.Text = "ANTI AFK : OFF"

afkBtn.MouseButton1Click:Connect(function()
	afk = not afk
	afkBtn.Text = afk and "ANTI AFK : ON" or "ANTI AFK : OFF"
end)

player.Idled:Connect(function()
	if afk then
		VirtualUser:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
		task.wait(1)
		VirtualUser:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
	end
end)
