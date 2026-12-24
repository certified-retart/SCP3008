-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
require(ModParents.PopupGuis.ColorGui);
require(ModParents.PopupGuis.ConfirmationGui);
local u1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if u1.Frame then
    u1.Anchored = true;

    function ToggleAnchored()
        -- upvalues: u1 (copy)
        u1.Anchored = not u1.Anchored;
        local v2;

        if u1.Anchored then
            v2 = Vector2.xAxis * 50;
        else
            v2 = Vector2.zero;
        end;

        u1.Frame.Main.Input.ImageRectOffset = v2;
    end;

    u1.Frame.Main.Input.Activated:Connect(ToggleAnchored);
    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 22
            -- upvalues: ModParents (copy), u1 (copy)
            local Model = ModParents:GetModel();

            if not Model then
                return;
            end;

            if u1.Anchored then
                ModParents.Communication:CreateScreenMessage(string.format("%s anchored.", ModParents:GetDisplay(Model)), Color3.new(1, 1, 1), 0.2);
            else
                ModParents.Communication:CreateScreenMessage(string.format("%s unanchored.", ModParents:GetDisplay(Model)), Color3.new(1, 1, 1), 0.2);
            end;

            ModParents:FireEvent("SetAnchored", {
                Model = Model,
                Anchored = u1.Anchored
            });
        end
    };

    return u1;
end;

warn("Module does not exist for page");