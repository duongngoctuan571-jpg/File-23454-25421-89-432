local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

getgenv().Config = {
    AutoFarm = false,
    WalkSpeed = 16,
    JumpPower = 50,
    InfiniteJump = false
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function ApplyPhysic()
    local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local Hum = Character:FindFirstChildOfClass("Humanoid")
    if Hum then
        Hum.WalkSpeed = getgenv().Config.WalkSpeed
        Hum.JumpPower = getgenv().Config.JumpPower
    end
end

game:GetService("UserInputService").JumpRequest:Connect(function()
    if getgenv().Config.InfiniteJump then
        local Character = LocalPlayer.Character
        if Character and Character:FindFirstChildOfClass("Humanoid") then
            Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
        end
    end
end)

local Window = Rayfield:CreateWindow({
   Name = "Premium Script Hub | TanPhatHub",
   LoadingTitle = "Đang tải hệ thống...",
   LoadingSubtitle = "by TanPhatub",
   ConfigurationSaving = {
      Enabled = true,
      FileName = "MyScriptConfig"
   }
})

-- TAB: CHÍNH (MAIN)
local MainTab = Window:CreateTab("Fix Lag", 4483362458)

MainTab:CreateSection("Fix Lag")

MainTab:CreateButton({
	Name = "Fix lag v1",
	Callback = function(Value)
		
for _, v in pairs(game:GetDescendants()) do
    if v:IsA("BasePart") then
        v.Material = Enum.Material.Plastic 
        v.CastShadow = false                
    elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
        v.Enabled = false                   
    end
end

settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end,
})

local T1 = Window:CreateTab("Blox Fruit", 4483362458)

T1:CreateButton({
	Name = "Quantum Hub",
	Callback = function(Value)
		loadstring(game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua"))()
	end,
})

T1:CreateButton({
	Name = "Ronix",
	Callback = function(Value)
		loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/fda9babd071d6b536a745774b6bc681c.lua"))()
	end,
})

T1:CreateButton({
	Name = "Blue X Hub (FindFruits)",
	Callback = function(Value)
		getgenv().Config = {
 			["Misc"] = {
 			["RandomFruits"] = true,
 			["BlackScreen"] = false,
 			}
		}
		loadstring(game:HttpGet("https://raw.githubusercontent.com/Dev-BlueX/BlueX-Hub/refs/heads/main/FindFruits.lua"))()
	end,
})

T1:CreateButton({
	Name = "Speed Hub X",
	Callback = function(Value)
		loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua"))()
	end,
})

T1:CreateButton({
	Name = "Zinner Hub",
	Callback = function(Value)
		getgenv().Team = "Pirates"
		loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangNguyenk8/Roblox/refs/heads/main/BF-Main.luau"))()
	end,
})

T1:CreateButton({
	Name = "NanaTV Hub",
	Callback = function(Value)
		loadstring(game:HttpGet("https://raw.githubusercontent.com/NaNacuti/nanabeo/refs/heads/main/NaNaTVHub.lua"))()
	end,
})

T1:CreateSection("Xeter hub")

T1:CreateButton({
	Name = "Xeter hub v1",
	Callback = function(Value)
		getgenv().Version = "V1"
		getgenv().Team = "Marines"
		loadstring(game:HttpGet("https://raw.githubusercontent.com/TlDinhKhoi/Xeter/refs/heads/main/Main.lua"))()
	end,
})

T1:CreateButton({
	Name = "Xeter hub v2",
	Callback = function(value)
		getgenv().Version = "V2"
		getgenv().Team = "Marines"
		loadstring(game:HttpGet("https://raw.githubusercontent.com/TlDinhKhoi/Xeter/refs/heads/main/Main.lua"))()
	end,
})

T1:CreateButton({
	Name = "Xeter hub v3",
	Callback = function(Value)
		getgenv().Version = "V3"
		getgenv().Team = "Marines"
		loadstring(game:HttpGet("https://raw.githubusercontent.com/TlDinhKhoi/Xeter/refs/heads/main/Main.lua"))()
	end,
})

T1:CreateButton({
	Name = "Xeter hub v4",
	Callback = function(Value)
		getgenv().Version = "V4"
		getgenv().Team = "Marines"
		loadstring(game:HttpGet("https://raw.githubusercontent.com/TlDinhKhoi/Xeter/refs/heads/main/Main.lua"))()
	end,
})

local T2 = Window:CreateTab("Sailor Piece",  4483362458)

T2:CreateButton({
	Name = "PusarX",
	Callback = function(Value)
		loadstring(game:HttpGet("https://raw.githubusercontent.com/Estevansit0/KJJK/refs/heads/main/PusarX-loader.lua"))()
	end,
})

Rayfield:Notify({
   Title = "Loading successful!",
   Content = "By TanPhatHub",
   Duration = 5,
   Image = 4483362458,
})
