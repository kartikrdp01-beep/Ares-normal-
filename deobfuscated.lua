-- This file was generated at discord.gg/syncrypt

local unpack_ = unpack or table.unpack
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {
	value1 = game:GetService("HttpService")
}
local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")

t1.value2 = game:GetService("TweenService")

local UserInputService = game:GetService("UserInputService")

Players = Players.LocalPlayer
t1.value3 = ReplicatedStorage:WaitForChild("RE"):WaitForChild("1NoMoto1rVehicle1s")
t1.value4 = ReplicatedStorage:WaitForChild("RE"):WaitForChild("1Player1sCa1r")
Players = ReplicatedStorage:WaitForChild("RE")
t1.value5 = Players.WaitForChild(Players, "1RPNam1eTex1t")
t1.value6 = ReplicatedStorage:WaitForChild("RE"):WaitForChild("1RPNam1eColo1r")
t1.value7 = false
t1.value8 = false
t1.value9 = false
t1.value10 = "None"
t1.value11 = ""
t1.value12 = {}
t1.value13 = {}
t1.value14 = false
t1.value15 = "Hoverboard"
t1.value16 = false
t1.value17 = {}
t1.value18 = 0
ReplicatedStorage = Color3.fromRGB(18, 18, 18)
t1.value19 = Color3.fromRGB(24, 24, 24)
t1.value20 = Color3.fromRGB(40, 40, 40)
t1.value21 = Color3.fromRGB(0, 0, 0)
t1.value22 = Color3.fromRGB(29, 185, 84)
t1.value23 = Color3.fromRGB(255, 255, 255)
t1.value24 = Color3.fromRGB(179, 179, 179)
t1.value25 = Color3.fromRGB(50, 50, 50)
t1.value26 = "ares_music_favs.json"
pcall(function()
	local isfile_ = isfile

	if isfile_ then
		isfile_ = isfile(t1.value26)
	end

	if not isfile_ then
		return
	end

	local v9 = readfile(t1.value26)
	local v10

	if v9 then
		v10 = v9 ~= ""
	else
		v10 = v9
	end

	if not v10 then
		return
	end

	local data = t1.value1:JSONDecode(v9)

	if type(data) ~= "table" then
		return
	end

	t1.value12 = data
end)
t1.value27 = workspace.CurrentCamera.ViewportSize
t1.value28 = t1.value27.X < 600 and true or t1.value27.Y < 600
Players = t1.value28

if Players then
	Players = t1.value27.X - 10
	Players = math.min(Players, 340)
end

Players = Players or 480

local value28 = t1.value28

if value28 then
	value28 = t1.value27.Y - 10
	value28 = math.min(value28, 520)
end

local v13 = t1.value28 and 80 or 200
local value74 = Players - v13

value74 = t1.value28 and 60 or 72
t1.value29 = t1.value28 and 30 or 34

local value73 = 42

t1.value30 = t1.value28 and 30 or 34
t1.value31 = t1.value28 and 10 or 11
t1.value32 = t1.value28 and value73 and value73 or 48
t1.value33 = "https://raw.githubusercontent.com/rdpjsks/Jgdx/refs/heads/main/ares_playlist.json"
t1.value34 = {}
t1.value35 = {}
t1.value36 = {}
(function()
	local ok, result = pcall(function()
		return game:HttpGet(t1.value33)
	end)

	if ok then
		if result then
			ok = result ~= ""
		else
			ok = result
		end
	end

	if not ok then
		return false
	end

	local ok2, result2 = pcall(function()
		return t1.value1:JSONDecode(result)
	end)

	if ok2 then
		ok2 = type(result2) == "table"
	end

	if not ok2 then
		return false
	end

	local function v20(p1, p2)
		if type(p1) ~= "table" then
			return
		end

		local ipairs_ = ipairs

		for _, v in ipairs_(p1) do
			local v24 = type(v) == "table"

			if v24 then
				v24 = v[1]

				if v24 then
					v24 = v[2]
				end
			end

			if v24 then
				ipairs_ = table.insert

				local v25 = v[1]

				ipairs_(p2, { tostring(v25), tostring(v[2]) })
			end
		end
	end

	v20(result2.HindiSongs, t1.value34)
	v20(result2.BhojpuriSongs, t1.value35)
	v20(result2.PopularSongs, t1.value36)

	return true
end)()

local t2 = {}

value28 = value28 or 620

for _, v in ipairs(t1.value34) do
	table.insert(t2, v)
end

local Frame, Frame2

Frame, Frame2, value73 = ipairs(t1.value35)

while true do
	value73, v72 = Frame(Frame2, value73)

	if not value73 then
		break
	end

	table.insert(t2, v72)
end

for _, v in ipairs(t1.value36) do
	table.insert(t2, v)
end

t1.value37 = Instance.new("ScreenGui")
t1.value37.Name = "ARES_MUSIC_SPOTIFY_V8"
t1.value37.ResetOnSpawn = false
t1.value37.IgnoreGuiInset = true
t1.value37.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
t1.value37.Parent = game.CoreGui

function t1.value38(p3, p4, p5, p6, p7)
	return t1.value2:Create(p3, TweenInfo.new(p5 or 0.25, p6 or Enum.EasingStyle.Quad, p7 or Enum.EasingDirection.Out), p4)
end
function t1.value39(p8, p9)
	local value282 = t1.value28

	if value282 then
		local v34 = t1.value27.X - 20

		value282 = math.min(v34, 280)
	end

	local v35 = value282 or 320
	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(0, v35, 0, 44)
	TextLabel.Position = UDim2.new(0.5, -v35 / 2, 0, -60)
	TextLabel.BackgroundColor3 = p9 or t1.value22
	TextLabel.TextColor3 = t1.value23
	TextLabel.Text = p8
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = t1.value28 and 12 or 14
	TextLabel.TextWrapped = true
	TextLabel.ZIndex = 200
	TextLabel.Parent = t1.value37
	Instance.new("UICorner", TextLabel).CornerRadius = UDim.new(0, 8)
	t1.value38(TextLabel, {
		Position = UDim2.new(0.5, -v35 / 2, 0, 16)
	}, 0.4, Enum.EasingStyle.Back):Play()
	task.delay(2.8, function()
		t1.value38(TextLabel, {
			Position = UDim2.new(0.5, -v35 / 2, 0, -60)
		}, 0.3):Play()

		local function v37()
			TextLabel:Destroy()
		end

		task.delay(0.35, v37)
	end)
end
function t1.value40(p10, p11, p12, p13)
	local Frame3 = Instance.new("Frame", p10)

	Frame3.Size = UDim2.new(0, p11, 0, p11)
	Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	Frame3.ZIndex = p12 or 1
	Frame3.BorderSizePixel = 0
	Instance.new("UICorner", Frame3).CornerRadius = UDim.new(1, 0)
	Instance.new("UIStroke", Frame3).Color = Color3.fromRGB(60, 60, 60)

	local ImageLabel = Instance.new("ImageLabel", Frame3)

	ImageLabel.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel.BackgroundTransparency = 1
	ImageLabel.ZIndex = (p12 or 1) + 1
	ImageLabel.ScaleType = Enum.ScaleType.Crop
	ImageLabel.Image = "rbxthumb://type=Asset&id=" .. tostring(p13) .. "&w=150&h=150"
	Instance.new("UICorner", ImageLabel).CornerRadius = UDim.new(1, 0)

	return Frame3, ImageLabel
end

t1.value41 = Instance.new("Sound", SoundService)
t1.value41.Looped = true
t1.value41.Volume = 0.7

