-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
require(ModParents.PopupGuis.ColorGui);
require(ModParents.PopupGuis.ConfirmationGui);
local v1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if v1.Frame then
    v1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 12
            -- upvalues: ModParents (copy)
            local Model = ModParents:GetModel();

            if not Model then
                return;
            end;

            ModParents.Communication:CreateScreenMessage(string.format("%s deleted.", ModParents:GetDisplay(Model)), Color3.new(1, 1, 1), 0.2);
            ModParents:FireEvent("Destroy", {
                Model = Model
            });
        end
    };

    return v1;
end;

warn("Module does not exist for page");