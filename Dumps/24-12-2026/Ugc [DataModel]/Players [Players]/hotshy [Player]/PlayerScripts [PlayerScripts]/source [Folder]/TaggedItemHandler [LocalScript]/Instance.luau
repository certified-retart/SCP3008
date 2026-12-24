-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local u1 = 0;
local u2 = {};

local function u4() -- Line: 10
    -- upvalues: CollectionService (copy)
    for _, v in CollectionService:GetTagged("RainbowPart") do
        local v3 = tick() / 14 % 1;
        v.Color = Color3.fromHSV(v3, 0.7, 0.8);
    end;
end;

local u5 = nil;

function GetSauces()
    -- upvalues: u2 (copy), u5 (ref), RunService (copy), u4 (copy)
    local v6 = 0;

    for _, _ in u2 do
        v6 = v6 + 1;
    end;

    if v6 > 0 then
        if not u5 then
            u5 = RunService.Heartbeat:Connect(u4);

            return v6;
        end;
    elseif u5 then
        u5:Disconnect();
        u5 = nil;
    end;

    return v6;
end;

for _, v in CollectionService:GetTagged("RainbowPart") do
    u2[v] = true;
    u1 = GetSauces();
end;

CollectionService:GetInstanceAddedSignal("RainbowPart"):Connect(function(p7: userdata) -- Line: 43
    -- upvalues: u2 (copy), u1 (ref)
    u2[p7] = true;
    u1 = GetSauces();
end);
CollectionService:GetInstanceRemovedSignal("RainbowPart"):Connect(function(p8: userdata) -- Line: 49
    -- upvalues: u2 (copy), u1 (ref)
    u2[p8] = nil;
    u1 = GetSauces();
end);