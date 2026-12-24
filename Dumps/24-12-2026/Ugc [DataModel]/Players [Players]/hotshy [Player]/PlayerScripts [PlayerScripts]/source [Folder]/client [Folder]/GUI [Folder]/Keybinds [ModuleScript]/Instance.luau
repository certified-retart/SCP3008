-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local UserInputService = game:GetService("UserInputService");
local SettingFolder = ServiceModule.SettingFolder;
local PcKeybinds = ServiceModule.PlayerInfo.PcKeybinds;
local Menus = ServiceModule.TopBar.Menus;
local PickupGui = ServiceModule.MainGui.PickupGui;
local Axis = PickupGui.Axis;
local PcHold = PickupGui.PcHold;
local u2 = {
    Stringify = function(p1) -- Line: 13, Name: Stringify
        -- upvalues: UserInputService (copy)
        if typeof(p1) == "string" then
            p1 = Enum.KeyCode[p1];
        end;

        local StringForKeyCode = UserInputService:GetStringForKeyCode(p1);

        if #StringForKeyCode <= 0 then
            StringForKeyCode = string.sub(p1.Name, 1, 1);
        end;

        return StringForKeyCode;
    end
};

function u2.UpdateKeybindGuis() -- Line: 22
    -- upvalues: SettingFolder (copy), PcKeybinds (copy), Menus (copy), u2 (copy), Axis (copy), PcHold (copy)
    SettingFolder:GetAttribute("RotationIncrement");
    SettingFolder:GetAttribute("ShiftRotationIncrement");
    SettingFolder:GetAttribute("CtrlRotationIncrement");
    local Attribute = PcKeybinds:GetAttribute("Rotate");
    local Attribute2 = PcKeybinds:GetAttribute("AxisX");
    local Attribute3 = PcKeybinds:GetAttribute("AxisY");
    local Attribute4 = PcKeybinds:GetAttribute("AxisZ");
    Menus.Mod.PcControl.Text = u2.Stringify(PcKeybinds:GetAttribute("OpenMod"));
    Menus.Extras.PcControl.Text = u2.Stringify(PcKeybinds:GetAttribute("OpenExtras"));
    Menus.Settings.PcControl.Text = u2.Stringify(PcKeybinds:GetAttribute("OpenSettings"));
    Menus.Inventory.PcControl.Text = u2.Stringify(PcKeybinds:GetAttribute("OpenInventory"));
    Axis.RotationIncrements.base.Reset.Text = string.format("%s to RESET", u2.Stringify(Attribute));
    Axis.Reset.PcControl.Text = string.format("CTRL+\nSHIFT+\n%s", u2.Stringify(Attribute));
    Axis.X_Axis.ControlList.PcControl.Text = u2.Stringify(Attribute2);
    Axis.Y_Axis.ControlList.PcControl.Text = u2.Stringify(Attribute3);
    Axis.Z_Axis.ControlList.PcControl.Text = u2.Stringify(Attribute4);
    PcHold.Drop.Text = string.format("<b>%s</b> - Drop", u2.Stringify(PcKeybinds:GetAttribute("MainInteract")));
    PcHold.Throw.Text = string.format("Hold <b>%s</b> - Throw", u2.Stringify(PcKeybinds:GetAttribute("SecondInteract")));
    PcHold.Rotate.Text = string.format("<b>%s</b> - Rotate", u2.Stringify(Attribute));
    PcHold.BringIn.Text = string.format("<b>%s</b> - Reduce Reach", u2.Stringify(PcKeybinds:GetAttribute("ZoomItemIn")));
    PcHold.BringOut.Text = string.format("<b>%s</b> - Extend Reach", u2.Stringify(PcKeybinds:GetAttribute("ZoomItemOut")));
end;

function u2.GetSetOfKeys() -- Line: 55
    return {
        Enum.KeyCode.A,
        Enum.KeyCode.B,
        Enum.KeyCode.C,
        Enum.KeyCode.D,
        Enum.KeyCode.E,
        Enum.KeyCode.F,
        Enum.KeyCode.G,
        Enum.KeyCode.H,
        Enum.KeyCode.I,
        Enum.KeyCode.J,
        Enum.KeyCode.K,
        Enum.KeyCode.L,
        Enum.KeyCode.M,
        Enum.KeyCode.N,
        Enum.KeyCode.O,
        Enum.KeyCode.P,
        Enum.KeyCode.Q,
        Enum.KeyCode.R,
        Enum.KeyCode.S,
        Enum.KeyCode.T,
        Enum.KeyCode.U,
        Enum.KeyCode.V,
        Enum.KeyCode.W,
        Enum.KeyCode.X,
        Enum.KeyCode.Y,
        Enum.KeyCode.Z,
        Enum.KeyCode.One,
        Enum.KeyCode.Two,
        Enum.KeyCode.Three,
        Enum.KeyCode.Four,
        Enum.KeyCode.Five,
        Enum.KeyCode.Six,
        Enum.KeyCode.Seven,
        Enum.KeyCode.Eight,
        Enum.KeyCode.Nine,
        Enum.KeyCode.Zero,
        Enum.KeyCode.LeftShift,
        Enum.KeyCode.LeftControl,
        Enum.KeyCode.RightShift,
        Enum.KeyCode.RightControl
    };
end;

return u2;