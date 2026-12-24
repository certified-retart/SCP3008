-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");

function Toggle(p1)
    -- upvalues: SoundService (copy)
    SoundService.Master.Environment.Volume = p1;
end;

return Toggle;