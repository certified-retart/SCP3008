-- Decompiled with Potassium's decompiler.

local PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui;
local StarterGui = game:GetService("StarterGui");
local CollectionService = game:GetService("CollectionService");
PlayerGui:WaitForChild("MainGui");
local u1 = false;

function TogglePictureMode()
    -- upvalues: u1 (ref), PlayerGui (copy), StarterGui (copy), CollectionService (copy)
    u1 = not u1;
    local v2 = not u1;
    PlayerGui.MainGui.Enabled = v2;
    PlayerGui.MainGui.Menus.Enabled = v2;
    PlayerGui.MainGui.TopBar.Enabled = v2;
    PlayerGui.Crosshair.Enabled = v2;
    PlayerGui.MainGui.PickupGui.Enabled = v2;
    PlayerGui.Playerlist.Enabled = v2;
    PlayerGui.TopBar.Enabled = v2;
    PlayerGui.Waypoints.Enabled = v2;
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v2);
    StarterGui:SetCore("ChatActive", v2);

    for _, v in CollectionService:GetTagged("PLAYER_head") do
        local Nametag = v:FindFirstChild("Nametag");

        if Nametag then
            Nametag.Enabled = v2;
        end;
    end;
end;

CollectionService:GetInstanceAddedSignal("PLAYER_head"):Connect(function(p3: userdata) -- Line: 29
    -- upvalues: u1 (ref)
    local Nametag = p3:WaitForChild("Nametag", 2);

    if Nametag then
        Nametag.Enabled = not u1;
    end;
end);

return TogglePictureMode;