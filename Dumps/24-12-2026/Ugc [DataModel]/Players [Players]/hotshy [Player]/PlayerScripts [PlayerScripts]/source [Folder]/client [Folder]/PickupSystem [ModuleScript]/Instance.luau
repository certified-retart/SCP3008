-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.Gui = require(script.Gui);
    v2.System = require(script.System);

    return v2;
end;

function u1.GetGui(p3) -- Line: 11
    return p3.Gui;
end;

function u1.GetSystem(p4) -- Line: 15
    return p4.System;
end;

return u1.new();