local function v40(p14, p15)
	if not p14 or p14 == "" then
		return
	end

	t1.value11 = tostring(p14)
	t1.value10 = p15 or p14
	t1.value14 = true
	t1.value15 = "Hoverboard"
	t1.value3:FireServer("SegwaySmall")
	task.wait(0.3)
	t1.value3:FireServer("PickingScooterMusicText", tostring(p14), true)
	table.insert(t1.value13, 1, { tostring(p14), t1.value10 })

	if not (#t1.value13 > 20) then
		t1.value39("▶  " .. t1.value10, t1.value22)

		return
	end

	table.remove(t1.value13)
	t1.value39("▶  " .. t1.value10, t1.value22)
end

function t1.value42()
	t1.value14 = false

	if t1.value15 == "FEMusic" then
		t1.value41:Stop()
	else
		local function v41()
			t1.value3:FireServer("PickingScooterMusicText", "0", true)
		end

		pcall(v41)

		local function v42()
			t1.value41:Stop()
		end

		pcall(v42)
	end

	t1.value39("⏸  Music Stopped", t1.value24)
end
function t1.value43()
	local function v43()
		t1.value3:FireServer("Delete NoMotorVehicle")
	end

	t1.value14 = false
	pcall(v43)

	local function v44()
		t1.value41:Stop()
	end

	pcall(v44)
	t1.value39("🗑  Vehicle Removed", Color3.fromRGB(200, 50, 50))
end
function t1.value44(p16, p17)
	if not p16 or p16 == "" then
		return
	end

	t1.value11 = tostring(p16)
	t1.value10 = p17 or p16
	t1.value14 = true
	t1.value15 = "Skateboard"
	t1.value3:FireServer("SkateBoard")
	task.wait(0.3)
	t1.value3:FireServer("PickingScooterMusicText", p16, true)
	table.insert(t1.value13, 1, { tostring(p16), t1.value10 })

	if not (#t1.value13 > 20) then
		t1.value39("▶  " .. t1.value10, Color3.fromRGB(80, 120, 220))

		return
	end

	table.remove(t1.value13)
	t1.value39("▶  " .. t1.value10, Color3.fromRGB(80, 120, 220))
end
function t1.value45(p18, p19)
	if not p18 or p18 == "" then
		return
	end

	t1.value11 = tostring(p18)
	t1.value10 = p19 or p18
	t1.value14 = true
	t1.value15 = "FEMusic"
	t1.value41.SoundId = "rbxassetid://" .. tostring(p18)
	t1.value41.Looped = true
	t1.value41:Play()
	table.insert(t1.value13, 1, { tostring(p18), t1.value10 })

	if not (#t1.value13 > 20) then
		t1.value39("▶  " .. t1.value10, Color3.fromRGB(0, 200, 120))

		return
	end

	table.remove(t1.value13)
	t1.value39("▶  " .. t1.value10, Color3.fromRGB(0, 200, 120))
end

t1.value46 = "Hoverboard"

function t1.value47(p20, p21)
	if t1.value46 == "Hoverboard" then
		v40(p20, p21)
	elseif t1.value46 == "Skateboard" then
		t1.value44(p20, p21)

		return
	else
		t1.value45(p20, p21)

		return
	end
end

t1.value48 = nil
t1.value49 = nil

function t1.value50()
	if #t1.value17 == 0 then
		return 0
	elseif t1.value8 then
		return math.random(1, #t1.value17)
	else
		local v45 = t1.value18 + 1

		if #t1.value17 < v45 then
			return t1.value9 and 1 or t1.value18
		else
			return v45
		end
	end
end
function t1.value51()
	if #t1.value17 == 0 then
		return 0
	else
		local v46 = t1.value18 - 1

		return v46 < 1 and (t1.value9 and #t1.value17 or 1) or v46
	end
end

local function v47(p22)
	if #t1.value17 == 0 then
		return
	end

	local v48 = #t1.value17
	local value18 = math.clamp(p22, 1, v48)

	t1.value18 = value18

	local v50 = t1.value17[value18]

	t1.value47(v50[1], v50[2])

	if t1.value48 then
		t1.value48()
	end

	if not t1.value49 then
		return
	end

	t1.value49.Text = v50[2]
end

t1.value52 = Instance.new("Frame", t1.value37)
t1.value52.Size = UDim2.new(0, 58, 0, 58)
t1.value52.Position = UDim2.new(1, -76, 1, -150)
t1.value52.BackgroundTransparency = 1
t1.value52.Active = true
t1.value53 = Instance.new("TextButton", t1.value52)
t1.value53.Size = UDim2.new(1, 0, 1, 0)
t1.value53.Text = ""
t1.value53.BackgroundColor3 = t1.value22
t1.value53.Active = true
Instance.new("UICorner", t1.value53).CornerRadius = UDim.new(1, 0)

local UIGradient = Instance.new("UIGradient", t1.value53)

UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 215, 96)), ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 140, 60)) })
UIGradient.Rotation = 135
UIGradient = Instance.new("TextLabel", t1.value53)
UIGradient.Size = UDim2.new(1, 0, 0.55, 0)
UIGradient.Position = UDim2.new(0, 0, 0.06, 0)
UIGradient.Text = "🎵"
UIGradient.TextScaled = true
UIGradient.BackgroundTransparency = 1
UIGradient.Font = Enum.Font.GothamBold
UIGradient = Instance.new("TextLabel", t1.value53)
UIGradient.Size = UDim2.new(1, 0, 0.38, 0)
UIGradient.Position = UDim2.new(0, 0, 0.62, 0)
UIGradient.Text = "MUSIC"
UIGradient.TextScaled = true
UIGradient.BackgroundTransparency = 1
UIGradient.Font = Enum.Font.GothamBlack
UIGradient.TextColor3 = t1.value23
task.spawn(function()
	while true do
		t1.value38(t1.value53, {
			BackgroundColor3 = Color3.fromRGB(30, 215, 96)
		}, 0.9, Enum.EasingStyle.Sine):Play()
		task.wait(0.9)
		t1.value38(t1.value53, {
			BackgroundColor3 = Color3.fromRGB(20, 160, 70)
		}, 0.9, Enum.EasingStyle.Sine):Play()
		task.wait(0.9)
	end
end)
t1.value54 = nil
t1.value55 = nil
t1.value56 = nil
t1.value53.InputBegan:Connect(function(input)
	if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
		return
	end

	t1.value54 = true
	t1.value55 = input.Position
	t1.value56 = t1.value52.Position
end)
t1.value53.InputEnded:Connect(function(input)
	if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
		return
	end

	t1.value54 = false
end)
UserInputService.InputChanged:Connect(function(input)
	local value54 = t1.value54

	if value54 then
		value54 = input.UserInputType == Enum.UserInputType.MouseMovement and true or input.UserInputType == Enum.UserInputType.Touch
	end

	if not value54 then
		return
	end

	local v53 = input.Position - t1.value55
	local X = v53.X
	local v55

	if math.abs(X) > 4 then
		v55 = true
	else
		local Y = v53.Y

		v55 = math.abs(Y) > 4
	end

	if not v55 then
		return
	end

	t1.value52.Position = UDim2.new(t1.value56.X.Scale, t1.value56.X.Offset + v53.X, t1.value56.Y.Scale, t1.value56.Y.Offset + v53.Y)
end)
t1.value57 = Instance.new("Frame", t1.value37)
t1.value57.Size = UDim2.new(0, Players, 0, value28)
t1.value57.Position = UDim2.new(0.5, -Players / 2, 0.5, -value28 / 2)
t1.value57.BackgroundColor3 = ReplicatedStorage
t1.value57.Visible = false
t1.value57.Active = true
t1.value57.Draggable = true
t1.value57.ZIndex = 10
Instance.new("UICorner", t1.value57).CornerRadius = UDim.new(0, 12)
t1.value58 = Instance.new("UIStroke", t1.value57)
t1.value58.Thickness = 1.5
t1.value58.Color = Color3.fromRGB(60, 60, 60)
t1.value59 = Instance.new("UIScale", t1.value57)
t1.value59.Scale = 0
UIGradient = Instance.new("Frame", t1.value57)
UIGradient.Size = UDim2.new(1, 0, 0, 38)
UIGradient.BackgroundColor3 = t1.value21
UIGradient.ZIndex = 20
UIGradient.BorderSizePixel = 0
Instance.new("UICorner", UIGradient).CornerRadius = UDim.new(0, 12)
Frame = Instance.new("Frame", UIGradient)
Frame.Size = UDim2.new(1, 0, 0.5, 0)
Frame.Position = UDim2.new(0, 0, 0.5, 0)
Frame.BackgroundColor3 = t1.value21
Frame.ZIndex = 19
Frame.BorderSizePixel = 0
Frame = Instance.new("TextLabel", UIGradient)
Frame.Size = UDim2.new(0, 180, 1, 0)
Frame.Position = UDim2.new(0, 12, 0, 0)
Frame.Text = "🎧 Ares Music Hub🎧"
Frame.Font = Enum.Font.GothamBlack
Frame.TextSize = t1.value28 and 14 or 16
Frame.TextColor3 = t1.value23
Frame.BackgroundTransparency = 1
Frame.TextXAlignment = Enum.TextXAlignment.Left
Frame.ZIndex = 21
Frame = Instance.new("TextButton", UIGradient)
Frame.Size = UDim2.new(0, 14, 0, 14)
Frame.Position = UDim2.new(1, -20, 0.5, -7)
Frame.Text = ""
Frame.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
Frame.ZIndex = 22
Frame.BorderSizePixel = 0
Instance.new("UICorner", Frame).CornerRadius = UDim.new(1, 0)
UIGradient = Instance.new("TextButton", UIGradient)
UIGradient.Size = UDim2.new(0, 14, 0, 14)
UIGradient.Position = UDim2.new(1, -40, 0.5, -7)
UIGradient.Text = ""
UIGradient.BackgroundColor3 = Color3.fromRGB(255, 190, 0)
UIGradient.ZIndex = 22
UIGradient.BorderSizePixel = 0
Instance.new("UICorner", UIGradient).CornerRadius = UDim.new(1, 0)
Frame2 = Instance.new("Frame", t1.value57)
Frame2.Size = UDim2.new(1, 0, 1, -38 - value74)
Frame2.Position = UDim2.new(0, 0, 0, 38)
Frame2.BackgroundTransparency = 1
Frame2.ZIndex = 11
value73 = Instance.new("Frame", Frame2)
value73.Size = UDim2.new(0, v13, 1, 0)
value73.BackgroundColor3 = t1.value21
value73.ZIndex = 12
value73.BorderSizePixel = 0
Frame2 = Instance.new("Frame", Frame2)
Frame2.Size = UDim2.new(1, -v13, 1, 0)
Frame2.Position = UDim2.new(0, v13, 0, 0)
Frame2.BackgroundColor3 = ReplicatedStorage
Frame2.ZIndex = 12
Frame2.ClipsDescendants = true
v13 = Instance.new("Frame", t1.value57)
v13.Size = UDim2.new(1, 0, 0, value74)
v13.Position = UDim2.new(0, 0, 1, -value74)
v13.BackgroundColor3 = t1.value19
v13.ZIndex = 20
v13.BorderSizePixel = 0
v13.ClipsDescendants = true
Instance.new("UICorner", v13).CornerRadius = UDim.new(0, 12)
value74 = Instance.new("Frame", v13)
value74.Size = UDim2.new(1, 0, 0.4, 0)
value74.BackgroundColor3 = t1.value19
value74.ZIndex = 19
value74.BorderSizePixel = 0
value74 = Instance.new("Frame", v13)
value74.Size = UDim2.new(1, 0, 0, 1)
value74.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
value74.ZIndex = 21
value74 = t1.value28 and 34 or 42
value28, SoundService = t1.value40(v13, value74, 22, "0")
t1.value60 = value28
t1.value61 = SoundService
t1.value60.Position = UDim2.new(0, 6, 0.5, -value74 / 2)
t1.value62 = Instance.new("UIStroke", t1.value60)
t1.value62.Thickness = 2
t1.value62.Color = t1.value22
t1.value62.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
t1.value63 = 0
RunService.Heartbeat:Connect(function(dt)
	if not t1.value14 then
		return
	end

	t1.value63 = (t1.value63 + dt * 55) % 360

	local value60 = t1.value60

	if value60 then
		value60 = t1.value60.Parent
	end

	if not value60 then
		return
	end

	t1.value60.Rotation = t1.value63
end)
value28 = t1.value28 and 52 or 90
t1.value64 = Instance.new("TextLabel", v13)
t1.value64.Size = UDim2.new(0, value28, 0, t1.value28 and 12 or 14)
t1.value64.Position = UDim2.new(0, value74 + 12, 0.5, t1.value28 and -14 or -18)
t1.value64.Text = "Not Playing"
t1.value64.Font = Enum.Font.GothamBold
t1.value64.TextSize = t1.value28 and 9 or 11
t1.value64.TextColor3 = t1.value23
t1.value64.TextXAlignment = Enum.TextXAlignment.Left
t1.value64.TextTruncate = Enum.TextTruncate.AtEnd
t1.value64.BackgroundTransparency = 1
t1.value64.ZIndex = 22
t1.value65 = Instance.new("TextLabel", v13)
t1.value65.Size = UDim2.new(0, value28, 0, 12)
t1.value65.Position = UDim2.new(0, value74 + 12, 0.5, t1.value28 and 0 or -2)
t1.value65.Text = ""
t1.value65.Font = Enum.Font.Gotham
t1.value65.TextSize = t1.value28 and 8 or 9
t1.value65.TextColor3 = t1.value24
t1.value65.TextXAlignment = Enum.TextXAlignment.Left
t1.value65.TextTruncate = Enum.TextTruncate.AtEnd
t1.value65.BackgroundTransparency = 1
t1.value65.ZIndex = 22
value74 = t1.value28 and 20 or 24
value28 = t1.value28 and 28 or 32
SoundService = t1.value28 and 3 or 4
t1.value66 = Instance.new("TextButton", v13)
t1.value66.Size = UDim2.new(0, value74, 0, value74)
t1.value66.Position = UDim2.new(0.5, -(value28 / 2 + SoundService + value74 + SoundService + value74), 0.5, -value74 / 2)
t1.value66.Text = "🔀"
t1.value66.Font = Enum.Font.GothamBold
t1.value66.TextSize = t1.value28 and 10 or 12
t1.value66.BackgroundTransparency = 1
t1.value66.TextColor3 = t1.value24
t1.value66.ZIndex = 22
ReplicatedStorage = Instance.new("TextButton", v13)
ReplicatedStorage.Size = UDim2.new(0, value74, 0, value74)
ReplicatedStorage.Position = UDim2.new(0.5, -(value28 / 2 + SoundService + value74), 0.5, -value74 / 2)
ReplicatedStorage.Text = "⏮"
ReplicatedStorage.Font = Enum.Font.GothamBold
ReplicatedStorage.TextSize = t1.value28 and 12 or 14
ReplicatedStorage.BackgroundTransparency = 1
ReplicatedStorage.TextColor3 = t1.value24
ReplicatedStorage.ZIndex = 22
t1.value67 = Instance.new("TextButton", v13)
t1.value67.Size = UDim2.new(0, value28, 0, value28)
t1.value67.Position = UDim2.new(0.5, -value28 / 2, 0.5, -value28 / 2)
t1.value67.Text = "▶"
t1.value67.Font = Enum.Font.GothamBold
t1.value67.TextSize = t1.value28 and 12 or 14
t1.value67.BackgroundColor3 = t1.value23
t1.value67.TextColor3 = Color3.new(0, 0, 0)
t1.value67.ZIndex = 22
t1.value67.BorderSizePixel = 0
Instance.new("UICorner", t1.value67).CornerRadius = UDim.new(1, 0)
Players = Instance.new("TextButton", v13)
Players.Size = UDim2.new(0, value74, 0, value74)
Players.Position = UDim2.new(0.5, value28 / 2 + SoundService, 0.5, -value74 / 2)
Players.Text = "⏭"
Players.Font = Enum.Font.GothamBold
Players.TextSize = t1.value28 and 12 or 14
Players.BackgroundTransparency = 1
Players.TextColor3 = t1.value24
Players.ZIndex = 22
t1.value68 = Instance.new("TextButton", v13)
t1.value68.Size = UDim2.new(0, value74, 0, value74)
t1.value68.Position = UDim2.new(0.5, value28 / 2 + SoundService + value74 + SoundService, 0.5, -value74 / 2)
t1.value68.Text = "🔁"
t1.value68.Font = Enum.Font.GothamBold
t1.value68.TextSize = t1.value28 and 10 or 12
t1.value68.BackgroundTransparency = 1
t1.value68.TextColor3 = t1.value24
t1.value68.ZIndex = 22
value74 = t1.value28 and 20 or 24
v13 = Instance.new("TextButton", v13)
v13.Size = UDim2.new(0, value74, 0, value74)
v13.Position = UDim2.new(1, -(value74 + 6), 0.5, -value74 / 2)
v13.Text = "X"
v13.Font = Enum.Font.GothamBold
v13.TextSize = t1.value28 and 10 or 12
v13.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
v13.TextColor3 = t1.value23
v13.ZIndex = 22
v13.BorderSizePixel = 0
Instance.new("UICorner", v13).CornerRadius = UDim.new(1, 0)

function t1.value48()
	if t1.value14 then
		t1.value64.Text = t1.value10

		local text = t1.value15 == "Hoverboard" and "🛵 Hover" or false or (t1.value15 == "Skateboard" and "🛹 Skate" or false or "🎵 FE")

		t1.value65.Text = text
		t1.value64.TextColor3 = t1.value22
		t1.value67.Text = "⏸"
		t1.value62.Color = t1.value22

		if t1.value11 == "" then
			for _, v in pairs(t1.value12) do
				if v[1] == t1.value11 then
					return
				end
			end

			return
		end

		t1.value61.Image = "rbxthumb://type=Asset&id=" .. t1.value11 .. "&w=150&h=150"
	else
		t1.value64.Text = t1.value10 == "None" and "Not Playing" or false or t1.value10
		t1.value65.Text = ""
		t1.value64.TextColor3 = t1.value23
		t1.value67.Text = "▶"
	end

	for _, v in pairs(t1.value12) do
		if v[1] == t1.value11 then
			return
		end
	end
