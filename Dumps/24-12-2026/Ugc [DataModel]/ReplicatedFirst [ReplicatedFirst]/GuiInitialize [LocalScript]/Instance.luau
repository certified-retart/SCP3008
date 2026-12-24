-- Decompiled with Potassium's decompiler.

print("Hello! This is the developer console.\nPlease report any possible errors that appear here, sending screenshots from here onwards.\n");

for _, descendant in script.Parent.GUI:GetDescendants() do
    if descendant:IsA("BaseScript") then
        descendant.Disabled = true;
    end;
end;

local GUI = script.Parent.GUI;
local VREnabled = game:GetService("VRService").VREnabled;
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");

function PortGui(p1: userdata)
    -- upvalues: PlayerGui (copy)
    for _, child in p1:GetChildren() do
        local v2 = child:Clone();
        v2.Parent = PlayerGui;

        for _, descendant in v2:GetDescendants() do
            if descendant:IsA("BaseScript") then
                descendant.Disabled = false;
            end;
        end;
    end;
end;

if VREnabled then
    PortGui(GUI.VR);
else
    PortGui(GUI.NonVR);
end;

PlayerGui.DescendantAdded:Connect(function(p3: userdata) -- Line: 33
    if p3:IsA("BaseScript") then
        p3.Disabled = false;
    end;
end);