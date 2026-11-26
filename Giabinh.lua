local Players, TweenService, UserInputService, RunService, Workspace, LocalPlayer, v1, v2, v3, v4,
	v5, v6, v7, v8, v9, v10, v11, tbl1, tbl2, tbl3, tbl5, flag, flag1, num, cFrame, flag2, flag3,
	flag4, num1, num2

do
	Players = game:GetService("Players")
	TweenService = game:GetService("TweenService")
	UserInputService = game:GetService("UserInputService")
	RunService = game:GetService("RunService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	Workspace = game:GetService("Workspace")
	LocalPlayer = Players.LocalPlayer
	LocalPlayer:WaitForChild("PlayerGui")
	local Remotes = ReplicatedStorage:WaitForChild("Remotes", 5)
	v1 = Remotes and Remotes:FindFirstChild("Throw_Start")
	v2 = Remotes and Remotes:FindFirstChild("Throw_Resolve")
	v3 = Remotes and Remotes:FindFirstChild("Throw_Complete")
	v4 = Remotes and Remotes:FindFirstChild("Shop_Buy")
	v5 = Remotes and Remotes:FindFirstChild("Shop_Equip")
	v6 = Remotes and Remotes:FindFirstChild("Stand_Upgrade")
	v7 = Remotes and Remotes:FindFirstChild("Training_Start")
	v8 = Remotes and Remotes:FindFirstChild("Training_Stop")
	v9 = Remotes and Remotes:FindFirstChild("Plot_SellAll")
	v10 = Remotes and Remotes:FindFirstChild("Plot_SellAnimal")
	v11 = Remotes and Remotes:FindFirstChild("Plot_EquipBest")

	if Remotes then
		Remotes:FindFirstChild("Plot_UpgradeFence")
	end

	local function func(arg1)
		if not arg1 or not arg1:IsA("ModuleScript") then
			return nil
		end

		local ok, result = pcall(require, arg1)

		if ok and type(result) == "table" then
			return result
		end

		local env = getgenv and getgenv() or _G
		local v1 =
			env.setthreadidentity or env.setidentity or env.syn and env.syn.set_thread_identity
		local v2 =
			env.getthreadidentity or env.getidentity or env.syn and env.syn.get_thread_identity

		if v1 and v2 then
			local v3 = v2()
			v1(2)
			local ok1, result1 = pcall(require, arg1)
			v1(v3)

			if ok1 and type(result1) == "table" then
				return result1
			end
		end

		if env.getrenv and env.getrenv().require then
			local ok2, result2 = pcall(env.getrenv().require, arg1)
			if ok2 and type(result2) == "table" then
				return result2
			end
		end

		return nil
	end

	local Config = ReplicatedStorage:FindFirstChild("Config")
	local v12 = Config and func(Config:FindFirstChild("FoodsConfig"))
	local v13 = Config and func(Config:FindFirstChild("StandsConfig"))
	local v14 = Config and func(Config:FindFirstChild("RarityConfig"))
	local v15 = Config and func(Config:FindFirstChild("AnimalEconomy"))
	local v16 = Config and func(Config:FindFirstChild("MutationsConfig"))
	local tbl = {}

	if v12 and type(v12.List) == "table" and #v12.List > 0 then
		for i, v17 in ipairs(v12.List) do
			tbl[i] = v17.Price or 0
		end
	end

	tbl1 = {}

	if v13 and type(v13.List) == "table" and #v13.List > 0 then
		for i1, v18 in ipairs(v13.List) do
			tbl1[i1] = v18.Price or 0
		end
	end

	tbl2 = {
		"Common",
		"Uncommon",
		"Rare",
		"Epic",
		"Legendary",
		"Mythic",
		"Secret",
		"Divine",
		"Celestial",
		"Eternal",
		"Cosmic",
		"Supreme"
	}

	if v14 and type(v14.List) == "table" and #v14.List > 0 then
		tbl2 = {}
		for _, v19 in ipairs(v14.List) do
			local v20 = type(v19) == "table" and (v19.Name or v19[1]) or v19
			if v20 then
				table.insert(tbl2, tostring(v20))
			end
		end
	end

	tbl3 = {"None", "Gold", "Diamond", "Emerald", "Ruby", "Rainbow"}

	if v16 and type(v16.List) == "table" and #v16.List > 0 then
		local tbl4 = {"None"}
		tbl3 = tbl4

		for _, v21 in ipairs(v16.List) do
			local v22 = type(v21) == "table" and (v21.Name or v21[1]) or v21
			if v22 then
				table.insert(tbl4, tostring(v22))
			end
		end
	end

	tbl5 = {}

	if v15 and type(v15.List) == "table" then
		for k in pairs(v15.List) do
			table.insert(tbl5, tostring(k))
		end
		table.sort(tbl5)
	end

	flag = false
	flag1 = false
	num = 0
	cFrame = CFrame.new(-2, 6, -27)
	flag2 = false
	flag3 = false
	flag4 = false
	num1 = 0
	num2 = 0
end

local num3, flag5, flag6, tbl6, tbl7, tbl8, func2, func3, func5, func6, func7, func10, color,
	color1, color2, color3, color4, color5, color6, color7, color8, color9, color10, tbl9, tbl10,
	Ocean, tbl11, tbl12, func11, func13, func14, func15

do
	num3 = 0
	flag5 = false
	flag6 = false
	local flag7 = false
	tbl6 = {}
	tbl7 = {}
	tbl8 = {}

	local function func1()
		local v1 = LocalPlayer and LocalPlayer:FindFirstChild("PlayerScripts")
		local v2 = v1 and v1:FindFirstChild("Client")
		local v3 = v2 and v2:FindFirstChild("Controllers")
		local v4 = v3 and v3:FindFirstChild("DataController")

		if v4 then
			local ok, result = pcall(require, v4)
			if ok and type(result) == "table" then
				return result
			end
		end

		return nil
	end

	function func2()
		local v1 = func1()

		if v1 and v1.Get then
			local v2 = v1:Get("Money")
			if type(v2) == "number" then
				return v2
			end
		end

		local v3 = LocalPlayer and LocalPlayer:FindFirstChild("leaderstats")
		local v4 = v3 and v3:FindFirstChild("Money")

		if v4 and v4:IsA("ValueBase") then
			local v5 = tostring(v4.Value):gsub("[%$,%s]", "")
			return tonumber(v5) or 0
		end

		return 0
	end

	function func3()
		local v1 = func1()

		if v1 and v1.Get then
			local v2 = v1:Get("Stand")
			if type(v2) == "number" then
				return v2
			end
		end

		return 0
	end

	local function func4()
		local str = tostring(LocalPlayer and LocalPlayer:GetAttribute("PlotIndex") or "")

		if str ~= "" then
			if Workspace:FindFirstChild("Plots") then
				return Workspace.Plots:FindFirstChild(str)
			end
		end

		return nil
	end

	function func5()
		local LocalPlotProps = Workspace:FindFirstChild("LocalPlotProps")
		local v1 =
			LocalPlotProps
				and LocalPlotProps:FindFirstChild("TrainingArea")
				and LocalPlotProps.TrainingArea:FindFirstChild("TrainingSpot")

		if v1 and v1:IsA("BasePart") then
			return v1.CFrame + Vector3.new(0, 3.2, 0)
		end

		local v2 = func4()
		local v3 = v2 and v2:FindFirstChild("Server") and v2.Server:FindFirstChild("PullUpStand")

		if v3 then
			local v4 = v3:FindFirstChild("Bar") and v3.Bar:FindFirstChild("Main")

			if v4 and v4:IsA("BasePart") then
				return CFrame.new(v4.Position.X, 5.7, v4.Position.Z)
			end

			return v3:GetPivot() + Vector3.new(0, 3.2, 0)
		end

		return nil
	end

	function func6()
		local LocalPlotProps = Workspace:FindFirstChild("LocalPlotProps")
		local v1 =
			LocalPlotProps
				and LocalPlotProps:FindFirstChild("TrainingArea")
				and LocalPlotProps.TrainingArea:FindFirstChild("TrainingSpot")
				and LocalPlotProps.TrainingArea.TrainingSpot:FindFirstChild("UpgradeButton")

		if v1 and v1:IsA("BasePart") then
			return v1.CFrame + Vector3.new(0, 3.2, 0)
		end

		local v2 = func5()

		if v2 then
			return CFrame.new(v2.Position.X, 5.7, -16.5)
		end

		return nil
	end

	function func7(cFrame)
		if not cFrame then
			return
		end

		local v1 = LocalPlayer and LocalPlayer.Character
		local v2 = v1 and v1:FindFirstChild("HumanoidRootPart")
		local v3 = v1 and v1:FindFirstChildOfClass("Humanoid")

		if v2 and v2:IsA("BasePart") then
			v2.CFrame = cFrame
			v2.AssemblyLinearVelocity = Vector3.zero
			v2.AssemblyAngularVelocity = Vector3.zero

			if v3 then
				v3:ChangeState(Enum.HumanoidStateType.GettingUp)
			end
		end
	end

	local num4 = 0

	local function func8()
		local tbl = {}
		local v1 = LocalPlayer and LocalPlayer:FindFirstChild("Backpack")

		for _, v2 in ipairs({v1, LocalPlayer and LocalPlayer.Character}) do
			if v2 then
				for _, child in ipairs(v2:GetChildren()) do
					if child:IsA("Tool") and child:GetAttribute("AnimalId") ~= nil then
						table.insert(tbl, child)
					end
				end
			end
		end

		return tbl
	end

	local function func9(arg1)
		while flag7 and arg1 == num4 do
			local v1 = func8()

			if #v1 > 0 then
				local v2, v3, v4 = pairs(tbl6)
				local flag = false

				for _, v5 in v2, v3, v4 do
					if v5 == true then
						flag = true
						break
					end
				end

				local v6, v7, v8 = pairs(tbl7)
				local flag1 = false

				for _, v11 in v6, v7, v8 do
					if v11 == true then
						flag1 = true
						break
					end
				end

				local v12, v13, v14 = pairs(tbl8)
				local flag2 = false

				for _, v15 in v12, v13, v14 do
					if v15 == true then
						flag2 = true
						break
					end
				end

				if flag or flag1 or flag2 then
					for _, v16 in ipairs(v1) do
						if not (flag7 and arg1 == num4) then
							break
						end

						local animalId = v16:GetAttribute("AnimalId")
						local v17 = v16:GetAttribute("AnimalName") or v16.Name
						local v18 = v16:GetAttribute("Rarity") or "Common"
						local mutation = v16:GetAttribute("Mutation")
						local v19 = not flag or tbl6[v18] == true
						local v20 = not flag1 or tbl7[mutation or "None"] == true
						local v21 = not flag2 or tbl8[v17] == true

						if v19 and v20 and v21 and animalId and v10 then
							pcall(function()
								v10:InvokeServer(animalId)
							end)
							task.wait(0.1)
						end
					end
				else
					if v9 then
						pcall(function()
							v9:InvokeServer()
						end)
					end
					task.wait(1)
				end
			end

			task.wait(1)
		end
	end

	function func10(arg1)
		flag7 = arg1 and true or false
		num4 = num4 + 1

		if flag7 then
			local v1 = num4
			task.spawn(function()
				func9(v1)
			end)
		end
	end

	color = Color3.fromRGB(13, 28, 46)
	local GothamBlack = Enum.Font.GothamBlack
	color1 = Color3.fromRGB(124, 216, 84)
	color2 = Color3.fromRGB(60, 160, 44)
	color3 = Color3.fromRGB(36, 110, 30)
	color4 = Color3.fromRGB(242, 96, 84)
	color5 = Color3.fromRGB(200, 44, 44)
	color6 = Color3.fromRGB(130, 24, 30)
	color7 = Color3.fromRGB(120, 134, 174)
	color8 = Color3.fromRGB(74, 86, 126)
	color9 = Color3.fromRGB(44, 54, 86)
	color10 = Color3.fromRGB(60, 220, 110)

	tbl9 = {
		Ocean = {
			panelTop = Color3.fromRGB(88, 204, 236),
			panelBot = Color3.fromRGB(44, 150, 198),
			headTop = Color3.fromRGB(78, 184, 218),
			headBot = Color3.fromRGB(58, 166, 206),
			inset = Color3.fromRGB(22, 84, 106),
			selTop = Color3.fromRGB(126, 224, 246),
			selBot = Color3.fromRGB(40, 152, 198),
			selLip = Color3.fromRGB(22, 108, 148),
			cardTop = Color3.fromRGB(70, 160, 200),
			cardBot = Color3.fromRGB(48, 128, 170),
			cardLip = Color3.fromRGB(30, 92, 128)
		},
		Candy = {
			panelTop = Color3.fromRGB(255, 150, 200),
			panelBot = Color3.fromRGB(220, 86, 160),
			headTop = Color3.fromRGB(244, 124, 184),
			headBot = Color3.fromRGB(222, 100, 164),
			inset = Color3.fromRGB(110, 34, 80),
			selTop = Color3.fromRGB(255, 204, 232),
			selBot = Color3.fromRGB(230, 90, 160),
			selLip = Color3.fromRGB(170, 50, 110),
			cardTop = Color3.fromRGB(240, 120, 175),
			cardBot = Color3.fromRGB(200, 80, 140),
			cardLip = Color3.fromRGB(140, 46, 100)
		},
		Lime = {
			panelTop = Color3.fromRGB(150, 226, 90),
			panelBot = Color3.fromRGB(70, 170, 50),
			headTop = Color3.fromRGB(132, 212, 82),
			headBot = Color3.fromRGB(96, 186, 66),
			inset = Color3.fromRGB(28, 86, 34),
			selTop = Color3.fromRGB(204, 250, 144),
			selBot = Color3.fromRGB(80, 180, 50),
			selLip = Color3.fromRGB(46, 120, 34),
			cardTop = Color3.fromRGB(110, 200, 80),
			cardBot = Color3.fromRGB(76, 160, 56),
			cardLip = Color3.fromRGB(48, 110, 36)
		},
		Grape = {
			panelTop = Color3.fromRGB(176, 130, 255),
			panelBot = Color3.fromRGB(106, 70, 200),
			headTop = Color3.fromRGB(160, 116, 242),
			headBot = Color3.fromRGB(130, 90, 222),
			inset = Color3.fromRGB(44, 28, 92),
			selTop = Color3.fromRGB(216, 188, 255),
			selBot = Color3.fromRGB(120, 80, 215),
			selLip = Color3.fromRGB(76, 48, 150),
			cardTop = Color3.fromRGB(146, 106, 230),
			cardBot = Color3.fromRGB(110, 76, 196),
			cardLip = Color3.fromRGB(70, 46, 140)
		}
	}

	tbl10 = {"Ocean", "Candy", "Lime", "Grape"}
	Ocean = tbl9.Ocean
	tbl11 = {}
	tbl12 = {}

	function func11(className, arg2, arg3)
		local instance = Instance.new(className)

		for k, v1 in pairs(arg2 or {}) do
			instance[k] = v1
		end

		for _, v2 in ipairs(arg3 or {}) do
			v2.Parent = instance
		end

		return instance
	end

	local function func12(arg1)
		return (func11("UICorner", {CornerRadius = UDim.new(0, arg1 or 8)}))
	end

	function func13(arg1, arg2, arg3, arg4, arg5)
		local tween = TweenService:Create(
			arg1,
			TweenInfo.new(
				arg3 or 0.2,
				arg4 or Enum.EasingStyle.Quad,
				arg5 or Enum.EasingDirection.Out
			),
			arg2
		)
		tween:Play()
		return tween
	end

	function func14(arg1)
		arg1.BackgroundTransparency = 1
		arg1.Font = arg1.Font or GothamBlack
		arg1.TextColor3 = arg1.TextColor3 or Color3.new(1, 1, 1)
		local v1 = func11("TextLabel", arg1)
		func11("UIStroke", {Thickness = 1.6, Color = color, Parent = v1})
		return v1
	end

	function func15(arg1, arg2, arg3, arg4, arg5, arg6)
		local v1 = arg6 or 5
		local v2 = func11(
			"Frame",
			{
				Size = arg1.Size,
				Position = arg1.Position,
				AnchorPoint = arg1.AnchorPoint,
				LayoutOrder = arg1.LayoutOrder or 0,
				BackgroundColor3 = arg4,
				BorderSizePixel = 0,
				Parent = arg1.Parent
			},
			{func12(arg5 or 8), (func11("UIStroke", {Thickness = 3, Color = color}))}
		)
		local v3 = func11(
			"Frame",
			{
				Size = UDim2.new(1, 0, 1, -v1),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Parent = v2
			},
			{(func12(arg5 or 8))}
		)
		return
			v2,
			v3,
			(func11(
				"UIGradient",
				{Color = ColorSequence.new(arg2, arg3), Rotation = 90, Parent = v3}
			))
	end
end

local func16, v26, flag8, num5, v27, v28, v29, v30, v34, v35, v37, v38, v39, v40, v41, v42, v44,
	v46, v47, v50, func21, func22, tbl15

do
	function func16(arg1)
		arg1.Position = UDim2.fromOffset(0, 3)
		func13(arg1, {Position = UDim2.fromOffset(0, 0)}, 0.2, Enum.EasingStyle.Back)
	end

	local v23 = (function()
		if typeof(gethui) == "function" then
			local ok, result = pcall(gethui)
			if ok and result then
				return result
			end
		end
		return LocalPlayer:WaitForChild("PlayerGui")
	end)()

	for _, v24 in ipairs({"NemoHubUI", "NemoHubStatus"}) do
		local v25 = v23:FindFirstChild(v24)
		if v25 then
			v25:Destroy()
		end
	end

	v26 = func11(
		"ScreenGui",
		{
			Name = "NemoHubUI",
			ResetOnSpawn = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			IgnoreGuiInset = true,
			DisplayOrder = 999
		}
	)
	v26.Parent = v23
	flag8 = false
	num5 = 1
	v27 = func11(
		"Frame",
		{
			Name = "Holder",
			Size = UDim2.fromOffset(640, 420),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
			Visible = false,
			Parent = v26
		}
	)
	v28 = func11("UIScale", {Scale = 1, Parent = v27})
	v29 = func11(
		"Frame",
		{
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromOffset(0, 8),
			BackgroundColor3 = color,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = v27
		},
		{(func11("UICorner", {CornerRadius = UDim.new(0, 14)}))}
	)
	v30 = func11(
		"CanvasGroup",
		{
			Name = "Main",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			GroupTransparency = 1,
			Active = true,
			Parent = v27
		},
		{(func11("UICorner", {CornerRadius = UDim.new(0, 14)}))}
	)
	local v31 = func11(
		"Frame",
		{
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Parent = v30
		}
	)
	local v32 = func11("UIGradient", {Rotation = 90, Parent = v31})

	local function func17(arg1)
		v32.Color = ColorSequence.new(arg1.panelTop, arg1.panelBot)
	end

	table.insert(tbl11, func17)
	func17(Ocean)
	local v33 = func11(
		"Frame",
		{Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Parent = v27},
		{(func11("UICorner", {CornerRadius = UDim.new(0, 14)}))}
	)
	v34 = func11("UIStroke", {Thickness = 4, Color = color, Transparency = 1, Parent = v33})
	v35 = func11(
		"Frame",
		{
			Size = UDim2.new(1, 0, 0, 66),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Parent = v30
		}
	)
	local v36 = func11("UIGradient", {Rotation = 90, Parent = v35})

	local function func18(arg1)
		v36.Color = ColorSequence.new(arg1.headTop, arg1.headBot)
	end

	table.insert(tbl11, func18)
	func18(Ocean)
	func11(
		"Frame",
		{
			Size = UDim2.new(1, 0, 0, 3),
			Position = UDim2.new(0, 0, 1, -3),
			BackgroundColor3 = color,
			BorderSizePixel = 0,
			Parent = v35
		}
	)
	func14(
		{
			Text = "NemoHub",
			TextSize = 28,
			TextXAlignment = Enum.TextXAlignment.Left,
			Position = UDim2.fromOffset(22, 0),
			Size = UDim2.new(0, 200, 1, -3),
			Parent = v35
		}
	)

	local function func19(arg1)
		local _, v1 = func15(
			{Size = UDim2.fromOffset(96, 38), Position = UDim2.new(1, arg1, 0, 12), Parent = v35},
			color7,
			color8,
			color9,
			8,
			4
		)
		return (func14({Text = "-", TextSize = 15, Size = UDim2.fromScale(1, 1), Parent = v1}))
	end

	v37 = func19(-282)
	v38 = func19(-178)
	v39,
	v40 = func15(
		{Size = UDim2.fromOffset(46, 46), Position = UDim2.new(1, -66, 0, 8), Parent = v35},
		color4,
		color5,
		color6,
		8,
		5
	)
	func14({Text = "X", TextSize = 24, Size = UDim2.fromScale(1, 1), Parent = v40})
	v41 = func11(
		"TextButton",
		{
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 5,
			Parent = v39
		}
	)
	v42 = func11(
		"Frame",
		{
			Size = UDim2.new(0, 170, 1, -98),
			Position = UDim2.fromOffset(16, 82),
			BackgroundTransparency = 1,
			Parent = v30
		},
		{
			(func11(
				"UIListLayout",
				{Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder}
			))
		}
	)
	local v43 = func11(
		"Frame",
		{
			Size = UDim2.new(1, -214, 0, 46),
			Position = UDim2.fromOffset(198, 82),
			BackgroundColor3 = Color3.fromRGB(6, 10, 16),
			Parent = v30
		},
		{
			func11("UICorner", {CornerRadius = UDim.new(0, 8)}),
			(func11("UIStroke", {Thickness = 3, Color = color}))
		}
	)

	local tbl13 = {
		Size = UDim2.new(1, -28, 1, 0),
		Position = UDim2.fromOffset(14, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "Search features...",
		PlaceholderColor3 = Color3.fromRGB(120, 132, 156),
		TextColor3 = Color3.new(1, 1, 1)
	}

	tbl13.Font = Enum.Font.GothamBold
	tbl13.TextSize = 15
	tbl13.TextXAlignment = Enum.TextXAlignment.Left
	tbl13.ClearTextOnFocus = false
	tbl13.Parent = v43
	v44 = func11("TextBox", tbl13)
	local v45 = func11(
		"Frame",
		{
			Size = UDim2.new(1, -214, 1, -156),
			Position = UDim2.fromOffset(198, 140),
			BackgroundColor3 = Ocean.inset,
			Parent = v30
		},
		{
			func11("UICorner", {CornerRadius = UDim.new(0, 8)}),
			(func11("UIStroke", {Thickness = 3, Color = color}))
		}
	)

	local function func20(arg1)
		v45.BackgroundColor3 = arg1.inset
	end

	table.insert(tbl11, func20)
	func20(Ocean)
	v46 = func11(
		"Frame",
		{
			Size = UDim2.new(1, -16, 1, -16),
			Position = UDim2.fromOffset(8, 8),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Parent = v45
		}
	)
	v47 = func11(
		"ScreenGui",
		{
			Name = "NemoHubStatus",
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			DisplayOrder = 998,
			Enabled = false
		}
	)
	v47.Parent = v23
	local v48 = func11(
		"Frame",
		{
			Name = "Pill",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.85, 0),
			Size = UDim2.fromOffset(220, 50),
			BackgroundColor3 = Color3.fromRGB(20, 20, 25),
			BackgroundTransparency = 1,
			Parent = v47
		},
		{(func11("UICorner", {CornerRadius = UDim.new(0, 25)}))}
	)
	local v49 = func11(
		"UIStroke",
		{Color = color10, Thickness = 1.5, Transparency = 1, Parent = v48}
	)
	v50 = func11(
		"ImageLabel",
		{
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 16, 0.5, 0),
			Size = UDim2.fromOffset(24, 24),
			BackgroundTransparency = 1,
			Image = "rbxassetid://4965945816",
			ImageColor3 = color10,
			ImageTransparency = 1,
			Parent = v48
		}
	)

	local tbl14 = {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 52, 0.5, 0),
		Size = UDim2.new(1, -64, 1, 0),
		BackgroundTransparency = 1,
		Text = "STEALING...",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextTransparency = 1
	}

	tbl14.TextXAlignment = Enum.TextXAlignment.Left
	tbl14.Font = Enum.Font.GothamBold
	tbl14.TextSize = 14
	tbl14.Parent = v48
	local v51 = func11("TextLabel", tbl14)
	local flag9 = false

	function func21(text)
		flag9 = true

		if text then
			v51.Text = text
		end

		v47.Enabled = true
		func13(v48, {BackgroundTransparency = 0.2, Size = UDim2.fromOffset(240, 55)}, 0.2)
		func13(v49, {Transparency = 0}, 0.2)
		func13(v50, {ImageTransparency = 0}, 0.2)
		func13(v51, {TextTransparency = 0}, 0.2)
	end

	function func22()
		if not flag9 then
			return
		end

		flag9 = false
		func13(v48, {BackgroundTransparency = 1, Size = UDim2.fromOffset(200, 45)}, 0.3)
		func13(v49, {Transparency = 1}, 0.3)
		func13(v50, {ImageTransparency = 1}, 0.3)
		func13(v51, {TextTransparency = 1}, 0.3)
		task.delay(
			0.3,
			function()
				if not flag9 then
					v47.Enabled = false
				end
			end
		)
	end

	tbl15 = {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -14, 1, -14),
		Size = UDim2.fromOffset(260, 320),
		BackgroundTransparency = 1,
		Parent = v26
	}
