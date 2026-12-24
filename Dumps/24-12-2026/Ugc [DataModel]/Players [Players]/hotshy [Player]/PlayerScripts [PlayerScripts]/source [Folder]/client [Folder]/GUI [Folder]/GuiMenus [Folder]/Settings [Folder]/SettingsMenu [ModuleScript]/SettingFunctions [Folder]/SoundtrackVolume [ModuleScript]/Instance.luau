-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");

function Toggle(p1)
    -- upvalues: SoundService (copy)
    SoundService.Master.Soundtrack.Volume = p1;
    SoundService.ScreenMusic.Volume = p1;
end;

return Toggle;