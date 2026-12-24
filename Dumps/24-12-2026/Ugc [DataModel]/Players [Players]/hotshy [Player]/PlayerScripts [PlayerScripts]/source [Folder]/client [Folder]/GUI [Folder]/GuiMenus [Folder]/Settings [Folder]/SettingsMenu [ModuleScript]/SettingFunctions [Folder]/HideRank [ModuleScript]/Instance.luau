-- Decompiled with Potassium's decompiler.

local Communication = game:GetService("ReplicatedStorage").Remotes.Communication;
local Rank = require(game:GetService("ReplicatedStorage").Modules.Rank);
local LocalPlayer = game:GetService("Players").LocalPlayer;

function Update(p1)
    -- upvalues: Rank (copy), LocalPlayer (copy), Communication (copy)
    if Rank:GetGroupRank(LocalPlayer) < 150 then
        return;
    end;

    Communication:FireServer("HideRank", {
        Hide = p1
    });
end;

return Update;