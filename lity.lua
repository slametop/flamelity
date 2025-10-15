local Fatality = loadstring(game:HttpGet("https://raw.githubusercontent.com/4lpaca-pin/Fatality/refs/heads/main/src/source.luau"))();
local Notification = Fatality:CreateNotifier();

Fatality:Loader({
	Name = "FLAMELITY",
	Duration = 2
});

Notification:Notify({
	Title = "FLAMELITY",
	Content = "Hello, "..game.Players.LocalPlayer.DisplayName..' Welcome back!',
	Icon = "clipboard"
})

local Window = Fatality.new({
	Name = "FLAMELITY",
	Scale = UDim2.new(0, 755, 0, 499),
	Keybind = "Insert",
	Expire = "today(:",
});

  _G.autoTap = true
  _G.autoRebirth = true
  _G.auto500mRebirth = true

  function equipBest()
  game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("UnequipAll"):InvokeServer()
  game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("EquipBest"):InvokeServer()
  end

  function unequipAll()
  game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("UnequipAll"):InvokeServer()
  end

  function autoTap()
  while _G.autoTap == true do
    game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Tap"):FireServer()
    task.wait(0000000000000000.1)
  end
  end

  function autoRebirth()
  while _G.autoRebirth == true do
    local args = {
	1
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(00000000000000000.1)
  end
  end

  function auto500mRebirth()
  while _G.auto500mRebirth == true do
    local args = {
	15
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(00000000000000000.1)
  end
  end

local farm = Window:AddMenu({
	Name = "Auto Farm",
	Icon = "skull"
})

local play = Window:AddMenu({
	Name = "Player",
	Icon = "target"
})

local misc = Window:AddMenu({
	Name = "Miscellaneous",
	Icon = "settings"
})

local farmsection = farm:AddSection({
		Position = 'left',
		Name = "Auto Farm"
	});
	
local playsection = play:AddSection({
		Position = 'left',
		Name = "Player"
	});
	
local miscsection = misc:AddSection({
		Position = 'left',
		Name = "Misc"
	});

playsection:AddSlider({
	Name = "Speed",
	Min = 0,
	Max = 350,
	Round = 10,
	Default = 10,
	Callback = function(s)
       game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
	end,
})

miscsection:AddButton({
	Name = "Equip Best Pets",
	Callback = function()
       equipBest()
	end,
})

miscsection:AddButton({
	Name = "Unequip All Pets",
	Callback = function()
       unequipAll()
	end,
})

farmsection:AddToggle({
	Name = "Auto Taps",
	Default = false,
	Option = false,
	Callback = function(value)
		_G.autoTap = value
        autoTap()
	end,
})

farmsection:AddToggle({
	Name = "Auto Rebirth",
	Default = false,
	Option = false,
	Callback = function(value)
		_G.autoRebirth = value
        autoRebirth()
	end,
})

farmsection:AddToggle({
	Name = "Auto 500M Rebirth",
	Default = false,
	Option = false,
	Callback = function(value)
		_G.auto500mRebirth = value
        auto500mRebirth()
	end,
})

playsection:AddButton({
	Name = "TP To First Location",
	Callback = function()
       workspace.lingg123321.HumanoidRootPart.CFrame = workspace.Eggs["Basic Egg"].EggModel.Egg.CFrame
	end,
})