end

t1.value67.MouseButton1Click:Connect(function()
	if t1.value15 == "FEMusic" then
		if t1.value41.IsPlaying then
			t1.value41:Pause()
			t1.value14 = false
			t1.value39("⏸  Paused", t1.value24)
		else
			t1.value41:Resume()
			t1.value14 = true
			t1.value39("▶  Resumed", t1.value22)
		end

		t1.value48()

		return
	end

	if t1.value14 then
		t1.value42()
		t1.value48()

		return
	end

	if t1.value11 == "" then
		return
	end

	t1.value3:FireServer("PickingScooterMusicText", t1.value11, true)
	t1.value14 = true
	t1.value39("▶  Resumed", t1.value22)
	t1.value48()
end)
Players.MouseButton1Click:Connect(function()
	local v63 = t1.value50()
	local v64

	if v63 > 0 then
		v64 = v63 ~= t1.value18
	else
		v64 = false
	end

	if v64 then
		v47(v63)
	else
		t1.value39("No next song", t1.value24)
	end
end)
ReplicatedStorage.MouseButton1Click:Connect(function()
	local v65 = t1.value51()

	if v65 > 0 then
		v47(v65)
	else
		t1.value39("No previous song", t1.value24)
	end
end)
v13.MouseButton1Click:Connect(function()
	t1.value43()
	t1.value48()
end)
t1.value66.MouseButton1Click:Connect(function()
	t1.value8 = not t1.value8
	t1.value66.TextColor3 = t1.value8 and t1.value22 or t1.value24

	local value39 = t1.value39
	local value8 = t1.value8
	local v68 = "🔀 Shuffle " .. (value8 and "ON" or value8 or "OFF")
	local value82 = t1.value8

	if not value82 then
		value39(v68, value82 or t1.value24)

		return
	end

	value82 = t1.value22
	value39(v68, value82 or t1.value24)
end)
t1.value68.MouseButton1Click:Connect(function()
	t1.value9 = not t1.value9

	local value68 = t1.value68
	local value9 = t1.value9

	if not value9 then
		value68.TextColor3 = value9 or t1.value24
		t1.value39("🔁 Repeat " .. t1.value9 and "ON" or "OFF", t1.value9 and Color3.fromRGB(150, 80, 255) or t1.value24)

		return
	end

	value9 = t1.value22
	value68.TextColor3 = value9 or t1.value24
	t1.value39("🔁 Repeat " .. t1.value9 and "ON" or "OFF", t1.value9 and Color3.fromRGB(150, 80, 255) or t1.value24)
end)
t1.value69 = {}
t1.value70 = {}
t1.value71 = 1
value74 = t1.value28 and 36 or 40
v13 = Instance.new("TextLabel", value73)
v13.Size = UDim2.new(1, -10, 0, 18)
v13.Position = UDim2.new(0, t1.value28 and 8 or 12, 0, 8)
v13.Text = "MENU"
v13.Font = Enum.Font.GothamBlack
v13.TextSize = t1.value28 and 8 or 9
v13.TextColor3 = t1.value24
v13.BackgroundTransparency = 1
v13.TextXAlignment = Enum.TextXAlignment.Left
v13.ZIndex = 13
v13, value28, SoundService = ipairs({
	{
		label = "Player",
		icon = "🎛"
	},
	{
		label = "Library",
		icon = "📋"
	},
	{
		label = "Search",
		icon = "🔍"
	},
	{
		label = "FE Local",
		icon = "📻"
	},
	{
		label = "Liked",
		icon = "♡"
	},
	{
		label = "History",
		icon = "🕐"
	}
})
ReplicatedStorage = 30

while true do
	SoundService, Players = v13(value28, SoundService)

	if not SoundService then
		break
	end

	v132 = Instance.new("TextButton", value73)
	v132.Size = UDim2.new(1, -8, 0, value74 - 4)
	v132.Position = UDim2.new(0, 4, 0, ReplicatedStorage + (SoundService - 1) * value74)
	v132.BackgroundTransparency = 1
	v132.Text = ""
	v132.ZIndex = 13
	v132.Active = true
	v132.AutoButtonColor = false
	Instance.new("UICorner", v132).CornerRadius = UDim.new(0, 6)
	v131 = Instance.new("TextLabel", v132)
	v131.Size = UDim2.new(0, t1.value28 and 28 or 32, 1, 0)
	v131.Text = Players.icon
	v131.Font = Enum.Font.GothamBold
	v131.TextSize = t1.value28 and 14 or 16
	v131.BackgroundTransparency = 1
	v131.TextColor3 = t1.value24
	v131.ZIndex = 14

	if t1.value28 then
		v125 = nil
	else
		v125 = Instance.new("TextLabel", v132)
		v125.Size = UDim2.new(1, -34, 1, 0)
		v125.Position = UDim2.new(0, 34, 0, 0)
		v125.Text = Players.label
		v125.Font = Enum.Font.GothamBold
		v125.TextSize = 13
		v125.BackgroundTransparency = 1
		v125.TextColor3 = t1.value24
		v125.TextXAlignment = Enum.TextXAlignment.Left
		v125.ZIndex = 14
	end

	Players = Instance.new("Frame", v132)
	Players.Size = UDim2.new(0, 3, 0.6, 0)
	Players.Position = UDim2.new(0, 0, 0.2, 0)
	Players.BackgroundColor3 = t1.value22
	Players.Visible = false
	Players.ZIndex = 14
	Players.BorderSizePixel = 0
	Instance.new("UICorner", Players).CornerRadius = UDim.new(1, 0)
	t1.value69[SoundService] = {
		btn = v132,
		iconLbl = v131,
		textLbl = v125,
		activeBar = Players
	}
end

for i = 1, 6 do
	value73 = Instance.new("Frame", Frame2)
	value73.Size = UDim2.new(1, 0, 1, 0)
	value73.BackgroundTransparency = 1
	value73.Visible = false
	value73.ZIndex = 13
	t1.value70[i] = value73
end

function t1.value72(p23)
	t1.value71 = p23

	local v73, v74, v75 = ipairs(t1.value70)
	local _ = p23

	while true do
		local v77

		v75, v77 = v73(v74, v75)

		if not v75 then
			break
		end

		v77.Visible = v75 == p23
	end

	for i, v in ipairs(t1.value69) do
		local visible = i == p23

		v.activeBar.Visible = visible
		v.btn.BackgroundTransparency = visible and 0.7 or 1

		local btn = v.btn
		local s1 = "BackgroundColor3"
		local value25

		if visible then
			value25 = t1.value25
		else
			value25 = visible
		end

		btn[s1] = value25 or t1.value21

		local iconLbl = v.iconLbl
		local s2 = "TextColor3"
		local value23

		if visible then
			value23 = t1.value23
		else
			value23 = visible
		end

		iconLbl[s2] = value23 or t1.value24

		if v.textLbl then
			local textLbl = v.textLbl
			local s3 = "TextColor3"

			if visible then
				visible = t1.value23
			end

			textLbl[s3] = visible or t1.value24
		end
	end
end

for i, v in ipairs(t1.value69) do
	v.btn.MouseButton1Click:Connect(function()
		t1.value72(i)
	end)
	v.btn.MouseEnter:Connect(function()
		if i == t1.value71 then
			return
		end

		v.btn.BackgroundTransparency = 0.85
		v.btn.BackgroundColor3 = t1.value25
	end)
	v.btn.MouseLeave:Connect(function()
		if i == t1.value71 then
			return
		end

		v.btn.BackgroundTransparency = 1
	end)
end

local function createTextButton(p24, p25, p26, p27, p28, p29)
	local TextButton = Instance.new("TextButton", p24)

	TextButton.Size = UDim2.new(1, 0, 0, p27 or t1.value29)
	TextButton.Position = UDim2.new(0, 0, 0, p26)
	TextButton.Text = p25
	TextButton.Font = Enum.Font.GothamBold
	TextButton.TextSize = t1.value28 and 12 or 13
	TextButton.BackgroundColor3 = p28 or t1.value22
	TextButton.TextColor3 = p29 or Color3.new(0, 0, 0)
	TextButton.ZIndex = p24.ZIndex + 1
	TextButton.BorderSizePixel = 0
	Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 20)

	local value22 = p28 or t1.value22

	TextButton.MouseEnter:Connect(function()
		t1.value38(TextButton, {
			BackgroundColor3 = value22:Lerp(t1.value23, 0.15)
		}, 0.15):Play()
	end)
	TextButton.MouseLeave:Connect(function()
		local t3 = {
			BackgroundColor3 = value22
		}

		t1.value38(TextButton, t3, 0.15):Play()
	end)

	return TextButton
end
local function createTextBox(p30, p31, p32, p33)
	local TextBox = Instance.new("TextBox", p30)

	TextBox.Size = UDim2.new(1, 0, 0, p33 or t1.value30)
	TextBox.Position = UDim2.new(0, 0, 0, p32)
	TextBox.PlaceholderText = p31
	TextBox.Font = Enum.Font.Gotham
	TextBox.TextSize = t1.value28 and 12 or 13
	TextBox.BackgroundColor3 = t1.value20
	TextBox.TextColor3 = t1.value23
	TextBox.PlaceholderColor3 = t1.value24
	TextBox.ClearTextOnFocus = false
	TextBox.ZIndex = p30.ZIndex + 1
	TextBox.BorderSizePixel = 0
	Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 20)
	Instance.new("UIPadding", TextBox).PaddingLeft = UDim.new(0, 14)

	return TextBox
end

local ScrollingFrame = t1.value70[1]

