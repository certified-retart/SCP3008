-- Decompiled with Potassium's decompiler.

local Warnings = require(script.Parent.ServiceModule).MainGui.Menus.Extras.Warnings;
local u1 = {};
local u2 = {
    warning = 0,
    errors = 0
};
local LogService = game:GetService("LogService");

function u1.AddWarning(p3) -- Line: 12
    -- upvalues: u2 (copy), Warnings (copy)
    local v4 = u2;
    v4.warning = v4.warning + 1;
    Warnings.Warning.Amount.Text = u2.warning;
end;

function u1.AddError(p5) -- Line: 17
    -- upvalues: u2 (copy), Warnings (copy)
    local v6 = u2;
    v6.errors = v6.errors + 1;
    Warnings.Error.Amount.Text = u2.errors;
end;

LogService.MessageOut:Connect(function(p7: string, p8: any) -- Line: 23
    -- upvalues: u1 (copy)
    if p7:find("sound data") then
        return;
    end;

    if p8 == Enum.MessageType.MessageWarning then
        u1:AddWarning();

        return;
    end;

    if p8 == Enum.MessageType.MessageError then
        u1:AddError();
    end;
end);

return u1;