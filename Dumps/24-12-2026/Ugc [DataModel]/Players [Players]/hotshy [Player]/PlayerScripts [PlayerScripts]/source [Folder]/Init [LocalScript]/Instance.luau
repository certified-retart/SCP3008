-- Decompiled with Potassium's decompiler.

local StarterGui = game:GetService("StarterGui");
local GuiService = game:GetService("GuiService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
LocalPlayer:WaitForChild("PlayerGui");
local UserInputService = game:GetService("UserInputService");
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Health, false);
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, true);
LocalPlayer.CameraMinZoomDistance = 0.5;
LocalPlayer.CameraMaxZoomDistance = 0.5;
LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson;
UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
UserInputService.MouseIconEnabled = false;
local ServiceModule = require(script.Parent:WaitForChild("client").ServiceModule);

function createImage(p1)
    local Decal = Instance.new("Decal");
    Decal.Texture = p1;

    return Decal;
end;

local u2 = {
    createImage("rbxassetid://7124550676"),
    createImage("rbxassetid://7124550597"),
    createImage("rbxassetid://7124550530"),
    createImage("rbxassetid://7124550458"),
    createImage("rbxassetid://7124550395"),
    createImage("rbxassetid://7124550336"),
    createImage("rbxassetid://7124550253"),
    createImage("rbxassetid://7124550173"),
    createImage("rbxassetid://7124550097"),
    createImage("rbxassetid://7124550008"),
    createImage("rbxassetid://7124549911"),
    createImage("rbxassetid://7124549825"),
    createImage("rbxassetid://7124549762"),
    createImage("rbxassetid://7124549700"),
    createImage("rbxassetid://7124549635"),
    createImage("rbxassetid://7124549527")
};
local ContentProvider = game:GetService("ContentProvider");
local FootstepSounds = game:GetService("ReplicatedStorage"):WaitForChild("FootstepSounds");

for _, descendant in pairs(FootstepSounds:GetDescendants()) do
    if descendant:IsA("Sound") then
        table.insert(u2, descendant);
    end;
end;

task.defer(function() -- Line: 57
    -- upvalues: ContentProvider (copy), u2 (copy)
    local os_clock_ret = os.clock();
    ContentProvider:PreloadAsync(u2);

    if game:GetService("RunService"):IsStudio() then
        print(string.format("Footstep content loaded in: %.2f seconds", os.clock() - os_clock_ret));
    end;
end);
local LastInputType = UserInputService:GetLastInputType();
local v3 = UserInputService.KeyboardEnabled and not GuiService:IsTenFootInterface() and "PC" or (LastInputType == Enum.UserInputType.Touch and (UserInputService.TouchEnabled and not (UserInputService.KeyboardEnabled or UserInputService.MouseEnabled)) and "Mobile" or ((GuiService:IsTenFootInterface() or UserInputService.TouchEnabled and UserInputService.GamepadEnabled) and "Console" or nil));
local u4 = true;

function FireFocused(p5)
    -- upvalues: u4 (ref)
    if p5 == u4 then
        return;
    end;

    u4 = p5;
    game.ReplicatedStorage.Remotes.Communication:FireServer("ToggleAFK", {
        Data = p5
    });
end;

UserInputService.WindowFocused:Connect(function() -- Line: 90
    FireFocused(true);
end);
UserInputService.WindowFocusReleased:Connect(function() -- Line: 94
    FireFocused(false);
end);
FireFocused(true);
game.ReplicatedStorage.Remotes.Communication:FireServer("RequestPlatform", {
    Platform = v3
});

if v3 == "Mobile" then
    ServiceModule.SettingFolder:SetAttribute("GlobalShadows", false);
    ServiceModule.SettingFolder:SetAttribute("PickupHighlights", false);
end;