end

local func23, func27, func29, tbl18, tbl19, func30, func32

do
	local tbl16 = {Padding = UDim.new(0, 8)}
	tbl16.VerticalAlignment = Enum.VerticalAlignment.Bottom
	tbl16.HorizontalAlignment = Enum.HorizontalAlignment.Right
	tbl16.SortOrder = Enum.SortOrder.LayoutOrder
	local v52 = func11("Frame", tbl15, {(func11("UIListLayout", tbl16))})
	local num6 = 0

	function func23(arg1, arg2, arg3)
		num6 = num6 + 1
		local v1 = func11(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, 62),
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				LayoutOrder = num6,
				Parent = v52
			}
		)
		local v2, v3 = func15(
			{Size = UDim2.new(1, -8, 1, -8), Position = UDim2.new(1, 20, 0, 4), Parent = v1},
			color7,
			color8,
			color9,
			8,
			4
		)
		func14(
			{
				Text = arg1,
				TextSize = 15,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(12, 4),
				Size = UDim2.new(1, -24, 0, 22),
				Parent = v3
			}
		)
		func14(
			{
				Text = arg2,
				TextSize = 12,
				Font = Enum.Font.GothamBold,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Position = UDim2.fromOffset(12, 26),
				Size = UDim2.new(1, -24, 0, 18),
				Parent = v3
			}
		)
		func13(v2, {Position = UDim2.new(0, 4, 0, 4)}, 0.45, Enum.EasingStyle.Back)
		task.delay(
			arg3 or 3,
			function()
				if v2.Parent then
					local tbl = {Position = UDim2.new(1, 20, 0, 4)}
					func13(v2, tbl, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					task.wait(0.32)
					v1:Destroy()
				end
			end
		)
	end

	local v53 = func11(
		"TextButton",
		{
			Name = "InfoOverlay",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Visible = false,
			ZIndex = 50,
			Parent = v27
		},
		{(func11("UICorner", {CornerRadius = UDim.new(0, 14)}))}
	)
	local v54, v55, v56 = func15(
		{
			Size = UDim2.fromOffset(440, 340),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Parent = v53
		},
		Ocean.cardTop,
		Ocean.cardBot,
		Ocean.cardLip,
		10,
		6
	)
	v54.Active = true
	local v57 = func11("UIScale", {Scale = 1, Parent = v54})

	local function func24(arg1)
		v56.Color = ColorSequence.new(arg1.cardTop, arg1.cardBot)
		v54.BackgroundColor3 = arg1.cardLip
	end

	table.insert(tbl11, func24)
	func24(Ocean)
	local v58 = func14(
		{
			Text = "",
			TextSize = 20,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Position = UDim2.fromOffset(16, 10),
			Size = UDim2.new(1, -70, 0, 32),
			Parent = v55
		}
	)
	func11(
		"Frame",
		{
			Size = UDim2.new(1, -28, 0, 3),
			Position = UDim2.fromOffset(14, 46),
			BackgroundColor3 = color,
			BorderSizePixel = 0,
			Parent = v55
		}
	)

	local tbl17 = {
		Size = UDim2.new(1, -28, 1, -112),
		Position = UDim2.fromOffset(14, 56),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		CanvasSize = UDim2.new()
	}

	tbl17.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tbl17.ScrollingDirection = Enum.ScrollingDirection.Y
	tbl17.Parent = v55
	local v59 = func11(
		"ScrollingFrame",
		tbl17,
		{
			func11(
				"UIListLayout",
				{Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}
			),
			(func11("UIPadding", {PaddingRight = UDim.new(0, 8)}))
		}
	)

	local function func25(arg1)
		v59.ScrollBarImageColor3 = arg1.selTop
	end

	table.insert(tbl11, func25)
	func25(Ocean)
	local v60, v61 = func15(
		{Size = UDim2.fromOffset(34, 34), Position = UDim2.new(1, -48, 0, 8), Parent = v55},
		color4,
		color5,
		color6,
		8,
		4
	)
	func14({Text = "X", TextSize = 16, Size = UDim2.fromScale(1, 1), Parent = v61})
	local v62 = func11(
		"TextButton",
		{
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 5,
			Parent = v60
		}
	)
	local v63, v64 = func15(
		{Size = UDim2.fromOffset(130, 40), Position = UDim2.new(0.5, -65, 1, -48), Parent = v55},
		color1,
		color2,
		color3,
		8,
		5
	)
	func14({Text = "Got it", TextSize = 17, Size = UDim2.fromScale(1, 1), Parent = v64})
	local v65 = func11(
		"TextButton",
		{
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 5,
			Parent = v63
		}
	)
	local flag10 = false
	local num7 = 0

	local function func26(arg1, arg2, arg3)
		if not arg2 or arg2 == "" then
			return
		end

		num7 = num7 + 1

		local tbl = {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(10, 22, 36),
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			LayoutOrder = num7,
			Parent = v59
		}

		local v1 = func11("UICorner", {CornerRadius = UDim.new(0, 8)})
		local v2 = func11("UIStroke", {Thickness = 2, Color = color})
		local v3 = func11(
			"UIPadding",
			{
				PaddingTop = UDim.new(0, 8),
				PaddingBottom = UDim.new(0, 10),
				PaddingLeft = UDim.new(0, 12),
				PaddingRight = UDim.new(0, 12)
			}
		)
		local tbl1 = {Padding = UDim.new(0, 4)}
		tbl1.SortOrder = Enum.SortOrder.LayoutOrder
		local v4 = func11("Frame", tbl, {v1, v2, v3, (func11("UIListLayout", tbl1))})
		func11(
			"TextLabel",
			{
				Text = arg1,
				Font = Enum.Font.GothamBlack,
				TextSize = 12,
				TextColor3 = Ocean.selTop,
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				Size = UDim2.new(1, 0, 0, 16),
				LayoutOrder = 1,
				Parent = v4
			}
		)

		local tbl2 = {
			Text = arg2,
			Font = Enum.Font.GothamMedium,
			TextSize = 15,
			TextColor3 = arg3 or Color3.fromRGB(242, 248, 255),
			TextWrapped = true,
			BackgroundTransparency = 1
		}

		tbl2.TextXAlignment = Enum.TextXAlignment.Left
		tbl2.TextYAlignment = Enum.TextYAlignment.Top
		tbl2.Size = UDim2.new(1, 0, 0, 0)
		tbl2.AutomaticSize = Enum.AutomaticSize.Y
		tbl2.LayoutOrder = 2
		tbl2.Parent = v4
		func11("TextLabel", tbl2)
	end

	function func27(arg1)
		if not flag10 then
			return
		end

		flag10 = false

		if arg1 then
			v53.Visible = false
			return
		end

		func13(v53, {BackgroundTransparency = 1}, 0.2)
		func13(v57, {Scale = 0.85}, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		task.delay(
			0.22,
			function()
				if not flag10 then
					v53.Visible = false
				end
			end
		)
	end

	local function func28(arg1, arg2, arg3)
		for _, child in ipairs(v59:GetChildren()) do
			if child:IsA("TextLabel") or child:IsA("Frame") then
				child:Destroy()
			end
		end

		num7 = 0
		local v1 = type(arg2) == "table" and arg2 or {what = arg2}
		v58.Text = tostring(arg1)

		if arg3 == "ON" then
			func26("STATUS", "● ON", color10)
		elseif arg3 == "OFF" then
			func26("STATUS", "● OFF", Color3.fromRGB(255, 120, 110))
		else
			func26("STATUS", arg3)
		end

		func26("WHAT IT DOES", v1.what or "No description yet.")
		func26("HOW TO USE", v1.how)

		if v1.notes and #v1.notes > 0 then
			func26("GOOD TO KNOW", "• " .. table.concat(v1.notes, "\n• "))
		end

		func26("TIP", v1.tip)
		v59.CanvasPosition = Vector2.zero
		flag10 = true
		v53.Visible = true
		v53.BackgroundTransparency = 1
		v57.Scale = 0.85
		func13(v53, {BackgroundTransparency = 0.45}, 0.2)
		func13(v57, {Scale = 1}, 0.35, Enum.EasingStyle.Back)
	end

	local connection = v53.Activated:Connect(function()
		func27()
	end)
	table.insert(tbl12, connection)
	local connection1 = v62.Activated:Connect(function()
		func16(v61)
		func27()
	end)
	table.insert(tbl12, connection1)
	local connection2 = v65.Activated:Connect(function()
		func16(v64)
		func27()
	end)
	table.insert(tbl12, connection2)

	function func29(arg1, arg2, arg3, arg4, arg5, arg6)
		local v1 = func11(
			"TextButton",
			{
				Size = UDim2.fromOffset(arg3, arg3),
				Position = arg2,
				BackgroundColor3 = color7,
				Text = "?",
				TextColor3 = Color3.new(1, 1, 1),
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				ZIndex = 10,
				Parent = arg1
			},
			{
				func11("UICorner", {CornerRadius = UDim.new(1, 0)}),
				(func11("UIStroke", {Thickness = 2, Color = color}))
			}
		)
		local connection = v1.Activated:Connect(function()
			func28(arg4, arg5, arg6 and arg6() or nil)
		end)
		table.insert(tbl12, connection)
		return v1
	end

	local flag13
	local Position
	local Position1
	local connection3 = v35.InputBegan:Connect(function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
		then
			flag13 = true
			Position = input.Position
			Position1 = v27.Position
		end
	end)
	table.insert(tbl12, connection3)
	local connection4 = UserInputService.InputChanged:Connect(function(input)
		if
			flag13
				and (input.UserInputType == Enum.UserInputType.MouseMovement
					or input.UserInputType == Enum.UserInputType.Touch)
		then
			local v1 = input.Position - Position
			v27.Position = UDim2.new(
				Position1.X.Scale,
				Position1.X.Offset + v1.X,
				Position1.Y.Scale,
				Position1.Y.Offset + v1.Y
			)
		end
	end)
	table.insert(tbl12, connection4)
	local connection5 = UserInputService.InputEnded:Connect(function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
		then
			flag13 = false
		end
	end)
	table.insert(tbl12, connection5)
	tbl18 = {}
	local v91
	tbl19 = {}

	function func30(arg1)
		if v91 == arg1 then
			arg1.Grad.Color = ColorSequence.new(Ocean.selTop, Ocean.selBot)
			arg1.Outer.BackgroundColor3 = Ocean.selLip
		else
			arg1.Grad.Color = ColorSequence.new(color7, color8)
			arg1.Outer.BackgroundColor3 = color9
		end
	end

	local function func31()
		if not v91 then
			return
		end

		local v1 = string.lower(v44.Text)

		for _, v2 in ipairs(tbl19[v91.Page] or {}) do
			v2.Frame.Visible = v1 == "" or string.find(string.lower(v2.Name), v1, 1, true) ~= nil
		end
	end

	local connection6 = v44:GetPropertyChangedSignal("Text"):Connect(func31)
	table.insert(tbl12, connection6)

	function func32(arg1, arg2)
		if v91 == arg1 then
			return
		end

		v91 = arg1

		for _, v1 in ipairs(tbl18) do
			v1.Group.Visible = false
			func30(v1)
		end

		v44.Text = ""
		func31()
		arg1.Group.Position = UDim2.fromOffset(0, arg2 and 0 or 16)
		arg1.Group.GroupTransparency = arg2 and 0 or 1
		arg1.Group.Visible = true

		if not arg2 then
			func13(
				arg1.Group,
				{Position = UDim2.fromOffset(0, 0), GroupTransparency = 0},
				0.3,
				Enum.EasingStyle.Quint
			)
			func16(arg1.Face)
		end
	end
end

do
	local function func33(arg1)
		local v1 = #tbl18 + 1
		local v2, v3, v4 = func15(
			{Size = UDim2.new(1, 0, 0, 46), LayoutOrder = v1, Parent = v42},
			color7,
			color8,
			color9,
			8,
			5
		)
		func14({Text = arg1, TextSize = 18, Size = UDim2.fromScale(1, 1), Parent = v3})
		local v5 = func11(
			"TextButton",
			{
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 5,
				Parent = v2
			}
		)
		local v6 = func11(
			"CanvasGroup",
			{
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Visible = false,
				Parent = v46
			}
		)

		local tbl = {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 4,
			CanvasSize = UDim2.new()
		}

		tbl.AutomaticCanvasSize = Enum.AutomaticSize.Y
		tbl.ScrollingDirection = Enum.ScrollingDirection.Y
		tbl.Parent = v6
		local v7 = func11(
			"ScrollingFrame",
			tbl,
			{
				func11(
					"UIListLayout",
					{Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}
				),
				(func11(
					"UIPadding",
					{
						PaddingLeft = UDim.new(0, 4),
						PaddingTop = UDim.new(0, 4),
						PaddingRight = UDim.new(0, 10),
						PaddingBottom = UDim.new(0, 10)
					}
				))
			}
		)

		local function func(arg1)
			v7.ScrollBarImageColor3 = arg1.selTop
		end

		table.insert(tbl11, func)
		func(Ocean)
		tbl19[v7] = {}
		local tbl1 = {
			Name = arg1,
			Index = v1,
			Outer = v2,
			Face = v3,
			Grad = v4,
			Group = v6,
			Page = v7
		}
		table.insert(tbl18, tbl1)
		local connection = v5.Activated:Connect(function()
			func32(tbl1)
		end)
		table.insert(tbl12, connection)
		return tbl1
	end

	local tbl20 = {}

	local function func34(arg1, arg2)
		return
			(func14(
				{
					Text = arg2,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					Size = UDim2.new(1, 0, 0, 24),
					LayoutOrder = #arg1:GetChildren() + 1,
					Parent = arg1
				}
			))
	end

	local function func35(arg1, arg2, arg3, arg4, arg5, arg6)
		local v1 = func11(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, 56),
				BackgroundTransparency = 1,
				LayoutOrder = #arg1:GetChildren() + 1,
				Parent = arg1
			}
		)
		local v2, v3, v4 = func15(
			{Size = UDim2.new(1, 0, 0, 56), Parent = v1},
			Ocean.cardTop,
			Ocean.cardBot,
			Ocean.cardLip,
			8,
			5
		)

		local function func(arg1)
			v4.Color = ColorSequence.new(arg1.cardTop, arg1.cardBot)
			v2.BackgroundColor3 = arg1.cardLip
		end

		table.insert(tbl11, func)
		func(Ocean)
		func14(
			{
				Text = arg2,
				TextSize = 16,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(14, 0),
				Size = UDim2.new(1, -160, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = v3
			}
		)
		local v5, v6, v7 = func15(
			{Size = UDim2.fromOffset(78, 34), Position = UDim2.new(1, -92, 0.5, -19), Parent = v3},
			color7,
			color8,
			color9,
			8,
			4
		)
		local v8 = func14({Text = "OFF", TextSize = 15, Size = UDim2.fromScale(1, 1), Parent = v6})
		local flag = false

		local function Set(arg1, arg2)
			flag = arg1 and true or false
			tbl20[arg3] = flag

			if flag then
				v7.Color = ColorSequence.new(color1, color2)
				v5.BackgroundColor3 = color3
				v8.Text = "ON"
			else
				v7.Color = ColorSequence.new(color7, color8)
				v5.BackgroundColor3 = color9
				v8.Text = "OFF"
			end

			if arg5 and not arg2 then
				task.spawn(arg5, flag)
			end
		end

		local connection = func11(
			"TextButton",
			{
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 5,
				Parent = v3
			}
		).Activated:Connect(function()
			func16(v6)
			Set(not flag)
		end)
		table.insert(tbl12, connection)
		func29(
			v3,
			UDim2.new(1, -124, 0.5, -12),
			24,
			arg2,
			arg6,
			function()
				return flag and "ON" or "OFF"
			end
		)
		Set(arg4 or false, true)
		table.insert(tbl19[arg1], {Frame = v1, Name = arg2})
		return {Set = Set}
	end

	local function func36(arg1, arg2, arg3, arg4, arg5)
		local v1 = func11(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, 52),
				BackgroundTransparency = 1,
				LayoutOrder = #arg1:GetChildren() + 1,
				Parent = arg1
			}
		)
		local color1Ref = color1
		local color2Ref = color2
		local color3Ref = color3

		if arg4 then
			color1Ref = color4
			color2Ref = color5
			color3Ref = color6
		end

		local _, v2 = func15(
			{Size = UDim2.new(1, 0, 0, 52), Parent = v1},
			color1Ref,
			color2Ref,
			color3Ref,
			8,
			5
		)
		func14({Text = arg2, TextSize = 17, Size = UDim2.fromScale(1, 1), Parent = v2})
		local connection = func11(
			"TextButton",
			{
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 5,
				Parent = v2
			}
		).Activated:Connect(function()
			func16(v2)
			if arg3 then
				task.spawn(arg3)
			end
		end)
		table.insert(tbl12, connection)

		if arg5 then
			func29(v2, UDim2.new(1, -34, 0.5, -12), 24, arg2, arg5)
		end

		table.insert(tbl19[arg1], {Frame = v1, Name = arg2})
	end

	local function func37(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
		local v1 = func11(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, 70),
				BackgroundTransparency = 1,
				LayoutOrder = #arg1:GetChildren() + 1,
				Parent = arg1
			}
		)
		local v2, v3, v4 = func15(
			{Size = UDim2.new(1, 0, 0, 70), Parent = v1},
			Ocean.cardTop,
			Ocean.cardBot,
			Ocean.cardLip,
			8,
			5
		)

		local function func(arg1)
			v4.Color = ColorSequence.new(arg1.cardTop, arg1.cardBot)
			v2.BackgroundColor3 = arg1.cardLip
		end

		table.insert(tbl11, func)
		func(Ocean)
		local str = tostring(arg5)
		local v5 = func14(
			{
				Text = arg2 .. ": " .. str,
				TextSize = 16,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(14, 4),
				Size = UDim2.new(1, -56, 0, 24),
				Parent = v3
			}
		)
		local v6 = arg5

		if arg7 then
			func29(
				v3,
				UDim2.new(1, -34, 0, 4),
				24,
				arg2,
				arg7,
				function()
					return "Current value: " .. tostring(v6)
				end
			)
		end

		local v7 = func11(
			"Frame",
			{
				Size = UDim2.new(1, -28, 0, 14),
				Position = UDim2.fromOffset(14, 36),
				BackgroundColor3 = Color3.fromRGB(30, 30, 40),
				Parent = v3
			},
			{(func11("UICorner", {CornerRadius = UDim.new(0, 7)}))}
		)
		local v8 = func11(
			"Frame",
			{
				Size = UDim2.new((arg5 - arg3) / (arg4 - arg3), 0, 1, 0),
				BackgroundColor3 = Ocean.selTop,
				Parent = v7
			},
			{(func11("UICorner", {CornerRadius = UDim.new(0, 7)}))}
		)

		local function func1(arg1)
			v8.BackgroundColor3 = arg1.selTop
		end

		table.insert(tbl11, func1)
		func1(Ocean)
		local v9 = func11(
			"TextButton",
			{Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", Parent = v7}
		)
		local flag = false

		local function func2(arg1)
			local v1 = math.clamp(
				(arg1.Position.X - v7.AbsolutePosition.X) / v7.AbsoluteSize.X,
				0,
				1
			)
			local v2 = math.floor(arg3 + (arg4 - arg3) * v1)
			v6 = v2
			v8.Size = UDim2.new(v1, 0, 1, 0)
			v5.Text = arg2 .. ": " .. tostring(v2)

			if arg6 then
				arg6(v2)
			end
		end

		local connection = v9.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch
			then
				flag = true
				func2(input)
			end
		end)
		table.insert(tbl12, connection)
		local connection1 = UserInputService.InputChanged:Connect(function(input)
			if
				flag
					and (input.UserInputType == Enum.UserInputType.MouseMovement
						or input.UserInputType == Enum.UserInputType.Touch)
			then
				func2(input)
			end
		end)
		table.insert(tbl12, connection1)
		local connection2 = UserInputService.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch
			then
				flag = false
			end
		end)
		table.insert(tbl12, connection2)
		table.insert(tbl19[arg1], {Frame = v1, Name = arg2})
	end

	local function func38(arg1, arg2, arg3, arg4, arg5)
		local v1 = func11(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, 44),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = #arg1:GetChildren() + 1,
				Parent = arg1
			}
		)
		func11(
			"UIListLayout",
			{Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = v1}
		)
		local v2, v3, v4 = func15(
			{Size = UDim2.new(1, 0, 0, 44), LayoutOrder = 1, Parent = v1},
			Ocean.cardTop,
			Ocean.cardBot,
			Ocean.cardLip,
			8,
			5
		)

		local function func(arg1)
			v4.Color = ColorSequence.new(arg1.cardTop, arg1.cardBot)
			v2.BackgroundColor3 = arg1.cardLip
		end

		table.insert(tbl11, func)
		func(Ocean)
		func14(
			{
				Text = arg2,
				TextSize = 15,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(14, 0),
				Size = UDim2.new(1, -150, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = v3
			}
		)
		local tbl = {}

		local function func1()
			local tbl1 = {}

			for _, v1 in ipairs(arg3) do
				if tbl[v1] then
					table.insert(tbl1, v1)
				end
			end

			return tbl1
		end

		if arg5 then
			func29(
				v3,
				UDim2.new(1, -128, 0.5, -10),
				20,
				arg2,
				arg5,
				function()
					local v1 = func1()

					if #v1 == 0 then
						return "Nothing selected (filter ignored)"
					end

					return "Selected (" .. #v1 .. "): " .. table.concat(v1, ", ")
				end
			)
		end

		local v5, v6 = func15(
			{Size = UDim2.new(0, 88, 0, 28), Position = UDim2.new(1, -100, 0.5, -16), Parent = v3},
			color7,
			color8,
			color9,
			6,
			3
		)
		local v7 = func14(
			{Text = "Select...", TextSize = 12, Size = UDim2.fromScale(1, 1), Parent = v6}
		)
		local v8 = math.min(#arg3 * 26 + 8, 170)

		local tbl1 = {
			Size = UDim2.new(1, 0, 0, v8),
			BackgroundColor3 = Color3.fromRGB(30, 35, 45),
			BorderSizePixel = 0,
			LayoutOrder = 3,
			Visible = false,
			ScrollBarThickness = 4,
			CanvasSize = UDim2.new()
		}

		tbl1.AutomaticCanvasSize = Enum.AutomaticSize.Y
		tbl1.ScrollingDirection = Enum.ScrollingDirection.Y
		tbl1.Parent = v1
		local v9 = func11(
			"ScrollingFrame",
			tbl1,
			{
				func11("UICorner", {CornerRadius = UDim.new(0, 6)}),
				func11("UIStroke", {Thickness = 2, Color = color}),
				func11(
					"UIListLayout",
					{Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}
				),
				(func11(
					"UIPadding",
					{
						PaddingTop = UDim.new(0, 4),
						PaddingBottom = UDim.new(0, 4),
						PaddingLeft = UDim.new(0, 4),
						PaddingRight = UDim.new(0, 8)
					}
				))
			}
		)

		local function func2(arg1)
			v9.ScrollBarImageColor3 = arg1.selTop
		end

		table.insert(tbl11, func2)
		func2(Ocean)

		local function func3()
			local v1 = #func1()
			v7.Text = v1 == 0 and "Select..." or v1 .. " selected"
		end

		for i, v10 in ipairs(arg3) do
			local tbl2 = {
				Size = UDim2.new(1, 0, 0, 24),
				BackgroundTransparency = 1,
				LayoutOrder = i,
				Text = "[OFF] " .. v10,
				TextColor3 = Color3.fromRGB(200, 200, 210)
			}

			tbl2.Font = Enum.Font.GothamBold
			tbl2.TextSize = 12
			tbl2.TextXAlignment = Enum.TextXAlignment.Left
			tbl2.AutoButtonColor = false
			tbl2.Parent = v9
			local textButton = Instance.new("TextButton")

			for k, v11 in pairs(tbl2 or {}) do
				textButton[k] = v11
			end

			for _, v12 in ipairs({}) do
				v12.Parent = textButton
			end

			local tbl3 = {PaddingLeft = UDim.new(0, 8), Parent = textButton}
			local uiPadding = Instance.new("UIPadding")

			for k1, v13 in pairs(tbl3 or {}) do
				uiPadding[k1] = v13
			end

			for _, v14 in ipairs({}) do
				v14.Parent = uiPadding
			end

			local connection = textButton.MouseButton1Click:Connect(function()
				if tbl[v10] then
					tbl[v10] = nil
					textButton.Text = "[OFF] " .. v10
					textButton.TextColor3 = Color3.fromRGB(200, 200, 210)
				else
					tbl[v10] = true
					textButton.Text = "[ON] " .. v10
					textButton.TextColor3 = Ocean.selTop
				end

				func3()

				if arg4 then
					arg4(tbl)
				end
			end)
			table.insert(tbl12, connection)
		end

		local connection1 = func11(
			"TextButton",
			{
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 5,
				Parent = v5
			}
		).Activated:Connect(function()
			func16(v6)
			v9.Visible = not v9.Visible
		end)
		table.insert(tbl12, connection1)
		table.insert(tbl19[arg1], {Frame = v1, Name = arg2})
	end

	local function func39(theme)
		local v1 = tbl9[theme]

		if not v1 then
			return
		end

		Ocean = v1
		tbl20.theme = theme

		for _, v2 in ipairs(tbl11) do
			v2(v1)
		end

		for _, v3 in ipairs(tbl18) do
			func30(v3)
		end
	end

	local function func40(arg1)
		local v1, v2, v3 = func15(
			{Size = UDim2.new(1, 0, 0, 96), LayoutOrder = #arg1:GetChildren() + 1, Parent = arg1},
			Ocean.cardTop,
			Ocean.cardBot,
			Ocean.cardLip,
			8,
			5
		)

		local function func(arg1)
			v3.Color = ColorSequence.new(arg1.cardTop, arg1.cardBot)
			v1.BackgroundColor3 = arg1.cardLip
		end

		table.insert(tbl11, func)
		func(Ocean)
		func14(
			{
				Text = "Theme",
				TextSize = 16,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(14, 6),
				Size = UDim2.new(1, -28, 0, 26),
				Parent = v2
			}
		)
		local v4 = func11(
			"Frame",
			{
				Size = UDim2.new(1, -28, 0, 40),
				Position = UDim2.fromOffset(14, 38),
				BackgroundTransparency = 1,
				Parent = v2
			},
			{
				(func11(
					"UIListLayout",
					{FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12)}
				))
			}
		)

		for _, v5 in ipairs(tbl10) do
			local v6 = tbl9[v5]
			local v7, v8 = func15(
				{Size = UDim2.fromOffset(62, 36), Parent = v4},
				v6.selTop,
				v6.selBot,
				v6.selLip,
				8,
				4
			)

			local tbl = {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 5,
				Parent = v7
			}

			local textButton = Instance.new("TextButton")

			for k, v9 in pairs(tbl or {}) do
				textButton[k] = v9
			end

			for _, v10 in ipairs({}) do
				v10.Parent = textButton
			end

			local connection = textButton.Activated:Connect(function()
				func16(v8)
				func39(v5)
			end)
			table.insert(tbl12, connection)
		end
	end

	local v66 = func33("Home")
	local v67 = func33("Features")
	local v68 = func33("Player")
	local v69 = func33("Settings")
	local tbl21 = {}
	local Page = v67.Page
	func34(Page, "Auto Steal (Throw)")
	func35(
		Page,
		"Auto Steal",
		"autoSteal",
		false,
		function(arg1)
			flag = arg1
			flag1 = not arg1
			num = 0

			if arg1 then
				local Character = LocalPlayer.Character
				if Character then
					local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
					if HumanoidRootPart then
						HumanoidRootPart.CFrame = cFrame
					end
				end
			end
		end,
		"Automatically throws then finishes at prolly 5sec"
	)
	func34(Page, "Auto Farm / Buy")
	func35(
		Page,
		"Auto Equip Highest (15s)",
		"autoEquip",
		false,
		function(arg1)
			flag2 = arg1
			if arg1 then
				num1 = 0
			end
		end,
		"Loops through your inventory every 15 seconds and equips the highest stat food/stand."
	)
	func35(
		Page,
		"Auto Buy Best Food",
		"autoBuy",
		false,
		function(arg1)
			flag3 = arg1
			if arg1 then
				num2 = 0
			end
		end,
		"Automatically buys the best food you can afford from the shop."
	)
	func35(
		Page,
		"Auto Buy Stand Upgrade",
		"autoBuyStand",
		false,
		function(arg1)
			flag4 = arg1
			if arg1 then
				num3 = 0
			end
		end,
		"Automatically upgrades your stand when you have enough money."
	)
	func35(
		Page,
		"Auto Train",
		"autoTrain",
		false,
		function(arg1)
			if arg1 then
				local v1 = func5()

				if v1 then
					func7(v1)
				end

				task.wait(0.4)

				if v7 then
					pcall(function()
						v7:InvokeServer()
					end)
				end
			elseif v8 then
				pcall(function()
					v8:InvokeServer()
				end)
			end
		end,
		"Teleports to your stand and starts training automatically."
	)
	func34(Page, "Auto Sell")
	func35(
		Page,
		"Auto Sell Animals",
		"autosell",
		false,
		function(arg1)
			func10(arg1)
		end,
		{
			what = "Every second, checks your backpack and held items for animals and sells the ones that match your filters.",
			how = "Turn it ON, then pick filters in the three dropdowns below it.",
			notes = {
				"Filters stack: an animal must match every dropdown that has something selected.",
				"A dropdown with nothing selected is ignored.",
				"If NO dropdown has anything selected, it sells ALL of your animals."
			},
			tip = "Select at least one tier or animal first if you want to keep your good ones."
		}
	)
	func38(
		Page,
		"Select Tier To Sell",
		tbl2,
		function(arg1)
			tbl6 = arg1
		end,
		{
			what = "Only sells animals whose rarity you switch ON.",
			how = "Tap Select..., then tap a rarity to turn it ON or OFF. The button shows how many are selected.",
			notes = {
				"Leave empty to ignore rarity.",
				"Combines with the mutation and animal filters."
			}
		}
	)
	func38(
		Page,
		"Select Mutations To Sell",
		tbl3,
		function(arg1)
			tbl7 = arg1
		end,
		{
			what = "Only sells animals that have one of the mutations you switch ON.",
			how = "Tap Select..., then tap a mutation to turn it ON or OFF.",
			notes = {"None means the animal has no mutation.", "Leave empty to ignore mutations."}
		}
	)
	func38(
		Page,
		"Select Animals To Sell",
		tbl5,
		function(arg1)
			tbl8 = arg1
		end,
		{
			what = "Only sells the specific animals you switch ON.",
			how = "Tap Select..., scroll the list, and tap each animal you want sold.",
			notes = {
				"Leave empty to ignore names.",
				"Names come from the game's AnimalEconomy config."
			},
			tip = "Combine with a tier to sell, for example, only Common animals of one type."
		}
	)
	local Page1 = v68.Page
	func34(Page1, "Movement")
	func36(
		Page1,
		"Teleport to Plot",
		function()
			tpTo(getMyPlot() and getMyPlot():GetPivot() + Vector3.new(0, 5, 0))
		end,
		false,
		"Teleports you directly to your plot spawn."
	)
	func36(
		Page1,
		"Teleport to Stand",
		function()
			tpTo(getTrainingSpot())
		end,
		false,
		"Teleports you to your training bar / stand."
	)
	func36(
		Page1,
		"Teleport to Food Shop",
		function()
			tpTo(getFoodShop())
		end,
		false,
		"Teleports you to the food shop counter."
	)
	func37(
		Page1,
		"WalkSpeed",
		16,
		250,
		20,
		function(_)
			applyMovement()
		end,
		"Adjusts your character's movement speed."
	)
	func37(
		Page1,
		"JumpPower",
		50,
		250,
		50,
		function(_)
			applyMovement()
		end,
		"Adjusts your character's jump height."
	)
	func35(
		Page1,
		"Fly",
		"fly",
		false,
		function(arg1)
			toggleFly(arg1)
		end,
		"Allows you to fly. Use WASD to move, Space to go up, Shift to go down."
	)
	func37(Page1, "Fly Speed", 10, 300, 50, function(_) end, "Adjusts your flight speed.")
	func35(
		Page1,
		"Noclip",
		"noclip",
		false,
		function(arg1)
			toggleNoclip(arg1)
		end,
		"Disables collision on your character so you can walk through walls."
	)
	local Page2 = v66.Page
	local v70, v71, v72 = func15(
		{Size = UDim2.new(1, 0, 0, 104), LayoutOrder = #Page2:GetChildren() + 1, Parent = Page2},
		Ocean.cardTop,
		Ocean.cardBot,
		Ocean.cardLip,
		8,
		5
	)

	local function func41(arg1)
		v72.Color = ColorSequence.new(arg1.cardTop, arg1.cardBot)
		v70.BackgroundColor3 = arg1.cardLip
	end

	table.insert(tbl11, func41)
	func41(Ocean)
	local v73 = func11(
		"ImageLabel",
		{
			Size = UDim2.fromOffset(72, 72),
			Position = UDim2.new(0, 14, 0.5, -36),
			BackgroundColor3 = Color3.fromRGB(20, 40, 60),
			Image = "",
			Parent = v71
		},
		{
			func11("UICorner", {CornerRadius = UDim.new(1, 0)}),
			(func11("UIStroke", {Thickness = 3, Color = color}))
		}
	)
	task.spawn(function()
		local ok, result = pcall(function()
			return
				Players:GetUserThumbnailAsync(
					LocalPlayer.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size150x150
				)
		end)
		if ok and result then
			v73.Image = result
			v73.ImageTransparency = 1
			func13(v73, {ImageTransparency = 0}, 0.6)
		end
	end)
	local tbl22 = {Text = LocalPlayer.DisplayName, TextSize = 20}
	tbl22.TextXAlignment = Enum.TextXAlignment.Left
	tbl22.TextTruncate = Enum.TextTruncate.AtEnd
	tbl22.Position = UDim2.fromOffset(100, 10)
	tbl22.Size = UDim2.new(1, -112, 0, 28)
	tbl22.Parent = v71
	func14(tbl22)

	local tbl23 = {
		Text = "@" .. LocalPlayer.Name,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		TextColor3 = Color3.fromRGB(225, 240, 250)
	}

	tbl23.TextXAlignment = Enum.TextXAlignment.Left
	tbl23.TextTruncate = Enum.TextTruncate.AtEnd
	tbl23.Position = UDim2.fromOffset(100, 38)
	tbl23.Size = UDim2.new(1, -112, 0, 18)
	tbl23.Parent = v71
	func14(tbl23)
	local v74 = func11(
		"Frame",
		{
			Size = UDim2.new(1, 0, 0, 108),
			BackgroundTransparency = 1,
			LayoutOrder = #Page2:GetChildren() + 1,
			Parent = Page2
		},
		{
			(func11(
				"UIGridLayout",
				{
					CellSize = UDim2.new(0.3333333333333333, -8, 1, 0),
					CellPadding = UDim2.fromOffset(12, 0)
				}
			))
		}
	)

	local function func42(arg1, arg2, arg3, arg4, arg5)
		local _, v1 = func15({Size = UDim2.fromScale(1, 1), Parent = v74}, arg3, arg4, arg5, 8, 6)
		local v2 = func11(
			"Frame",
			{
				Size = UDim2.new(1, -20, 0, 52),
				Position = UDim2.fromOffset(10, 8),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 0.6,
				Parent = v1
			},
			{
				func11("UICorner", {CornerRadius = UDim.new(0, 6)}),
				(func11("UIStroke", {Thickness = 2.5, Color = color}))
			}
		)
		tbl21[arg1] = func14({Text = "-", TextSize = 24, Size = UDim2.fromScale(1, 1), Parent = v2})
		func14(
			{
				Text = arg2,
				TextSize = 14,
				Position = UDim2.fromOffset(0, 64),
				Size = UDim2.new(1, 0, 0, 24),
				Parent = v1
			}
		)
	end

	func42(
		"fps",
		"FPS",
		Color3.fromRGB(255, 190, 70),
		Color3.fromRGB(226, 128, 18),
		Color3.fromRGB(150, 80, 10)
	)
	func42(
		"ping",
		"PING",
		Color3.fromRGB(170, 120, 255),
		Color3.fromRGB(100, 60, 200),
		Color3.fromRGB(64, 36, 140)
	)
	func42(
		"players",
		"PLAYERS",
		Color3.fromRGB(130, 220, 80),
		Color3.fromRGB(56, 160, 40),
		Color3.fromRGB(34, 106, 28)
	)
	local Page3 = v69.Page
	func34(Page3, "Interface")
	func40(Page3)
	func34(Page3, "Danger Zone")
	func36(
		Page3,
		"Destroy UI",
		function()
			v26:Destroy()
		end,
		true,
		"Closes and removes the entire menu."
	)
	local v75, v76 = func15(
		{Size = UDim2.fromOffset(54, 54), Position = UDim2.new(0, 14, 0.4, 0), Parent = v26},
		tbl9.Ocean.selTop,
		tbl9.Ocean.selBot,
		tbl9.Ocean.selLip,
		10,
		5
	)

	local function func43(arg1)
		v75.BackgroundColor3 = arg1.selLip
		v76.UIGradient.Color = ColorSequence.new(arg1.selTop, arg1.selBot)
	end

	table.insert(tbl11, func43)
	func43(Ocean)
	func14({Text = "N", TextSize = 26, Size = UDim2.fromScale(1, 1), Parent = v76})
	local v77 = func11(
		"TextButton",
		{
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 5,
			Parent = v75
		}
	)

	local function func44()
		local CurrentCamera = workspace.CurrentCamera

		if not CurrentCamera then
			return
		end

		local ViewportSize = CurrentCamera.ViewportSize
		num5 = math.clamp(
			math.min((ViewportSize.X - 24) / 640, (ViewportSize.Y - 24) / 420, 1),
			0.45,
			1
		)

		if flag8 then
			v28.Scale = num5
		end
	end

	local function func45(arg1)
		if arg1 == flag8 then
			return
		end

		flag8 = arg1

		if arg1 then
			v27.Visible = true
			func44()
			v28.Scale = num5 * 0.8
			v30.GroupTransparency = 1
			func13(v28, {Scale = num5}, 0.5, Enum.EasingStyle.Back)
			func13(v30, {GroupTransparency = 0}, 0.25)
			func13(v34, {Transparency = 0}, 0.25)
			func13(v29, {BackgroundTransparency = 0.35}, 0.25)
		else
			func27(true)
			local tbl = {Scale = num5 * 0.85}
			func13(v28, tbl, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			func13(v30, {GroupTransparency = 1}, 0.25)
			func13(v34, {Transparency = 1}, 0.25)
			func13(v29, {BackgroundTransparency = 1}, 0.25)
			task.delay(
				0.28,
				function()
					if not flag8 then
						v27.Visible = false
					end
				end
			)
		end
	end

	local connection7 = v77.Activated:Connect(function()
		func16(v76)
		func45(not flag8)
	end)
	table.insert(tbl12, connection7)
	local connection8 = v41.Activated:Connect(function()
		func16(v40)
		func45(false)
	end)
	table.insert(tbl12, connection8)
	local num8 = 0
	local num9 = 0
	local connection9 = RunService.Heartbeat:Connect(function(deltaTime)
		v50.Rotation = os.clock() * 360 % 360
		num8 = num8 + 1
		num9 = num9 + deltaTime

		if num9 >= 1 then
			local str = tostring(num8)
			v37.Text = str .. " FPS"

			if tbl21.fps then
				tbl21.fps.Text = str
			end

			num8 = 0
			num9 = 0
			local ok, result = pcall(function()
				return LocalPlayer:GetNetworkPing() * 1000
			end)

			if ok then
				local v7 = math.floor(result)
				v38.Text = v7 .. " ms"

				if tbl21.ping then
					tbl21.ping.Text = v7 .. "ms"
				end
			end

			if tbl21.players then
				tbl21.players.Text = #Players:GetPlayers() .. "/" .. Players.MaxPlayers
			end
		end

		if flag2 and not flag5 and os.clock() - num1 >= 15 then
			flag5 = true
			num1 = os.clock()
			task.spawn(function()
				if v11 then
					pcall(function()
						v11:InvokeServer()
					end)
				end

				for i = 1, 42 do
					pcall(function()
						v5:InvokeServer(i)
					end)
					task.wait(0.1)
				end

				flag5 = false
			end)
		end

		if flag3 and not flag6 and os.clock() - num2 >= 180 then
			flag6 = true
			num2 = os.clock()
			task.spawn(function()
				for i = 42, 1, -1 do
					pcall(function()
						v4:InvokeServer(i)
					end)
					task.wait(1.5)
				end
				flag6 = false
			end)
		end

		if flag4 and os.clock() - num3 >= 180 then
			task.spawn(function()
				if v6 then
					local v1 = func2()
					local v2 = func3()
					local v3 = tbl1[v2 + 1]

					if v3 and v3 <= v1 then
						local v4 = func6()

						if v4 then
							func7(v4)
							task.wait(0.3)
						end

						pcall(function()
							v6:InvokeServer()
						end)
						num3 = os.clock()
					end
				end
			end)
		end

		if flag and not flag1 and os.clock() - num >= 0.75 then
			task.spawn(function()
				func21()
				pcall(function()
					v1:InvokeServer()
				end)
				task.wait(0.1)
				pcall(function()
					v2:InvokeServer(0.9731334256126336)
				end)
				task.wait(0.1)
				pcall(function()
					v3:InvokeServer()
				end)
				task.wait(0.1)
				local CurrentCamera = workspace.CurrentCamera

				if CurrentCamera and LocalPlayer.Character then
					CurrentCamera.CameraType = Enum.CameraType.Custom
					CurrentCamera.CameraSubject = LocalPlayer.Character:FindFirstChild("Humanoid")
				end

				task.wait(0.4)
				func22()
				num = os.clock()
			end)
		end

		if flag then
			local Character = LocalPlayer.Character
			if Character then
				local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
				if
					HumanoidRootPart
						and (HumanoidRootPart.Position - cFrame.Position).Magnitude > 1.5
				then
					HumanoidRootPart.CFrame = cFrame
				end
			end
		end
	end)
	table.insert(tbl12, connection9)
	local CurrentCamera = workspace.CurrentCamera

	if CurrentCamera then
		local connection10 = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(func44)
		table.insert(tbl12, connection10)
	end

	local connection11 = workspace:GetPropertyChangedSignal("CurrentCamera")
		:Connect(function()
			local CurrentCamera = workspace.CurrentCamera
			if CurrentCamera then
				local connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize")
					:Connect(func44)
				table.insert(tbl12, connection)
				func44()
			end
		end)
	table.insert(tbl12, connection11)
	v26.Destroying:Connect(function()
		for _, v1 in ipairs(tbl12) do
			pcall(function()
				v1:Disconnect()
			end)
		end
		if v47 then
			v47:Destroy()
		end
	end)
	func44()
	func32(v66, true)
	func45(true)
end

func23("NemoHub", "Loaded. Welcome, " .. LocalPlayer.DisplayName, 3.5)
local v78 = func11(
	"Frame",
	{
		Name = "Welcome",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 100,
		Parent = v26
	}
)
local v79, v80, v81 = func15(
	{
		Size = UDim2.fromOffset(420, 300),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Parent = v78
	},
	Ocean.panelTop,
	Ocean.panelBot,
	Ocean.cardLip,
	12,
	6
)
v79.Active = true

local function func46(arg1)
	v81.Color = ColorSequence.new(arg1.panelTop, arg1.panelBot)
	v79.BackgroundColor3 = arg1.cardLip
end

table.insert(tbl11, func46)
func46(Ocean)
local CurrentCamera1 = workspace.CurrentCamera
local num10 = 1

if CurrentCamera1 then
	local ViewportSize = CurrentCamera1.ViewportSize
	num10 = math.clamp(
		math.min((ViewportSize.X - 24) / 420, (ViewportSize.Y - 24) / 300, 1),
		0.5,
		1
	)
end

local v82 = func11("UIScale", {Scale = num10 * 0.8, Parent = v79})
func14(
	{
		Text = "Welcome to NemoHub",
		TextSize = 26,
		Position = UDim2.fromOffset(0, 12),
		Size = UDim2.new(1, 0, 0, 36),
		Parent = v80
	}
)
func14(
	{
		Text = "Hey, " .. LocalPlayer.DisplayName .. "!",
		TextSize = 15,
		TextColor3 = Color3.fromRGB(235, 248, 255),
		Position = UDim2.fromOffset(0, 48),
		Size = UDim2.new(1, 0, 0, 22),
		Parent = v80
	}
)
func11(
	"Frame",
	{
		Size = UDim2.new(1, -40, 0, 3),
		Position = UDim2.fromOffset(20, 78),
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Parent = v80
	}
)
func11(
	"TextLabel",
	{
		Text = "Thanks for using NemoHub! Join our Discord for updates, support and new scripts.",
		Font = Enum.Font.GothamMedium,
		TextSize = 15,
		TextColor3 = Color3.fromRGB(245, 250, 255),
		TextWrapped = true,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(24, 90),
		Size = UDim2.new(1, -48, 0, 44),
		Parent = v80
	}
)
local v83 = func11(
	"TextButton",
	{
		Size = UDim2.new(1, -48, 0, 52),
		Position = UDim2.fromOffset(24, 142),
		BackgroundColor3 = Color3.fromRGB(10, 22, 36),
		Text = "",
		AutoButtonColor = false,
		Parent = v80
	},
	{
		func11("UICorner", {CornerRadius = UDim.new(0, 10)}),
		(func11("UIStroke", {Thickness = 3, Color = color}))
	}
)
func11(
	"TextLabel",
	{
		Text = "DISCORD INVITE",
		Font = Enum.Font.GothamBlack,
		TextSize = 11,
		TextColor3 = Color3.fromRGB(150, 165, 255),
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 5),
		Size = UDim2.new(1, 0, 0, 14),
		Parent = v83
	}
)
func11(
	"TextLabel",
	{
		Text = "discord.gg/hushron",
		Font = Enum.Font.GothamBlack,
		TextSize = 20,
		TextColor3 = Color3.fromRGB(235, 240, 255),
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 20),
		Size = UDim2.new(1, 0, 0, 26),
		Parent = v83
	}
)
local v84, v85 = func15(
	{Size = UDim2.fromOffset(180, 46), Position = UDim2.new(0.5, -192, 0, 214), Parent = v80},
	color1,
	color2,
	color3,
	8,
	5
)
local v86 = func14(
	{Text = "Copy Invite", TextSize = 18, Size = UDim2.fromScale(1, 1), Parent = v85}
)
local v87 = func11(
	"TextButton",
	{Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 5, Parent = v84}
)
local v88, v89 = func15(
	{Size = UDim2.fromOffset(180, 46), Position = UDim2.new(0.5, 12, 0, 214), Parent = v80},
	color4,
	color5,
	color6,
	8,
	5
)
func14({Text = "Close", TextSize = 18, Size = UDim2.fromScale(1, 1), Parent = v89})
local v90 = func11(
	"TextButton",
	{Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 5, Parent = v88}
)
local flag11 = false

local function func47()
	if flag11 then
		return
	end

	flag11 = true
	func13(v78, {BackgroundTransparency = 1}, 0.2)
	local tbl = {Scale = num10 * 0.85}
	func13(v82, tbl, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	task.delay(
		0.22,
		function()
			v78:Destroy()
		end
	)
end

local flag12 = false

local function func48()
	func16(v85)
	local env = getgenv and getgenv() or _G
	local v1 = env.setclipboard or env.toclipboard or env.syn and env.syn.write_clipboard
	local v2 = v1 and pcall(v1, "https://discord.gg/hushron")
	v86.Text = v2 and "Copied!" or "discord.gg/hushron"
	v86.TextSize = v2 and 18 or 12

	if flag12 then
		return
	end

	flag12 = true
	task.delay(
		1.8,
		function()
			flag12 = false
			if v86.Parent then
				v86.Text = "Copy Invite"
				v86.TextSize = 18
			end
		end
	)
end

local connection12 = v87.Activated:Connect(func48)
table.insert(tbl12, connection12)
local connection13 = v83.Activated:Connect(func48)
table.insert(tbl12, connection13)
local connection14 = v90.Activated:Connect(function()
	func16(v89)
	func47()
end)
table.insert(tbl12, connection14)
func13(v78, {BackgroundTransparency = 0.45}, 0.25)
func13(v82, {Scale = num10}, 0.4, Enum.EasingStyle.Back)
