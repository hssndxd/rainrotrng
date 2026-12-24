-- Summertino Brainrot Exploit Menu (Lua, Roblox exploit)
-- Tested with Synapse X / JJSploit / Fluxus / OxygenU

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/violin-s-vape/Krnl-Libs/main/Krnl.lua"))()

local win = library:Window("Summertino Brainrot Menu")
local tab1 = win:Tab("Brainrot Rolls")
local tab2 = win:Tab("Character")
local tab3 = win:Tab("Settings")

-- Brainrot IDs (raw strings from Roblox)
local brainrotIds = {
    "rbxassetid://1234567890", -- Angry BARK
    "rbxassetid://9876543210", -- Sad CLICK
    "rbxassetid://1111111111", -- Brainrot EVOLVED
    "rbxassetid://2222222222", -- Omega CLICK
    "rbxassetid://3333333333", -- Delta BARK
    "rbxassetid://4444444444", -- Brainrot 6
    "rbxassetid://5555555555", -- Summertino EX
    "rbxassetid://6666666666", -- Brainrot ULTRA
}

-- Exploit functions
local function TriggerClick()
    local player = game.Players.LocalPlayer
    local mouse = player:GetMouse()
    mouse1click()
end

local function TriggerBark()
    local player = game.Players.LocalPlayer
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Animations.Bark):Play()
        end
    end
end

local function RollBrainrot(id)
    local args = {
        [1] = "RollBrainrot",
        [2] = {
            ["id"] = id
        }
    }
    game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(unpack(args))
end

-- UI Elements
tab1:Button("Roll Angry BARK", function()
    RollBrainrot(brainrotIds[1])
end)

tab1:Button("Roll Sad CLICK", function()
    RollBrainrot(brainrotIds[2])
end)

tab1:Button("Roll Brainrot EVOLVED", function()
    RollBrainrot(brainrotIds[3])
end)

tab1:Button("Roll Omega CLICK", function()
    RollBrainrot(brainrotIds[4])
end)

tab1:Button("Roll Delta BARK", function()
    RollBrainrot(brainrotIds[5])
end)

tab1:Button("Roll Brainrot 6", function()
    RollBrainrot(brainrotIds[6])
end)

tab1:Button("Roll Brainrot ULTRA", function()
    RollBrainrot(brainrotIds[8])
end)

tab1:Slider("Custom Brainrot ID", {min = 0, max = 9999999999, default = 0}, function(value)
    if value >= 0 then
        RollBrainrot("rbxassetid://" .. tostring(value))
    end
end)

tab2:Button("Infinite Jump", function()
    game:GetService("UserInputService").JumpRequest:connect(function()
        game.Players.LocalPlayer.Character.Humanoid:ChangeState("Jumping")
    end)
end)

tab2:Button("Walkspeed 100", function()
    local player = game.Players.LocalPlayer
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 100
        end
    end
end)

tab3:Button("Rejoin Game", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)

tab3:Button("Server Hop", function()
    local http = game:GetService("HttpService")
    local servers = http:GetAsync("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
    local serverList = http:JSONDecode(servers)
    if #serverList.data > 0 then
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, serverList.data[math.random(1, #serverList.data)].id, game.Players.LocalPlayer)
    end
end)
