local function PreventCopy(input)
    local output = ""
    for i = 1, #input do
        output = output .. string.char(string.byte(input, i) + (i % 2 == 0 and 1 or -1))
    end
    return output
end

local obfuscatedCode = PreventCopy([==[
-- Summertino Brainrot Exploit Menu (Lua, Roblox exploit)
-- Obfuscated to prevent casual copying

local k = loadstring(game:HttpGet(PreventCopy("hxxps://raw.githubusercontent.com/violin-s-vape/Krnl-Libs/main/Krnl.lua")))()

local l = k:Window(PreventCopy("Summertino Brainrot Menu"))
local t1 = l:Tab(PreventCopy("Brainrot Rolls"))
local t2 = l:Tab(PreventCopy("Character"))
local t3 = l:Tab(PreventCopy("Settings"))

local b = {
    PreventCopy("rbxassetid://1234567890"),
    PreventCopy("rbxassetid://9876543210"),
    PreventCopy("rbxassetid://1111111111"),
    PreventCopy("rbxassetid://2222222222"),
    PreventCopy("rbxassetid://3333333333"),
    PreventCopy("rbxassetid://4444444444"),
    PreventCopy("rbxassetid://5555555555"),
    PreventCopy("rbxassetid://6666666666")
}

local function f1()
    local p = game.Players.LocalPlayer
    local m = p:GetMouse()
    mouse1click()
end

local function f2()
    local p = game.Players.LocalPlayer
    local c = p.Character
    if c then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then
            h:LoadAnimation(game:GetService("ReplicatedStorage").Animations.Bark):Play()
        end
    end
end

local function f3(i)
    local a = {
        [1] = "RollBrainrot",
        [2] = {
            ["id"] = i
        }
    }
    game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(unpack(a))
end

t1:Button(PreventCopy("Roll Angry BARK"), function()
    f3(b[1])
end)

t1:Button(PreventCopy("Roll Sad CLICK"), function()
    f3(b[2])
end)

t1:Button(PreventCopy("Roll Brainrot EVOLVED"), function()
    f3(b[3])
end)

t1:Button(PreventCopy("Roll Omega CLICK"), function()
    f3(b[4])
end)

t1:Button(PreventCopy("Roll Delta BARK"), function()
    f3(b[5])
end)

t1:Button(PreventCopy("Roll Brainrot 6"), function()
    f3(b[6])
end)

t1:Button(PreventCopy("Roll Brainrot ULTRA"), function()
    f3(b[8])
end)

t1:Slider(PreventCopy("Custom Brainrot ID"), {min = 0, max = 9999999999, default = 0}, function(v)
    if v >= 0 then
        f3(PreventCopy("rbxassetid://") .. tostring(v))
    end
end)

t2:Button(PreventCopy("Infinite Jump"), function()
    game:GetService("UserInputService").JumpRequest:connect(function()
        game.Players.LocalPlayer.Character.Humanoid:ChangeState("Jumping")
    end)
end)

t2:Button(PreventCopy("Walkspeed 100"), function()
    local p = game.Players.LocalPlayer
    local c = p.Character
    if c then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then
            h.WalkSpeed = 100
        end
    end
end)

t3:Button(PreventCopy("Rejoin Game"), function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)

t3:Button(PreventCopy("Server Hop"), function()
    local h = game:GetService("HttpService")
    local s = h:GetAsync(PreventCopy("hxxps://games.roblox.com/v1/games/") .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
    local d = h:JSONDecode(s)
    if #d.data > 0 then
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, d.data[math.random(1, #d.data)].id, game.Players.LocalPlayer)
    end
end)
]==])

loadstring(obfuscatedCode)()