ScrollingFrame = Instance.new("ScrollingFrame", ScrollingFrame)
ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ScrollBarThickness = t1.value28 and 3 or 4
ScrollingFrame.ScrollBarImageColor3 = t1.value22
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollingFrame.ZIndex = 14
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame = Instance.new("Frame", ScrollingFrame)
ScrollingFrame.Size = UDim2.new(1, -16, 0, 400)
ScrollingFrame.Position = UDim2.new(0, 8, 0, 0)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ZIndex = 14
Frame2 = t1.value28 and 80 or 96
value73, value74 = t1.value40(ScrollingFrame, Frame2, 15, "0")
t1.value73 = value73
t1.value74 = value74
t1.value73.Position = UDim2.new(0.5, -Frame2 / 2, 0, 14)
Instance.new("UIStroke", t1.value73).Color = t1.value22
t1.value75 = 0
RunService.Heartbeat:Connect(function(dt)
	if not t1.value14 then
		return
	end

	t1.value75 = (t1.value75 + dt * 50) % 360
	t1.value73.Rotation = t1.value75
end)
Frame2 = 14 + Frame2 + 10
t1.value49 = Instance.new("TextLabel", ScrollingFrame)
t1.value49.Size = UDim2.new(1, 0, 0, t1.value28 and 14 or 18)
t1.value49.Position = UDim2.new(0, 0, 0, Frame2)
t1.value49.Text = "Not Playing"
t1.value49.Font = Enum.Font.GothamBold
t1.value49.TextSize = t1.value28 and 12 or 14
t1.value49.TextColor3 = t1.value22
t1.value49.BackgroundTransparency = 1
t1.value49.TextXAlignment = Enum.TextXAlignment.Center
t1.value49.TextTruncate = Enum.TextTruncate.AtEnd
t1.value49.ZIndex = 15
Frame2 = Frame2 + (t1.value28 and 18 or 24)
t1.value76 = Instance.new("TextLabel", ScrollingFrame)
t1.value76.Size = UDim2.new(1, 0, 0, t1.value28 and 12 or 14)
t1.value76.Position = UDim2.new(0, 0, 0, Frame2)
t1.value76.Text = ""
t1.value76.Font = Enum.Font.Gotham
t1.value76.TextSize = t1.value28 and 9 or 10
t1.value76.TextColor3 = t1.value24
t1.value76.BackgroundTransparency = 1
t1.value76.TextXAlignment = Enum.TextXAlignment.Center
t1.value76.ZIndex = 15
Frame2 = Frame2 + (t1.value28 and 14 or 16)
;(function(p34, p35, p36, p37, p38)
	local TextLabel = Instance.new("TextLabel", p34)

	TextLabel.Size = UDim2.new(1, 0, 0, 18)
	TextLabel.Position = UDim2.new(0, 0, 0, p36)
	TextLabel.Text = p35
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = p37 or t1.value31
	TextLabel.TextColor3 = p38 or t1.value24
	TextLabel.BackgroundTransparency = 1
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.ZIndex = p34.ZIndex + 1

	return TextLabel
end)(ScrollingFrame, "  Music ID", Frame2, t1.value31, t1.value24)
Frame2 = Frame2 + 18
t1.value77 = createTextBox(ScrollingFrame, "Enter Music ID here...", Frame2, t1.value30)
Frame2 = Frame2 + t1.value30 + 8
value73 = Instance.new("TextButton", ScrollingFrame)
value73.Size = UDim2.new(0.47, 0, 0, t1.value29)
value73.Position = UDim2.new(0, 0, 0, Frame2)
value73.Text = "🛹 Skateboard"
value73.Font = Enum.Font.GothamBold
value73.TextSize = t1.value28 and 11 or 12
value73.BackgroundColor3 = Color3.fromRGB(40, 90, 200)
value73.TextColor3 = t1.value23
value73.ZIndex = 15
value73.BorderSizePixel = 0
Instance.new("UICorner", value73).CornerRadius = UDim.new(0, 20)
value74 = Instance.new("TextButton", ScrollingFrame)
value74.Size = UDim2.new(0.47, 0, 0, t1.value29)
value74.Position = UDim2.new(0.53, 0, 0, Frame2)
value74.Text = "🛵 Hoverboard"
value74.Font = Enum.Font.GothamBold
value74.TextSize = t1.value28 and 11 or 12
value74.BackgroundColor3 = t1.value22
value74.TextColor3 = Color3.new(0, 0, 0)
value74.ZIndex = 15
value74.BorderSizePixel = 0
Instance.new("UICorner", value74).CornerRadius = UDim.new(0, 20)
Frame2 = Frame2 + t1.value29 + 6
v13 = createTextButton(ScrollingFrame, "⏹  Stop Music", Frame2, t1.value29, Color3.fromRGB(180, 30, 30), t1.value23)
Frame2 = Frame2 + t1.value29 + 10
t1.value78 = Instance.new("TextButton", ScrollingFrame)
t1.value78.Size = UDim2.new(0.47, 0, 0, t1.value29 - 4)
t1.value78.Position = UDim2.new(0, 0, 0, Frame2)
t1.value78.Text = "🔀 Shuffle: OFF"
t1.value78.Font = Enum.Font.GothamBold
t1.value78.TextSize = t1.value28 and 10 or 11
t1.value78.BackgroundColor3 = t1.value20
t1.value78.TextColor3 = t1.value24
t1.value78.ZIndex = 15
t1.value78.BorderSizePixel = 0
Instance.new("UICorner", t1.value78).CornerRadius = UDim.new(0, 16)
t1.value79 = Instance.new("TextButton", ScrollingFrame)
t1.value79.Size = UDim2.new(0.47, 0, 0, t1.value29 - 4)
t1.value79.Position = UDim2.new(0.53, 0, 0, Frame2)
t1.value79.Text = "🔁 Repeat: OFF"
t1.value79.Font = Enum.Font.GothamBold
t1.value79.TextSize = t1.value28 and 10 or 11
t1.value79.BackgroundColor3 = t1.value20
t1.value79.TextColor3 = t1.value24
t1.value79.ZIndex = 15
t1.value79.BorderSizePixel = 0
Instance.new("UICorner", t1.value79).CornerRadius = UDim.new(0, 16)
Frame2 = Frame2 + t1.value29 + 6
value28 = Instance.new("Frame", ScrollingFrame)
value28.Size = UDim2.new(1, 0, 0, 30)
value28.Position = UDim2.new(0, 0, 0, Frame2)
value28.BackgroundTransparency = 1
value28.ZIndex = 15
RunService = Instance.new("TextLabel", value28)
RunService.Size = UDim2.new(0.65, 0, 1, 0)
RunService.Text = "  RGB Color Mode"
RunService.Font = Enum.Font.GothamBold
RunService.TextSize = t1.value28 and 11 or 12
RunService.TextColor3 = t1.value24
RunService.BackgroundTransparency = 1
RunService.TextXAlignment = Enum.TextXAlignment.Left
RunService.ZIndex = 15
t1.value80 = Instance.new("Frame", value28)
t1.value80.Size = UDim2.new(0, 44, 0, 22)
t1.value80.Position = UDim2.new(1, -46, 0.5, -11)
t1.value80.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
t1.value80.ZIndex = 15
Instance.new("UICorner", t1.value80).CornerRadius = UDim.new(1, 0)
t1.value81 = Instance.new("Frame", t1.value80)
t1.value81.Size = UDim2.new(0, 18, 0, 18)
t1.value81.Position = UDim2.new(0, 2, 0.5, -9)
t1.value81.BackgroundColor3 = t1.value24
t1.value81.ZIndex = 16
Instance.new("UICorner", t1.value81).CornerRadius = UDim.new(1, 0)

local function v99(p39)
	t1.value7 = p39

	if p39 then
		t1.value38(t1.value80, {
			BackgroundColor3 = t1.value22
		}, 0.2):Play()
		t1.value38(t1.value81, {
			Position = UDim2.new(0, 24, 0.5, -9),
			BackgroundColor3 = t1.value23
		}, 0.2):Play()
	else
		t1.value38(t1.value80, {
			BackgroundColor3 = Color3.fromRGB(60, 60, 60)
		}, 0.2):Play()
		t1.value38(t1.value81, {
			Position = UDim2.new(0, 2, 0.5, -9),
			BackgroundColor3 = t1.value24
		}, 0.2):Play()
	end
end

t1.value80.InputBegan:Connect(function(input)
	if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
		return
	end

	v99(not t1.value7)
end)
Frame2 = Frame2 + 38
value28 = createTextButton(ScrollingFrame, "♡  Add to Liked Songs", Frame2, t1.value29, Color3.fromRGB(70, 70, 70), t1.value23)
Frame2 = Frame2 + t1.value29 + 10
ScrollingFrame.Size = UDim2.new(1, -16, 0, Frame2 + 10)

function t1.value82()
	local value16 = t1.value16

	if not value16 then
		if value16 then
			t1.value76.Text = "ID: " .. t1.value11
		else
			t1.value76.Text = ""
		end

		return
	end

	value16 = t1.value11 ~= ""

	if value16 then
		t1.value76.Text = "ID: " .. t1.value11
	else
		t1.value76.Text = ""
	end
end

value73.MouseButton1Click:Connect(function()
	local Text = t1.value77.Text

	if not tonumber(Text) then
		t1.value39("Invalid Music ID!", Color3.fromRGB(220, 60, 60))

		return
	end

	t1.value44(t1.value77.Text, "Manual Play")
	t1.value49.Text = t1.value10

	if t1.value11 == "" then
		t1.value48()
		t1.value82()

		return
	end

	t1.value74.Image = "rbxthumb://type=Asset&id=" .. t1.value11 .. "&w=150&h=150"
	t1.value48()
	t1.value82()
end)
value74.MouseButton1Click:Connect(function()
	if t1.value77.Text == "" then
		t1.value39("Enter a Music ID first!", Color3.fromRGB(220, 60, 60))

		return
	end

	v40(t1.value77.Text, "Manual Play")
	t1.value49.Text = t1.value10

	if t1.value11 == "" then
		t1.value48()
		t1.value82()

		return
	end

	t1.value74.Image = "rbxthumb://type=Asset&id=" .. t1.value11 .. "&w=150&h=150"
	t1.value48()
	t1.value82()
end)
v13.MouseButton1Click:Connect(function()
	t1.value42()
	t1.value48()
end)
t1.value78.MouseButton1Click:Connect(function()
	t1.value8 = not t1.value8
	t1.value78.Text = "🔀 Shuffle: " .. (t1.value8 and "ON" or "OFF")
	t1.value78.BackgroundColor3 = t1.value8 and t1.value22 or t1.value20

	local value78 = t1.value78
	local value8 = t1.value8

	if value8 then
		value8 = Color3.new(0, 0, 0)
	end

	value78.TextColor3 = value8 or t1.value24
	t1.value66.TextColor3 = t1.value8 and t1.value22 or t1.value24

	local value39 = t1.value39
	local v105 = "🔀 Shuffle " .. (t1.value8 and "ON" or "OFF")
	local value82 = t1.value8

	if not value82 then
		value39(v105, value82 or t1.value24)

		return
	end

	value82 = t1.value22
	value39(v105, value82 or t1.value24)
end)
t1.value79.MouseButton1Click:Connect(function()
	t1.value9 = not t1.value9
	t1.value79.Text = "🔁 Repeat: " .. (t1.value9 and "ON" or "OFF")

	local value79 = t1.value79
	local value9 = t1.value9

	if value9 then
		value9 = t1.value22
	end

	value79.BackgroundColor3 = value9 or t1.value20

	local value792 = t1.value79
	local value92 = t1.value9

	if not value92 then
		value792.TextColor3 = value92 or t1.value24
		t1.value68.TextColor3 = t1.value9 and t1.value22 or t1.value24
		v154 = t1.value39
		v155 = t1.value9
		v154("🔁 Repeat " .. (v155 and "ON" or v155 or "OFF"), t1.value9 and Color3.fromRGB(150, 80, 255) or t1.value24)

		return
	end

	value92 = Color3.new(0, 0, 0)
	value792.TextColor3 = value92 or t1.value24
	t1.value68.TextColor3 = t1.value9 and t1.value22 or t1.value24

	local value39 = t1.value39
	local value93 = t1.value9

	value39("🔁 Repeat " .. (value93 and "ON" or value93 or "OFF"), t1.value9 and Color3.fromRGB(150, 80, 255) or t1.value24)
end)
value28.MouseButton1Click:Connect(function()
	local Text = t1.value77.Text

	if Text == "" then
		return
	end

	for _, v in pairs(t1.value12) do
		if v[1] == Text then
			t1.value39("Already in Liked Songs!", Color3.fromRGB(200, 100, 0))

			return
		end
	end

	local insert = table.insert
	local value12 = t1.value12
	local v118

	if t1.value10 == "None" then
		v118 = false
	else
		v118 = t1.value10
	end

	insert(value12, { Text, v118 or Text })

	local function v119()
		writefile(t1.value26, t1.value1:JSONEncode(t1.value12))
	end

	pcall(v119)
	t1.value39("♥ Liked:  " .. t1.value10, t1.value22)
end)
ScrollingFrame = t1.value70[2]
Frame2 = Instance.new("Frame", ScrollingFrame)
Frame2.Size = UDim2.new(1, 0, 0, t1.value28 and 34 or 38)
Frame2.BackgroundColor3 = t1.value19
Frame2.ZIndex = 14
Frame2.BorderSizePixel = 0
value73 = t1.value28
value73 = value73 and 70 or value73 or 88
t1.value83 = Instance.new("TextButton", Frame2)
t1.value83.Size = UDim2.new(0, value73, 1, -8)
t1.value83.Position = UDim2.new(0, 4, 0, 4)
t1.value83.Text = "🛵 Hover"
t1.value83.Font = Enum.Font.GothamBold
t1.value83.TextSize = t1.value28 and 10 or 11
t1.value83.BackgroundColor3 = t1.value22
t1.value83.TextColor3 = Color3.new(0, 0, 0)
t1.value83.ZIndex = 15
t1.value83.BorderSizePixel = 0
Instance.new("UICorner", t1.value83).CornerRadius = UDim.new(0, 14)
t1.value84 = Instance.new("TextButton", Frame2)
t1.value84.Size = UDim2.new(0, value73, 1, -8)
t1.value84.Position = UDim2.new(0, value73 + 8, 0, 4)
t1.value84.Text = "🛹 Skate"
t1.value84.Font = Enum.Font.GothamBold
value74 = 10
t1.value84.TextSize = t1.value28 and value74 and value74 or 11
t1.value84.BackgroundColor3 = t1.value20
t1.value84.TextColor3 = t1.value24
t1.value84.ZIndex = 15
t1.value84.BorderSizePixel = 0
Instance.new("UICorner", t1.value84).CornerRadius = UDim.new(0, 14)
t1.value85 = Instance.new("TextButton", Frame2)
t1.value85.Size = UDim2.new(0, value73 + 10, 1, -8)
t1.value85.Position = UDim2.new(0, value73 * 2 + 12, 0, 4)
t1.value85.Text = "🎵 FE Local"
t1.value85.Font = Enum.Font.GothamBold
t1.value85.TextSize = t1.value28 and 10 or 11
t1.value85.BackgroundColor3 = t1.value20
t1.value85.TextColor3 = t1.value24
t1.value85.ZIndex = 15
t1.value85.BorderSizePixel = 0
Instance.new("UICorner", t1.value85).CornerRadius = UDim.new(0, 14)

local function v120(p40)
	local t4 = {
		Hoverboard = {
			btn = t1.value83,
			col = t1.value22,
			txt = Color3.new(0, 0, 0)
		},
		Skateboard = {
			btn = t1.value84,
			col = Color3.fromRGB(40, 90, 200),
			txt = t1.value23
		},
		FEMusic = {
			btn = t1.value85,
			col = Color3.fromRGB(0, 170, 100),
			txt = t1.value23
		}
	}
	local v122, v123, v124 = pairs(t4)

	while true do
		local v126

		v124, v126 = v122(v123, v124)

		if not v124 then
			break
		end

		v126.btn.BackgroundColor3 = t1.value20
		v126.btn.TextColor3 = t1.value24
	end

	local v127 = t4[p40]

	if not v127 then
		return
	end

	v127.btn.BackgroundColor3 = v127.col
	v127.btn.TextColor3 = v127.txt
