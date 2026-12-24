-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local SettingFolder = ServiceModule.SettingFolder;

function str(p1: number)
    if math.round(p1) == p1 then
        return string.format("%i°", p1);
    end;

    return string.format("%.2f°", p1);
end;

function Update()
    -- upvalues: SettingFolder (copy), ServiceModule (copy)
    local v2 = str(SettingFolder:GetAttribute("RotationIncrement"));
    ServiceModule.PickupGui.Axis.RotationIncrements.TrueAmount.Text = v2;
    ServiceModule.PickupGui.Axis.RotationIncrements.base.Default.Text = v2;
    ServiceModule.PickupGui.Axis.RotationIncrements.base.Ctrl.Text = str(SettingFolder:GetAttribute("CtrlRotationIncrement"));
    ServiceModule.PickupGui.Axis.RotationIncrements.base.Shift.Text = str(SettingFolder:GetAttribute("ShiftRotationIncrement"));
end;

return Update;