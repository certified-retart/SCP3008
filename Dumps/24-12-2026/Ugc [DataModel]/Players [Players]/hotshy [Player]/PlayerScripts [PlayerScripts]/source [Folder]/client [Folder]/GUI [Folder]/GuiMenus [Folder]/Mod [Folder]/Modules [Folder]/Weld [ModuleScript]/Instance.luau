-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
require(ModParents.PopupGuis.ColorGui);
require(ModParents.PopupGuis.ConfirmationGui);
local u1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if u1.Frame then
    u1.BeginSelection = false;
    u1.BeginningModel = nil;
    u1.EndModel = nil;

    function CancelSelection()
        -- upvalues: u1 (copy), ModParents (copy)
        u1.BeginSelection = false;
        u1.BeginningModel = nil;
        u1.EndModel = nil;
        ModParents.Communication:CreateScreenMessage("Welding cancelled.", Color3.new(1, 1, 1), 0.2);
    end;

    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 24
            -- upvalues: u1 (copy), ModParents (copy)
            if u1.BeginSelection == false then
                local Model = ModParents:GetModel();

                if not Model then
                    return;
                end;

                u1.BeginningModel = Model;
                ModParents.Communication:CreateScreenMessage(string.format("Object (%s) selected.", ModParents:GetDisplay(Model)), Color3.new(1, 1, 1), 0.2);
            else
                local Model = ModParents:GetModel();

                if not Model then
                    return;
                end;

                u1.EndModel = Model;

                if u1.BeginningModel and u1.EndModel then
                    local v2 = {
                        Object1 = u1.BeginningModel,
                        Object2 = u1.EndModel
                    };
                    ModParents:FireEvent("Weld", v2);
                    ModParents.Communication:CreateScreenMessage(string.format("Objects (%s + %s) welded.", ModParents:GetDisplay(v2.Object1), ModParents:GetDisplay(v2.Object2)), Color3.new(1, 1, 0), 0.2);
                end;
            end;

            u1.BeginSelection = not u1.BeginSelection;
        end,

        [Enum.UserInputType.MouseButton2] = CancelSelection
    };

    return u1;
end;

warn("Module does not exist for page");