end

t1.value83.MouseButton1Click:Connect(function()
	v120("Hoverboard")
end)
t1.value84.MouseButton1Click:Connect(function()
	v120("Skateboard")
end)
t1.value85.MouseButton1Click:Connect(function()
	v120("FEMusic")
end)
Frame2 = 32
Frame2 = t1.value28 and Frame2 and Frame2 or 36
t1.value86 = Instance.new("ScrollingFrame", ScrollingFrame)
t1.value86.Size = UDim2.new(1, 0, 0, Frame2)
t1.value86.Position = UDim2.new(0, 0, 0, t1.value28 and 34 or 38)
t1.value86.BackgroundTransparency = 1
t1.value86.ScrollBarThickness = 0
t1.value86.AutomaticCanvasSize = Enum.AutomaticSize.X
t1.value86.CanvasSize = UDim2.new(0, 0, 0, 0)
t1.value86.ScrollingDirection = Enum.ScrollingDirection.X
t1.value86.ZIndex = 14
value73 = Instance.new("UIListLayout", t1.value86)
value73.FillDirection = Enum.FillDirection.Horizontal
value73.SortOrder = Enum.SortOrder.LayoutOrder
value73.Padding = UDim.new(0, 6)
Instance.new("UIPadding", t1.value86).PaddingLeft = UDim.new(0, 6)
Frame2 = (t1.value28 and 34 or 38) + Frame2 + 4
t1.value87 = Instance.new("ScrollingFrame", ScrollingFrame)
t1.value87.Size = UDim2.new(1, 0, 1, -Frame2)
t1.value87.Position = UDim2.new(0, 0, 0, Frame2)
ScrollingFrame = 3
t1.value87.BackgroundTransparency = 1
t1.value87.ScrollBarThickness = t1.value28 and ScrollingFrame and ScrollingFrame or 4
t1.value87.ScrollBarImageColor3 = t1.value22
t1.value87.AutomaticCanvasSize = Enum.AutomaticSize.Y
t1.value87.CanvasSize = UDim2.new(0, 0, 0, 0)
t1.value87.ZIndex = 14
t1.value87.BorderSizePixel = 0
ScrollingFrame = Instance.new("UIListLayout", t1.value87)
ScrollingFrame.SortOrder = Enum.SortOrder.LayoutOrder
ScrollingFrame.Padding = UDim.new(0, 2)
Instance.new("UIPadding", t1.value87).PaddingLeft = UDim.new(0, 4)
t1.value88 = {
	{
		name = "All",
		songs = t2,
		color = Color3.fromRGB(80, 80, 80)
	},
	{
		name = "Hindi",
		songs = t1.value34,
		color = Color3.fromRGB(220, 80, 80)
	},
	{
		name = "Bhojpuri",
		songs = t1.value35,
		color = Color3.fromRGB(200, 140, 30)
	},
	{
		name = "Popular",
		songs = t1.value36,
		color = Color3.fromRGB(80, 130, 220)
	}
}
t1.value89 = nil
t1.value90 = nil

function t1.value90(p41)
	local v128, v129, v130 = pairs(t1.value12)

	while true do
		local v133

		v130, v133 = v128(v129, v130)

		if not v130 then
			break
		end

		if v133[1] == p41 then
			return true
		end
	end

	return false
end
function t1.value91(p42, p43, _, _)
	local Instance_ = Instance
	local value32 = t1.value32
	local Frame3 = Instance_.new("Frame", t1.value87)

	Frame3.Size = UDim2.new(1, -8, 0, value32)
	Frame3.BackgroundColor3 = t1.value19
	Frame3.ZIndex = 15
	Frame3.BorderSizePixel = 0
	Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 6)

	local v134 = t1.value40(Frame3, value32 - 10, 16, p42)

	v134.Position = UDim2.new(0, 5, 0.5, -(value32 - 10) / 2)

	local TextLabel = Instance.new("TextLabel", Frame3)

	TextLabel.Size = UDim2.new(1, -(value32 + 56), 1, 0)
	TextLabel.Position = UDim2.new(0, value32 + 6, 0, 0)
	TextLabel.Text = p43
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = t1.value28 and 11 or 12
	TextLabel.TextColor3 = t1.value23
	TextLabel.BackgroundTransparency = 1
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
	TextLabel.ZIndex = 16

	local TextButton = Instance.new("TextButton", Frame3)

	TextButton.Size = UDim2.new(0, t1.value28 and 24 or 28, 0, t1.value28 and 24 or 28)

	local uDim2New = UDim2.new
	local v139 = t1.value28 and -12 or -14

	TextButton.Position = uDim2New(1, t1.value28 and -58 or -64, 0.5, v139)
	TextButton.Text = t1.value90(p42) and "♥" or "♡"
	TextButton.Font = Enum.Font.GothamBold
	TextButton.TextSize = t1.value28 and 14 or 16
	TextButton.BackgroundTransparency = 1

	local value22 = t1.value90(p42)

	if value22 then
		value22 = t1.value22
	end

	TextButton.TextColor3 = value22 or t1.value24
	TextButton.ZIndex = 18
	TextButton.ClipsDescendants = false
	TextButton.MouseButton1Click:Connect(function()
		if not t1.value90(p42) then
			local value12 = t1.value12
			local t5 = { p42, p43 }

			table.insert(value12, t5)

			local function v143()
				writefile(t1.value26, t1.value1:JSONEncode(t1.value12))
			end

			pcall(v143)
			TextButton.Text = "♥"
			TextButton.TextColor3 = t1.value22
			t1.value39("♥ Liked:  " .. p43, t1.value22)

			return
		end

		for i, v in ipairs(t1.value12) do
			if v[1] == p42 then
				table.remove(t1.value12, i)

				break
			end
		end

		local function v146()
			writefile(t1.value26, t1.value1:JSONEncode(t1.value12))
		end

		pcall(v146)
		TextButton.Text = "♡"
		TextButton.TextColor3 = t1.value24
		t1.value39("Removed from Liked Songs", Color3.fromRGB(180, 80, 80))
	end)

	local TextButton2 = Instance.new("TextButton", Frame3)

	TextButton2.Size = UDim2.new(0, t1.value28 and 26 or 30, 0, t1.value28 and 26 or 30)

	local uDim2New2 = UDim2.new
	local v149 = t1.value28 and -13

	TextButton2.Position = uDim2New2(1, t1.value28 and -30 or -34, 0.5, v149 or -15)
	TextButton2.Text = "▶"
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.TextSize = t1.value28 and 10 or 11
	TextButton2.BackgroundColor3 = t1.value22
	TextButton2.TextColor3 = Color3.new(0, 0, 0)
	TextButton2.ZIndex = 18
	TextButton2.BorderSizePixel = 0
	Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(1, 0)

	local function v150()
		t1.value10 = p43
		t1.value77.Text = ""
		t1.value47(p42, p43)

		if t1.value11 ~= "" then
			t1.value74.Image = "rbxthumb://type=Asset&id=" .. t1.value11 .. "&w=150&h=150"
		end

		t1.value49.Text = p43
		t1.value48()
		t1.value82()

		if not t1.value89 then
			t1.value89 = Frame3
			t1.value38(Frame3, {
				BackgroundColor3 = Color3.fromRGB(35, 55, 35)
			}, 0.2):Play()

			return
		end

		local function v151()
			t1.value38(t1.value89, {
				BackgroundColor3 = t1.value19
			}, 0.2):Play()
		end

		pcall(v151)
		t1.value89 = Frame3
		t1.value38(Frame3, {
			BackgroundColor3 = Color3.fromRGB(35, 55, 35)
		}, 0.2):Play()
	end

	TextButton2.MouseButton1Click:Connect(v150)
	Frame3.MouseEnter:Connect(function()
		if Frame3 == t1.value89 then
			return
		end

		t1.value38(Frame3, {
			BackgroundColor3 = t1.value25
		}, 0.12):Play()
	end)
	Frame3.MouseLeave:Connect(function()
		if Frame3 == t1.value89 then
			return
		end

		t1.value38(Frame3, {
			BackgroundColor3 = t1.value19
		}, 0.12):Play()
	end)

	return Frame3
end
function t1.value92(p44, p45)
	local Frame3 = Instance.new("Frame", t1.value87)

	Frame3.Size = UDim2.new(1, -8, 0, t1.value28 and 24 or 28)
	Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	Frame3.ZIndex = 15
	Frame3.BorderSizePixel = 0
	Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 6)

	local Frame4 = Instance.new("Frame", Frame3)

	Frame4.Size = UDim2.new(0, 3, 0.7, 0)
	Frame4.Position = UDim2.new(0, 0, 0.15, 0)
	Frame4.BackgroundColor3 = p45
	Frame4.ZIndex = 16
	Frame4.BorderSizePixel = 0
	Instance.new("UICorner", Frame4).CornerRadius = UDim.new(1, 0)

	local TextLabel = Instance.new("TextLabel", Frame3)

	TextLabel.Size = UDim2.new(1, -12, 1, 0)
	TextLabel.Position = UDim2.new(0, 10, 0, 0)
	TextLabel.Text = p44
	TextLabel.Font = Enum.Font.GothamBlack
	TextLabel.TextSize = t1.value28 and 11 or 12
	TextLabel.TextColor3 = p45
	TextLabel.BackgroundTransparency = 1
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.ZIndex = 16
end
function t1.value93()
	local pairs_ = pairs
	local value87 = t1.value87

	for _, child in pairs_(value87.GetChildren(value87)) do
		local v159 = not child:IsA("UIListLayout")

		if v159 then
			v159 = not child:IsA("UIPadding")
		end

		if v159 then
			child:Destroy()
		end
	end
end
function t1.value94(p46)
	t1.value93()

	local value17 = {}

	local function v161(p47)
		local v162, v163, v164 = pairs(p47)
		local t6 = {}
		local t7 = {}

		while true do
			local v167

			v164, v167 = v162(v163, v164)

			if not v164 then
				break
			end

			if t1.value90(v167[1]) then
				table.insert(t6, v167)
			else
				table.insert(t7, v167)
			end
		end

		local v168, v169, v170 = ipairs(t6)

		while true do
			local v171

			v170, v171 = v168(v169, v170)

			if not v170 then
				break
			end

			local v172 = value17

			table.insert(v172, v171)
		end

		for _, v in ipairs(t7) do
			local v175 = value17

			table.insert(v175, v)
		end
	end

	if p46.name == "All" then
		for _, v in ipairs(t1.value88) do
			if v.name ~= "All" then
				v161(v.songs)
			end
		end
	else
		v161(p46.songs)
	end

	t1.value17 = value17

	if p46.name == "All" then
		local n1 = 0

		for _, v in ipairs(t1.value88) do
			if v.name ~= "All" then
				t1.value92(v.name, v.color)

				local v181, v182, v183 = pairs(v.songs)
				local t8 = {}
				local t9 = {}

				while true do
					local v186

					v183, v186 = v181(v182, v183)

					if not v183 then
						break
					end

					if t1.value90(v186[1]) then
						table.insert(t8, v186)
					else
						table.insert(t9, v186)
					end
				end

				local v187, v188, v189 = ipairs(t8)

				while true do
					local v190

					v189, v190 = v187(v188, v189)

					if not v189 then
						break
					end

					n1 = n1 + 1
					t1.value91(v190[1], v190[2], v.color, n1)
				end

				for _, v2 in ipairs(t9) do
					n1 = n1 + 1
					t1.value91(v2[1], v2[2], v.color, n1)
				end
			end
		end
	else
		t1.value92(p46.name, p46.color)

		local t10 = {}
		local t11 = {}

		for _, song in pairs(p46.songs) do
			if t1.value90(song[1]) then
				table.insert(t10, song)
			else
				table.insert(t11, song)
			end
		end

		local v197, v198, v199 = ipairs(t10)
		local n2 = 0

		while true do
			local v201

			v199, v201 = v197(v198, v199)

			if not v199 then
				break
			end

			n2 = n2 + 1
			t1.value91(v201[1], v201[2], p46.color, n2)
		end

		for _, v in ipairs(t11) do
			n2 = n2 + 1
			t1.value91(v[1], v[2], p46.color, n2)
		end
	end
end

Frame2 = function(p48, p49, p50)
	local TextLabel = Instance.new("TextLabel", p48)

	TextLabel.Size = UDim2.new(1, 0, 0, t1.value28 and 20 or 24)
	TextLabel.Position = UDim2.new(0, 0, 0, p50)
	TextLabel.Text = p49
	TextLabel.Font = Enum.Font.GothamBlack
	TextLabel.TextSize = t1.value28 and 12 or 14
	TextLabel.TextColor3 = t1.value23
	TextLabel.BackgroundTransparency = 1
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.ZIndex = p48.ZIndex + 1

	return TextLabel
end

