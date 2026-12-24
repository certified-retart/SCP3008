-- Decompiled with Potassium's decompiler.

local Lighting = game:GetService("Lighting");

function Toggle(p1)
    -- upvalues: Lighting (copy)
    Lighting.GlobalShadows = p1;
end;

return Toggle;