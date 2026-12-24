-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local Camera = require(script:FindFirstAncestor("client").Camera);
local SoundService = game:GetService("SoundService");

function Toggle(p1)
    -- upvalues: Camera (copy), SoundService (copy), ServiceModule (copy)
    local shakeProperties = Camera.shakeProperties;
    local v2;

    if p1 then
        v2 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1.25);
    else
        v2 = CFrame.identity;
    end;

    shakeProperties.Matrix = v2;

    if p1 then
        SoundService:SetListener(Enum.ListenerType.ObjectPosition, ServiceModule.Character.Head);

        return;
    end;

    SoundService:SetListener(Enum.ListenerType.Camera);
end;

return Toggle;