for i, v in ipairs(t1.value88) do
	value74 = t1.value28
	value74 = value74 and (v.name == "Bhojpuri" and 58 or 46) or value74 or (v.name == "Bhojpuri" and 70 or 58)

	local TextButton = Instance.new("TextButton", t1.value86)

	TextButton.Size = UDim2.new(0, value74, 1, -8)
	TextButton.LayoutOrder = i
	TextButton.Text = v.name
	TextButton.Font = Enum.Font.GothamBold
	TextButton.TextSize = t1.value28 and 9 or 10
	TextButton.BackgroundColor3 = i == 1 and v.color or t1.value20
	value74 = "TextColor3"

	if i == 1 then
		i = t1.value23
	else
		i = false
	end

	TextButton[value74] = i or t1.value24
	TextButton.ZIndex = 15
	TextButton.BorderSizePixel = 0
	Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 14)
	TextButton.MouseButton1Click:Connect(function()
		local pairs_ = pairs
		local value86 = t1.value86

		for _, child in pairs_(value86.GetChildren(value86)) do
			if child:IsA("TextButton") then
				child.BackgroundColor3 = t1.value20
				child.TextColor3 = t1.value24
			end
		end

		TextButton.BackgroundColor3 = v.color
		TextButton.TextColor3 = t1.value23
		t1.value94(v)
	end)
end

ScrollingFrame = t1.value88[1]
t1.value94(ScrollingFrame)
ScrollingFrame = t1.value70[3]
t1.value95 = createTextBox(ScrollingFrame, "🔍  Search songs...", 10, t1.value30)
t1.value95.Size = UDim2.new(1, -12, 0, t1.value30)
t1.value95.Position = UDim2.new(0, 6, 0, 10)
t2 = Instance.new("TextLabel", ScrollingFrame)
t2.Size = UDim2.new(1, 0, 0, 14)
t2.Position = UDim2.new(0, 0, 0, t1.value30 + 14)
t2.Text = "Results from online search"
t2.TextColor3 = t1.value24
t2.TextSize = t1.value28 and 8 or 9
t2.Font = Enum.Font.Gotham
t2.BackgroundTransparency = 1
t2.TextXAlignment = Enum.TextXAlignment.Center
t2.ZIndex = 14
t2 = createTextButton(ScrollingFrame, "Search Online", t1.value30 + 30, t1.value29, t1.value22, Color3.new(0, 0, 0))
t2.Size = UDim2.new(1, -12, 0, t1.value29)
t2.Position = UDim2.new(0, 6, 0, t1.value30 + 30)
t1.value96 = Instance.new("ScrollingFrame", ScrollingFrame)
t1.value96.Position = UDim2.new(0, 0, 0, t1.value30 + t1.value29 + 38)
t1.value96.Size = UDim2.new(1, 0, 1, -(t1.value30 + t1.value29 + 42))
t1.value96.AutomaticCanvasSize = Enum.AutomaticSize.Y
t1.value96.CanvasSize = UDim2.new(0, 0, 0, 0)
t1.value96.ScrollBarThickness = t1.value28 and 3 or 4
t1.value96.ScrollBarImageColor3 = t1.value22
t1.value96.BackgroundTransparency = 1
t1.value96.ZIndex = 14
t1.value96.BorderSizePixel = 0
Instance.new("UIListLayout", t1.value96).Padding = UDim.new(0, 4)
Instance.new("UIPadding", t1.value96).PaddingLeft = UDim.new(0, 4)

function t1.value97(p51)
	local pairs_ = pairs
	local value96 = t1.value96

	for _, child in pairs_(value96.GetChildren(value96)) do
		local v216 = not child:IsA("UIListLayout")

		if v216 then
			v216 = not child:IsA("UIPadding")
		end

		if v216 then
			child:Destroy()
		end
	end

	local TextLabel = Instance.new("TextLabel", t1.value96)

	TextLabel.Size = UDim2.new(1, 0, 0, 36)
	TextLabel.Text = "Searching..."
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = t1.value28 and 12 or 13
	TextLabel.TextColor3 = t1.value24
	TextLabel.BackgroundTransparency = 1
	TextLabel.ZIndex = 15
	task.spawn(function()
		local v218 = t1.value1:UrlEncode(p51)
		local v219 = nil

		local function v220()
			return game:HttpGet(v219)
		end

		v219 = "https://robloxsong.com/search?q=" .. v218

		local ok, result = pcall(v220)

		TextLabel:Destroy()

		if not ok then
			local TextLabel2 = Instance.new("TextLabel", t1.value96)

			TextLabel2.Size = UDim2.new(1, 0, 0, 36)
			TextLabel2.Text = "Search failed.  Enable HttpGet."
			TextLabel2.Font = Enum.Font.GothamBold
			TextLabel2.TextSize = t1.value28 and 11 or 12
			TextLabel2.TextColor3 = Color3.fromRGB(255, 80, 80)
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.ZIndex = 15

			return
		end

		local v224, v225, v226 = string.gmatch(result, "song/([0-9]+)[^>]*>(.-)<")
		local n3 = 0

		while true do
			local v228

			v226, v228 = v224(v225, v226)

			if not v226 then
				break
			end

			local text = v228:gsub("<.->", ""):gsub("&amp;", "&")

			n3 = n3 + 1

			local v230 = t1.value28 and 46 or 52
			local Frame3 = Instance.new("Frame", t1.value96)

			Frame3.Size = UDim2.new(1, -8, 0, v230)
			Frame3.BackgroundColor3 = t1.value19
			Frame3.ZIndex = 15
			Frame3.BorderSizePixel = 0
			Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 8)

			local v232 = t1.value40(Frame3, v230 - 10, 16, v226)

			v232.Position = UDim2.new(0, 5, 0.5, -(v230 - 10) / 2)

			local TextLabel2 = Instance.new("TextLabel", Frame3)

			TextLabel2.Size = UDim2.new(1, -(v230 + 68), 1, 0)
			TextLabel2.Position = UDim2.new(0, v230 + 6, 0, 0)
			TextLabel2.Text = text
			TextLabel2.Font = Enum.Font.GothamBold
			TextLabel2.TextSize = t1.value28 and 11 or 12
			TextLabel2.TextColor3 = t1.value23
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
			TextLabel2.ZIndex = 16

			local TextButton = Instance.new("TextButton", Frame3)

			TextButton.Size = UDim2.new(0, t1.value28 and 50 or 60, 0, t1.value28 and 26 or 30)

			local uDim2New = UDim2.new
			local v237 = t1.value28 and -13

			TextButton.Position = uDim2New(1, t1.value28 and -56 or -66, 0.5, v237 or -15)
			TextButton.Text = "▶ Play"
			TextButton.Font = Enum.Font.GothamBold
			TextButton.TextSize = t1.value28 and 10 or 11
			TextButton.BackgroundColor3 = t1.value22
			TextButton.TextColor3 = Color3.new(0, 0, 0)
			TextButton.ZIndex = 16
			TextButton.BorderSizePixel = 0
			Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 14)

			local function v238()
				local function v239()
					setclipboard(v226)
				end

				pcall(v239)
				t1.value10 = text
				t1.value17 = {}
				v40(v226, text)

				if t1.value11 == "" then
					t1.value49.Text = text
					t1.value48()

					return
				end

				t1.value74.Image = "rbxthumb://type=Asset&id=" .. t1.value11 .. "&w=150&h=150"
				t1.value49.Text = text
				t1.value48()
			end

			TextButton.MouseButton1Click:Connect(v238)
			Frame3.MouseEnter:Connect(function()
				t1.value38(Frame3, {
					BackgroundColor3 = t1.value25
				}, 0.12):Play()
			end)
			Frame3.MouseLeave:Connect(function()
				t1.value38(Frame3, {
					BackgroundColor3 = t1.value19
				}, 0.12):Play()
			end)
		end

		if n3 ~= 0 then
			return
		end

		local TextLabel2 = Instance.new("TextLabel", t1.value96)

		TextLabel2.Size = UDim2.new(1, 0, 0, 36)
		TextLabel2.Text = "No results for \"" .. p51 .. "\""
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextSize = t1.value28 and 11 or 13
		TextLabel2.TextColor3 = t1.value24
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.ZIndex = 15
	end)
end

t2.MouseButton1Click:Connect(function()
	if t1.value95.Text == "" then
		return
	end

	t1.value97(t1.value95.Text)
end)
t1.value95.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		enterPressed = t1.value95.Text ~= ""
	end

	if not enterPressed then
		return
	end

	t1.value97(t1.value95.Text)
