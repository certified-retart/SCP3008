-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");

function Toggle(p1)
    -- upvalues: SoundService (copy)
    SoundService.Master.Environment.InteractSounds.Volume = p1 and 1 or 0;
end;

return Toggle;