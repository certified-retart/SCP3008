-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");
local u1 = true;
local u2 = nil;

local function ReverbUpdated() -- Line: 5
    -- upvalues: SoundService (copy), u1 (ref)
    if not u1 and SoundService.AmbientReverb ~= Enum.ReverbType.NoReverb then
        SoundService.AmbientReverb = Enum.ReverbType.NoReverb;
    end;
end;

function Toggle(p3)
    -- upvalues: u2 (ref), SoundService (copy), ReverbUpdated (copy), u1 (ref)
    if p3 then
        if not u2 then
            u2 = SoundService:GetPropertyChangedSignal("AmbientReverb"):Connect(ReverbUpdated);
        end;
    elseif u2 then
        u2:Disconnect();
        u2 = nil;
    end;

    u1 = p3;
    local v4;

    if p3 then
        v4 = Enum.ReverbType.Arena;
    else
        v4 = Enum.ReverbType.NoReverb;
    end;

    SoundService.AmbientReverb = v4;
end;

u2 = SoundService:GetPropertyChangedSignal("AmbientReverb"):Connect(ReverbUpdated);

return Toggle;