end)
ScrollingFrame = t1.value70[4]
ScrollingFrame = Instance.new("ScrollingFrame", ScrollingFrame)
ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ScrollBarThickness = t1.value28 and 3 or 4
ScrollingFrame.ScrollBarImageColor3 = t1.value22
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollingFrame.ZIndex = 14
ScrollingFrame = Instance.new("Frame", ScrollingFrame)
ScrollingFrame.Size = UDim2.new(1, -12, 0, 360)
ScrollingFrame.Position = UDim2.new(0, 6, 0, 0)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ZIndex = 14
Frame2(ScrollingFrame, "FE Local Sound Player", 14).ZIndex = 15
t2 = 14 + (t1.value28 and 24 or 28)
t1.value98 = createTextBox(ScrollingFrame, "Enter Sound ID...", t2, t1.value30)
createTextBox = t2 + t1.value30 + 8
t2 = Instance.new("Frame", ScrollingFrame)
t2.Size = UDim2.new(1, 0, 0, 28)
t2.Position = UDim2.new(0, 0, 0, createTextBox)
t2.BackgroundTransparency = 1
t2.ZIndex = 15
value73 = Instance.new("TextLabel", t2)
value73.Size = UDim2.new(0.6, 0, 1, 0)
value73.Text = "  Loop"
value73.Font = Enum.Font.GothamBold
value73.TextSize = t1.value28 and 11 or 12
value73.TextColor3 = t1.value24
value73.BackgroundTransparency = 1
value73.TextXAlignment = Enum.TextXAlignment.Left
value73.ZIndex = 15
t1.value99 = Instance.new("Frame", t2)
t1.value99.Size = UDim2.new(0, 44, 0, 22)
t1.value99.Position = UDim2.new(0, 56, 0.5, -11)
t1.value99.BackgroundColor3 = t1.value22
t1.value99.ZIndex = 15
Instance.new("UICorner", t1.value99).CornerRadius = UDim.new(1, 0)
t1.value100 = Instance.new("Frame", t1.value99)
t1.value100.Size = UDim2.new(0, 18, 0, 18)
t1.value100.Position = UDim2.new(0, 24, 0.5, -9)
t1.value100.BackgroundColor3 = t1.value23
t1.value100.ZIndex = 16
Instance.new("UICorner", t1.value100).CornerRadius = UDim.new(1, 0)
t1.value101 = true
t1.value99.InputBegan:Connect(function(input)
	if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
		return
	end

	t1.value101 = not t1.value101
	t1.value41.Looped = t1.value101

	if t1.value101 then
		t1.value38(t1.value99, {
			BackgroundColor3 = t1.value22
		}, 0.2):Play()
		t1.value38(t1.value100, {
			Position = UDim2.new(0, 24, 0.5, -9)
		}, 0.2):Play()

		return
	end

	t1.value38(t1.value99, {
		BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	}, 0.2):Play()
	t1.value38(t1.value100, {
		Position = UDim2.new(0, 2, 0.5, -9)
	}, 0.2):Play()
end)
createTextBox = createTextBox + 36
t2 = createTextButton(ScrollingFrame, "▶  Play", createTextBox, t1.value29, t1.value22, Color3.new(0, 0, 0))
createTextBox = createTextBox + t1.value29 + 6
value73 = createTextButton(ScrollingFrame, "⏹  Stop", createTextBox, t1.value29, Color3.fromRGB(180, 30, 30), t1.value23)
createTextBox = createTextBox + t1.value29 + 6
createTextButton = createTextButton(ScrollingFrame, "⏸  Pause / Resume", createTextBox, t1.value29, Color3.fromRGB(70, 70, 70), t1.value23)
createTextBox = createTextBox + t1.value29 + 12
Frame2(ScrollingFrame, "Volume", createTextBox).ZIndex = 15
createTextBox = createTextBox + (t1.value28 and 22 or 26)
t1.value102 = Instance.new("Frame", ScrollingFrame)
t1.value102.Size = UDim2.new(1, -44, 0, 6)
t1.value102.Position = UDim2.new(0, 0, 0, createTextBox)
t1.value102.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
t1.value102.ZIndex = 15
t1.value102.BorderSizePixel = 0
Instance.new("UICorner", t1.value102).CornerRadius = UDim.new(1, 0)
t1.value103 = Instance.new("Frame", t1.value102)
t1.value103.Size = UDim2.new(0.7, 0, 1, 0)
t1.value103.BackgroundColor3 = t1.value23
t1.value103.ZIndex = 16
t1.value103.BorderSizePixel = 0
Instance.new("UICorner", t1.value103).CornerRadius = UDim.new(1, 0)
t1.value104 = Instance.new("TextButton", t1.value102)
t1.value104.Size = UDim2.new(0, 14, 0, 14)
t1.value104.Position = UDim2.new(0.7, -7, 0.5, -7)
t1.value104.Text = ""
t1.value104.BackgroundColor3 = t1.value23
t1.value104.ZIndex = 17
t1.value104.BorderSizePixel = 0
Instance.new("UICorner", t1.value104).CornerRadius = UDim.new(1, 0)
t1.value41.Volume = 0.7
t1.value105 = false
t1.value104.InputBegan:Connect(function(input)
	if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
		return
	end

	t1.value105 = true
end)
t1.value104.InputEnded:Connect(function(input)
	if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
		return
	end

	t1.value105 = false
end)
UserInputService.InputChanged:Connect(function(input)
	if not (t1.value105 and input.UserInputType == Enum.UserInputType.MouseMovement and true or input.UserInputType == Enum.UserInputType.Touch) then
		return
	end

	local AbsolutePosition = t1.value102.AbsolutePosition
	local AbsoluteSize = t1.value102.AbsoluteSize
	local v243 = (input.Position.X - AbsolutePosition.X) / AbsoluteSize.X
	local volume = math.clamp(v243, 0, 1)

	t1.value103.Size = UDim2.new(volume, 0, 1, 0)
	t1.value104.Position = UDim2.new(volume, -7, 0.5, -7)
	t1.value41.Volume = volume
end)
createTextBox = createTextBox + 22
ScrollingFrame.Size = UDim2.new(1, -12, 0, createTextBox + 12)
t2.MouseButton1Click:Connect(function()
	if t1.value98.Text == "" then
		return
	end

	t1.value15 = "FEMusic"
	t1.value41.SoundId = "rbxassetid://" .. t1.value98.Text
	t1.value41:Play()
	t1.value14 = true
	t1.value48()
	t1.value39("▶  FE Local Playing", t1.value22)
end)
value73.MouseButton1Click:Connect(function()
	t1.value41:Stop()
	t1.value14 = false
	t1.value48()
	t1.value39("⏹  FE Local Stopped", Color3.fromRGB(200, 60, 60))
end)
createTextButton.MouseButton1Click:Connect(function()
	if t1.value41.IsPlaying then
		t1.value41:Pause()
		t1.value39("⏸  Paused", t1.value24)
	else
		t1.value41:Resume()
		t1.value39("▶  Resumed", t1.value22)
	end
end)
createTextButton = t1.value70[5]
createTextBox = Instance.new("Frame", createTextButton)
createTextBox.Size = UDim2.new(1, 0, 0, t1.value28 and 60 or 70)
createTextBox.BackgroundColor3 = Color3.fromRGB(50, 20, 90)
createTextBox.ZIndex = 14
createTextBox.BorderSizePixel = 0
ScrollingFrame = Instance.new("UIGradient", createTextBox)
ScrollingFrame.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 30, 120)), unpack_({ ColorSequenceKeypoint.new(1, Color3.fromRGB(29, 185, 84)) }) })
ScrollingFrame.Rotation = 135
ScrollingFrame = Instance.new("TextLabel", createTextBox)
ScrollingFrame.Size = UDim2.new(0, t1.value28 and 40 or 50, 0, t1.value28 and 40 or 50)
ScrollingFrame.Position = UDim2.new(0, 10, 0.5, -(t1.value28 and 20 or 25))
ScrollingFrame.Text = "♥"
ScrollingFrame.Font = Enum.Font.GothamBold
ScrollingFrame.TextScaled = true
ScrollingFrame.TextColor3 = t1.value23
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ZIndex = 15
ScrollingFrame = Instance.new("TextLabel", createTextBox)
ScrollingFrame.Size = UDim2.new(0.6, 0, 0.55, 0)
ScrollingFrame.Position = UDim2.new(0, t1.value28 and 56 or 68, 0.15, 0)
ScrollingFrame.Text = "Liked Songs"
ScrollingFrame.Font = Enum.Font.GothamBlack
ScrollingFrame.TextSize = t1.value28 and 16 or 20
ScrollingFrame.TextColor3 = t1.value23
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.TextXAlignment = Enum.TextXAlignment.Left
ScrollingFrame.ZIndex = 15
t1.value106 = Instance.new("TextLabel", createTextBox)
t1.value106.Size = UDim2.new(0.6, 0, 0.35, 0)
t1.value106.Position = UDim2.new(0, t1.value28 and 56 or 68, 0.65, 0)
t1.value106.Text = "0 songs"
t1.value106.Font = Enum.Font.Gotham
t1.value106.TextSize = t1.value28 and 9 or 10
t1.value106.TextColor3 = Color3.fromRGB(200, 200, 200)
t1.value106.BackgroundTransparency = 1
t1.value106.TextXAlignment = Enum.TextXAlignment.Left
t1.value106.ZIndex = 15
createTextBox = Instance.new("TextButton", createTextBox)
createTextBox.Size = UDim2.new(0, t1.value28 and 56 or 68, 0, t1.value28 and 20 or 24)
createTextBox.Position = UDim2.new(1, t1.value28 and -62 or -74, 0.5, t1.value28 and -10 or -12)
createTextBox.Text = "Clear All"
createTextBox.Font = Enum.Font.GothamBold
createTextBox.TextSize = t1.value28 and 9 or 10
createTextBox.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
createTextBox.TextColor3 = t1.value23
createTextBox.ZIndex = 15
createTextBox.BorderSizePixel = 0
Instance.new("UICorner", createTextBox).CornerRadius = UDim.new(0, 12)
t1.value107 = Instance.new("ScrollingFrame", createTextButton)
t1.value107.Size = UDim2.new(1, 0, 1, -(t1.value28 and 60 or 70))
t1.value107.Position = UDim2.new(0, 0, 0, t1.value28 and 60 or 70)
t1.value107.BackgroundTransparency = 1
t1.value107.ScrollBarThickness = t1.value28 and 3 or 4
t1.value107.ScrollBarImageColor3 = t1.value22
t1.value107.AutomaticCanvasSize = Enum.AutomaticSize.Y
t1.value107.CanvasSize = UDim2.new(0, 0, 0, 0)
t1.value107.ZIndex = 14
t1.value107.BorderSizePixel = 0
Instance.new("UIListLayout", t1.value107).Padding = UDim.new(0, 2)
Instance.new("UIPadding", t1.value107).PaddingLeft = UDim.new(0, 4)
t1.value108 = nil

function t1.value108()
	local pairs_ = pairs
	local value107 = t1.value107

	for _, child in pairs_(value107.GetChildren(value107)) do
		local v249 = not child:IsA("UIListLayout")

		if v249 then
			v249 = not child:IsA("UIPadding")
		end

		if v249 then
			child:Destroy()
		end
	end

	t1.value106.Text = #t1.value12 .. " song" .. (#t1.value12 == 1 and "" or "s")

	if #t1.value12 == 0 then
		local TextLabel = Instance.new("TextLabel", t1.value107)

		TextLabel.Size = UDim2.new(1, 0, 0, 50)
		TextLabel.Text = "Songs you like will appear here.\nTap ♡ on any song to save it."
		TextLabel.Font = Enum.Font.Gotham
		TextLabel.TextSize = t1.value28 and 11 or 12
		TextLabel.TextColor3 = t1.value24
		TextLabel.BackgroundTransparency = 1
		TextLabel.TextWrapped = true
		TextLabel.ZIndex = 15

		return
	end

	for i, v in ipairs(t1.value12) do
		local value32 = t1.value32
		local Frame3 = Instance.new("Frame", t1.value107)

		Frame3.Size = UDim2.new(1, -8, 0, value32)
		Frame3.BackgroundColor3 = t1.value19
		Frame3.ZIndex = 15
		Frame3.BorderSizePixel = 0
		Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 6)

		local v255 = v[1]
		local v256 = t1.value40(Frame3, value32 - 10, 16, v255)

		v256.Position = UDim2.new(0, 5, 0.5, -(value32 - 10) / 2)

		local TextLabel = Instance.new("TextLabel", Frame3)

		TextLabel.Size = UDim2.new(0, 18, 1, 0)
		TextLabel.Position = UDim2.new(0, value32 + 2, 0, 0)
		TextLabel.Text = "♥"
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = t1.value28 and 12 or 14
		TextLabel.TextColor3 = t1.value22
		TextLabel.BackgroundTransparency = 1
		TextLabel.ZIndex = 16

		local TextLabel2 = Instance.new("TextLabel", Frame3)

		TextLabel2.Size = UDim2.new(1, -(value32 + 90), 1, 0)
		TextLabel2.Position = UDim2.new(0, value32 + 22, 0, 0)
		TextLabel2.Text = v[2]
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextSize = t1.value28 and 11 or 12
		TextLabel2.TextColor3 = t1.value23
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel2.ZIndex = 16

		local TextButton = Instance.new("TextButton", Frame3)

		TextButton.Size = UDim2.new(0, t1.value28 and 26 or 30, 0, t1.value28 and 26 or 30)
		TextButton.Position = UDim2.new(1, t1.value28 and -60 or -68, 0.5, t1.value28 and -13 or -15)
		TextButton.Text = "▶"
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextSize = t1.value28 and 10 or 11
		TextButton.BackgroundColor3 = t1.value22
		TextButton.TextColor3 = Color3.new(0, 0, 0)
		TextButton.ZIndex = 16
		TextButton.BorderSizePixel = 0
		Instance.new("UICorner", TextButton).CornerRadius = UDim.new(1, 0)

		local TextButton2 = Instance.new("TextButton", Frame3)

		TextButton2.Size = UDim2.new(0, t1.value28 and 26 or 30, 0, t1.value28 and 26 or 30)
		TextButton2.Position = UDim2.new(1, t1.value28 and -30 or -34, 0.5, t1.value28 and -13 or -15)
		TextButton2.Text = "✕"
		TextButton2.Font = Enum.Font.GothamBold
		TextButton2.TextSize = t1.value28 and 10 or 11
		TextButton2.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
		TextButton2.TextColor3 = t1.value23
		TextButton2.ZIndex = 16
		TextButton2.BorderSizePixel = 0
		Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(1, 0)

		local function v262()
			t1.value10 = v[2]
			t1.value17 = {}
			v40(v[1], v[2])

			if t1.value11 == "" then
				t1.value49.Text = v[2]
				t1.value48()
				t1.value82()

				return
			end

			t1.value74.Image = "rbxthumb://type=Asset&id=" .. t1.value11 .. "&w=150&h=150"
			t1.value49.Text = v[2]
			t1.value48()
			t1.value82()
		end

		TextButton.MouseButton1Click:Connect(v262)

		local function v263()
			table.remove(t1.value12, i)

			local function v264()
				writefile(t1.value26, t1.value1:JSONEncode(t1.value12))
			end

			pcall(v264)
			t1.value108()
			t1.value39("Removed from Liked Songs", Color3.fromRGB(180, 80, 80))
		end

		TextButton2.MouseButton1Click:Connect(v263)
		Frame3.MouseEnter:Connect(function()
			t1.value38(Frame3, {
				BackgroundColor3 = t1.value25
			}, 0.12):Play()
		end)
		Frame3.MouseLeave:Connect(function()
			t1.value38(Frame3, {
				BackgroundColor3 = t1.value19
			}, 0.12):Play()
		end)
	end
end

