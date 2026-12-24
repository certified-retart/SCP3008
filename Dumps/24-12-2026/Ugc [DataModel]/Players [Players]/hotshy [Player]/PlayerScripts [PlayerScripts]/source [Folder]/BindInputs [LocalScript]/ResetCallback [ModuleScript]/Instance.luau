-- Decompiled with Potassium's decompiler.

local ResetBind = script.Parent:WaitForChild("ResetBind");
local LocalPlayer = game.Players.LocalPlayer;
local u1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait();
local Communication = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Communication");

function CharacterAdded(p2)
    -- upvalues: u1 (ref)
    u1 = p2;
end;

LocalPlayer.CharacterAdded:Connect(CharacterAdded);
ResetBind.Event:Connect(function() -- Line: 14
    -- upvalues: u1 (ref), Communication (copy)
    if not u1 then
        return;
    end;

    Communication:FireServer("KillMe", {});
end);

return {};