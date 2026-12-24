-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u1 = nil;
local u2 = nil;
local TimeSettings = ReplicatedStorage.ServerSettings.TimeSettings;
local u3 = TimeSettings:GetAttribute("TimeState") == "Blizzard";
local u4 = TimeSettings:GetAttribute("BlizzardDirection") or Enum.NormalId.Left;
local u5 = {
    [Enum.NormalId.Left] = 1,
    [Enum.NormalId.Right] = 1,
    [Enum.NormalId.Back] = 0,
    [Enum.NormalId.Front] = 0
};
local u6 = {
    [Enum.NormalId.Left] = Enum.NormalId.Right,
    [Enum.NormalId.Right] = Enum.NormalId.Left,
    [Enum.NormalId.Back] = Enum.NormalId.Front,
    [Enum.NormalId.Front] = Enum.NormalId.Back
};

function CheckForBlizzard()
    -- upvalues: u2 (ref), u3 (ref), TimeSettings (copy)
    if not u2 then
        return;
    end;

    u3 = TimeSettings:GetAttribute("TimeState") == "Blizzard";
    u2.Blizzard.Particle.Enabled = u3;
end;

function UpdateBlizzard()
    -- upvalues: TimeSettings (copy), u6 (copy), u4 (ref), u2 (ref), u5 (copy)
    local Attribute = TimeSettings:GetAttribute("BlizzardDirection");
    local v7 = u6[Attribute];
    u4 = Attribute;

    if u2 then
        if u5[Attribute] == 1 then
            u2.Blizzard.Size = Vector3.new(1, 44, 50);
        else
            u2.Blizzard.Size = Vector3.new(50, 44, 1);
        end;

        u2.Blizzard.Particle.EmissionDirection = v7;
    end;
end;

function CharacterAdded(u8: userdata)
    -- upvalues: u2 (ref), ReplicatedStorage (copy), u1 (ref), RunService (copy), u4 (ref)
    if not u2 then
        u2 = ReplicatedStorage.Prefab.Snowfall:Clone();
        u2.Parent = workspace;
        CheckForBlizzard();
        UpdateBlizzard();
    end;

    u1 = RunService.PostSimulation:Connect(function() -- Line: 60
        -- upvalues: u8 (copy), u2 (ref), u4 (ref)
        local HumanoidRootPart = u8:FindFirstChild("HumanoidRootPart");

        if not HumanoidRootPart then
            return;
        end;

        u2.Blizzard.CFrame = CFrame.new(HumanoidRootPart.Position + Vector3.FromNormalId(u4) * 50);
        u2.Blizzard.AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;
    end);
    u8.AncestryChanged:Connect(function(p9: userdata, p10: userdata) -- Line: 66
        -- upvalues: u1 (ref)
        if p9:IsDescendantOf(workspace) then
            return;
        end;

        if u1 then
            u1:Disconnect();
            u1 = nil;
        end;
    end);
end;

LocalPlayer.CharacterAdded:Connect(CharacterAdded);

if LocalPlayer.Character then
    CharacterAdded(LocalPlayer.Character);

    return;
end;

TimeSettings:GetAttributeChangedSignal("TimeState"):Connect(CheckForBlizzard);
TimeSettings:GetAttributeChangedSignal("BlizzardDirection"):Connect(UpdateBlizzard);