createTextBox.MouseButton1Click:Connect(function()
	t1.value12 = {}

	local function v265()
		writefile(t1.value26, t1.value1:JSONEncode(t1.value12))
	end

	pcall(v265)
	t1.value108()
	t1.value39("Liked Songs cleared", Color3.fromRGB(180, 30, 30))
end)
t1.value69[5].btn.MouseButton1Click:Connect(function()
	t1.value108()
end)
t1.value108()
createTextButton = t1.value70[6]
createTextBox = Instance.new("Frame", createTextButton)
createTextBox.Size = UDim2.new(1, 0, 0, t1.value28 and 60 or 70)
createTextBox.BackgroundColor3 = Color3.fromRGB(20, 40, 80)
createTextBox.ZIndex = 14
createTextBox.BorderSizePixel = 0
ScrollingFrame = Instance.new("UIGradient", createTextBox)
ScrollingFrame.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 40, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 80, 160)) })
ScrollingFrame.Rotation = 135
ScrollingFrame = Instance.new("TextLabel", createTextBox)
ScrollingFrame.Size = UDim2.new(0, t1.value28 and 40 or 50, 0, t1.value28 and 40 or 50)
ScrollingFrame.Position = UDim2.new(0, 10, 0.5, -(t1.value28 and 20 or 25))
ScrollingFrame.Text = "🕐"
ScrollingFrame.Font = Enum.Font.GothamBold
ScrollingFrame.TextScaled = true
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ZIndex = 15
ScrollingFrame = Instance.new("TextLabel", createTextBox)
ScrollingFrame.Size = UDim2.new(0.6, 0, 0.55, 0)
ScrollingFrame.Position = UDim2.new(0, t1.value28 and 56 or 68, 0.15, 0)
ScrollingFrame.Text = "Recently Played"
ScrollingFrame.Font = Enum.Font.GothamBlack
ScrollingFrame.TextSize = t1.value28 and 13 or 17
ScrollingFrame.TextColor3 = t1.value23
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.TextXAlignment = Enum.TextXAlignment.Left
ScrollingFrame.ZIndex = 15
createTextBox = Instance.new("TextButton", createTextBox)
ScrollingFrame = UDim2.new
t2 = t1.value28
createTextBox.Size = ScrollingFrame(0, t1.value28 and 44 or 54, 0, t2 and 18 or t2 or 22)
createTextBox.Position = UDim2.new(1, t1.value28 and -50 or -60, 0.5, t1.value28 and -9 or -11)
createTextBox.Text = "Clear"
createTextBox.Font = Enum.Font.GothamBold
createTextBox.TextSize = t1.value28 and 9 or 10
createTextBox.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
createTextBox.TextColor3 = t1.value23
createTextBox.ZIndex = 15
createTextBox.BorderSizePixel = 0
Instance.new("UICorner", createTextBox).CornerRadius = UDim.new(0, 12)
t1.value109 = Instance.new("ScrollingFrame", createTextButton)
t1.value109.Size = UDim2.new(1, 0, 1, -(t1.value28 and 60 or 70))
t1.value109.Position = UDim2.new(0, 0, 0, t1.value28 and 60 or 70)
t1.value109.BackgroundTransparency = 1
t1.value109.ScrollBarThickness = t1.value28 and 3 or 4
t1.value109.ScrollBarImageColor3 = t1.value22
t1.value109.AutomaticCanvasSize = Enum.AutomaticSize.Y
t1.value109.CanvasSize = UDim2.new(0, 0, 0, 0)
t1.value109.ZIndex = 14
t1.value109.BorderSizePixel = 0
Instance.new("UIListLayout", t1.value109).Padding = UDim.new(0, 2)
Instance.new("UIPadding", t1.value109).PaddingLeft = UDim.new(0, 4)

function t1.value110()
	local v266, v267, v268 = pairs(t1.value109:GetChildren())

	while true do
		local v269

		v268, v269 = v266(v267, v268)

		if not v268 then
			break
		end

		local v270 = not v269:IsA("UIListLayout")

		if v270 then
			v270 = not v269:IsA("UIPadding")
		end

		if v270 then
			v269:Destroy()
		end
	end

	if #t1.value13 == 0 then
		local TextLabel = Instance.new("TextLabel", t1.value109)

		TextLabel.Size = UDim2.new(1, 0, 0, 50)
		TextLabel.Text = "No history yet!\nPlay some songs first."
		TextLabel.Font = Enum.Font.Gotham
		TextLabel.TextSize = t1.value28 and 11 or 12
		TextLabel.TextColor3 = t1.value24
		TextLabel.BackgroundTransparency = 1
		TextLabel.TextWrapped = true
		TextLabel.ZIndex = 15

		return
	end

	for i, v in ipairs(t1.value13) do
		local value32 = t1.value32
		local Frame3 = Instance.new("Frame", t1.value109)

		Frame3.Size = UDim2.new(1, -8, 0, value32)
		Frame3.BackgroundColor3 = t1.value19
		Frame3.ZIndex = 15
		Frame3.BorderSizePixel = 0
		Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 6)

		local v276 = v[1]
		local v277 = t1.value40(Frame3, value32 - 10, 16, v276)

		v277.Position = UDim2.new(0, 5, 0.5, -(value32 - 10) / 2)

		local TextLabel = Instance.new("TextLabel", Frame3)

		TextLabel.Size = UDim2.new(0, 16, 1, 0)
		TextLabel.Position = UDim2.new(0, value32 + 2, 0, 0)
		TextLabel.Text = tostring(i)
		TextLabel.Font = Enum.Font.Gotham
		TextLabel.TextSize = t1.value28 and 9 or 10
		TextLabel.TextColor3 = t1.value24
		TextLabel.BackgroundTransparency = 1
		TextLabel.ZIndex = 16

		local TextLabel2 = Instance.new("TextLabel", Frame3)

		TextLabel2.Size = UDim2.new(1, -(value32 + 68), 1, 0)
		TextLabel2.Position = UDim2.new(0, value32 + 20, 0, 0)
		TextLabel2.Text = v[2]
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextSize = t1.value28 and 11 or 12
		TextLabel2.TextColor3 = t1.value23
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel2.ZIndex = 16

		local TextButton = Instance.new("TextButton", Frame3)
		local uDim2New = UDim2.new
		local v283 = t1.value28 and 26

		TextButton.Size = uDim2New(0, t1.value28 and 26 or 30, 0, v283 or 30)

		local uDim2New2 = UDim2.new
		local v285 = t1.value28 and -13

		TextButton.Position = uDim2New2(1, t1.value28 and -32 or -36, 0.5, v285 or -15)
		TextButton.Text = "▶"
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextSize = t1.value28 and 10 or 11
		TextButton.BackgroundColor3 = t1.value22
		TextButton.TextColor3 = Color3.new(0, 0, 0)
		TextButton.ZIndex = 16
		TextButton.BorderSizePixel = 0
		Instance.new("UICorner", TextButton).CornerRadius = UDim.new(1, 0)

		local function v286()
			t1.value10 = v[2]
			t1.value17 = {}
			v40(v[1], v[2])

			if t1.value11 == "" then
				t1.value49.Text = v[2]
				t1.value48()
				t1.value82()

				return
			end

			t1.value74.Image = "rbxthumb://type=Asset&id=" .. t1.value11 .. "&w=150&h=150"
			t1.value49.Text = v[2]
			t1.value48()
			t1.value82()
		end

		TextButton.MouseButton1Click:Connect(v286)
		Frame3.MouseEnter:Connect(function()
			t1.value38(Frame3, {
				BackgroundColor3 = t1.value25
			}, 0.12):Play()
		end)
		Frame3.MouseLeave:Connect(function()
			t1.value38(Frame3, {
				BackgroundColor3 = t1.value19
			}, 0.12):Play()
		end)
	end
end

createTextBox.MouseButton1Click:Connect(function()
	t1.value13 = {}
	t1.value110()
	t1.value39("History cleared", t1.value24)
end)
t1.value69[6].btn.MouseButton1Click:Connect(function()
	t1.value110()
end)
t1.value110()
task.spawn(function()
	while true do
		local value14 = t1.value14

		if value14 then
			value14 = t1.value15 == "Hoverboard" and true or t1.value15 == "Skateboard"
		end

		if value14 then
			local v288 = tick() % 10 / 10
			local color3 = Color3.fromHSV(v288, 1, 1)

			local function v290()
				t1.value4:FireServer("NoMotorColor", color3)
			end

			pcall(v290)
		end

		if t1.value7 then
			local now = tick()
			local Color3_ = Color3
			local v293 = now % 120 / 120
			local color3 = Color3_.fromHSV(v293, 1, 1)

			t1.value58.Color = color3
		else
			t1.value58.Color = Color3.fromRGB(60, 60, 60)
		end

		task.wait(0.5)
	end
end)
task.spawn(function()
	while true do
		local now = tick()
		local math_ = math
		local v297 = now % 3 / 3
		local v298 = math_.sin(v297 * 3.141592653589793 * 2)
		local Color3_ = Color3
		local v300 = 0.35 + 0.65 * (0.5 + 0.5 * v298)
		local color3 = Color3_.new(0, v300, 0)
		local v302 = nil

		local function v303()
			t1.value6:FireServer("PickingRPNameColor", v302)
		end

		v302 = color3
		pcall(v303)
		task.wait(0.5)
	end
end)
t1.value111 = false
t1.value112 = Vector2.new(0, 0)
t1.value53.MouseButton1Click:Connect(function()
	t1.value111 = not t1.value111

	if t1.value111 then
		t1.value57.Visible = true
		t1.value38(t1.value59, {
			Scale = 1
		}, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
		task.delay(0.05, function()
			t1.value72(t1.value71)
			pcall(function()
				t1.value87.CanvasPosition = t1.value112
			end)
		end)
	else
		pcall(function()
			t1.value112 = t1.value87.CanvasPosition
		end)
		t1.value38(t1.value59, {
			Scale = 0
		}, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In):Play()
		task.delay(0.24, function()
			t1.value57.Visible = false
		end)
	end
end)
Frame.MouseButton1Click:Connect(function()
	local function v304()
		t1.value112 = t1.value87.CanvasPosition
	end

	pcall(v304)
	t1.value38(t1.value59, {
		Scale = 0
	}, 0.22):Play()
	task.delay(0.24, function()
		t1.value57.Visible = false
	end)
end)
UIGradient.MouseButton1Click:Connect(function()
	local function v305()
		t1.value112 = t1.value87.CanvasPosition
	end

	pcall(v305)
	t1.value38(t1.value59, {
		Scale = 0
	}, 0.22):Play()
	task.delay(0.24, function()
		t1.value57.Visible = false
	end)
	t1.value39("Minimized — tap the button to reopen", t1.value24)
end)
t1.value72(2)
pcall(function()
	t1.value5:FireServer("RolePlayName", "🎧ᴀʀᴇꜱ ᴍᴜꜱɪᴄ ʜᴜʙ🎧")
end)
t1.value113 = Instance.new("Frame", t1.value37)
t1.value113.Size = UDim2.new(1, 0, 1, 0)
t1.value113.Position = UDim2.new(0, 0, 0, 0)
t1.value113.BackgroundColor3 = Color3.new(0, 0, 0)
t1.value113.ZIndex = 999
t1.value113.BorderSizePixel = 0
t1.value114 = Instance.new("TextLabel", t1.value113)
t1.value114.Size = UDim2.new(1, 0, 0, t1.value28 and 50 or 70)
t1.value114.Position = UDim2.new(0, 0, 0.3, 0)
t1.value114.Text = "ARES MUSIC HUB"
t1.value114.Font = Enum.Font.GothamBlack
t1.value114.TextSize = t1.value28 and 28 or 40
t1.value114.TextColor3 = Color3.fromRGB(120, 255, 160)
t1.value114.BackgroundTransparency = 1
t1.value114.ZIndex = 1000
t1.value114.TextXAlignment = Enum.TextXAlignment.Center
t1.value115 = Instance.new("TextLabel", t1.value113)
t1.value115.Size = UDim2.new(0.8, 0, 0, t1.value28 and 30 or 40)
t1.value115.Position = UDim2.new(0.1, 0, 0.3, t1.value28 and 55 or 75)
t1.value115.Text = ""
t1.value115.Font = Enum.Font.GothamBold
t1.value115.TextSize = t1.value28 and 13 or 16
t1.value115.TextColor3 = t1.value23
t1.value115.BackgroundTransparency = 1
t1.value115.ZIndex = 1000
t1.value115.TextXAlignment = Enum.TextXAlignment.Center
t1.value115.TextWrapped = true
t1.value116 = Instance.new("TextButton", t1.value113)
t1.value116.Size = UDim2.new(0, t1.value28 and 120 or 160, 0, t1.value28 and 36 or 44)
createTextButton = t1.value116
createTextBox = UDim2.new
ScrollingFrame = t1.value28 and -60 or -80
UIGradient = t1.value28
createTextButton.Position = createTextBox(0.5, ScrollingFrame, 0.3, UIGradient and 100 or UIGradient or 130)
t1.value116.Text = "Continue"
t1.value116.Font = Enum.Font.GothamBlack
t1.value116.TextSize = t1.value28 and 14 or 18
t1.value116.BackgroundColor3 = Color3.fromRGB(120, 255, 160)
t1.value116.TextColor3 = Color3.new(0, 0, 0)
t1.value116.ZIndex = 1000
t1.value116.BorderSizePixel = 0
t1.value116.Visible = false
Instance.new("UICorner", t1.value116).CornerRadius = UDim.new(0, 22)
task.spawn(function()
	for i = 1, 33 do
		t1.value115.Text = string.sub("credit of songs :- Piyush and Red", 1, i)
		task.wait(0.06060606060606061)
	end

	t1.value116.Visible = true
end)
t1.value116.MouseButton1Click:Connect(function()
	t1.value38(t1.value113, {
		BackgroundTransparency = 1
	}, 0.3):Play()
	t1.value38(t1.value114, {
		TextTransparency = 1
	}, 0.3):Play()
	t1.value38(t1.value115, {
		TextTransparency = 1
	}, 0.3):Play()
	t1.value38(t1.value116, {
		BackgroundTransparency = 1,
		TextTransparency = 1
	}, 0.3):Play()
	task.delay(0.35, function()
		t1.value113:Destroy()
	end)
end)
t1.value39("🎵  Ares Music Hub v8.0  —  Spotify Edition", t1.value22)
