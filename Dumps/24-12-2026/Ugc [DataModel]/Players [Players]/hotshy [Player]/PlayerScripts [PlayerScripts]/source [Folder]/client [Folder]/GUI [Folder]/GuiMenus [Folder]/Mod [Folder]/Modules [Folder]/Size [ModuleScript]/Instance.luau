-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
require(ModParents.PopupGuis.ColorGui);
require(ModParents.PopupGuis.ConfirmationGui);
local u1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if u1.Frame then
    u1.SizeAmount = 100;
    local TextBox = u1.Frame.SizeAmount.Content.Amount.TextBox;

    function FormatNumber(p2: number)
        return string.format(math.round(p2) == p2 and "%i" or "%.1f", p2);
    end;

    function UpdateGui()
        -- upvalues: TextBox (copy), u1 (copy)
        TextBox.Text = FormatNumber(u1.SizeAmount);
    end;

    function UpdateSizeFromTextBox(p3: boolean)
        -- upvalues: TextBox (copy), u1 (copy)
        local v4 = tonumber(TextBox.Text) or u1.SizeAmount;
        u1.SizeAmount = math.clamp(v4, 25, 200);
        UpdateGui();
    end;

    TextBox.FocusLost:Connect(UpdateSizeFromTextBox);
    TextBox.ReturnPressedFromOnScreenKeyboard:Connect(UpdateSizeFromTextBox);
    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 43
            -- upvalues: ModParents (copy), u1 (copy)
            local Model = ModParents:GetModel();

            if not Model then
                return;
            end;

            ModParents:FireEvent("ChangeSize", {
                Model = Model,
                Amount = u1.SizeAmount
            });
            ModParents.Communication:CreateScreenMessage(string.format("%s size changed by %s%%.", ModParents:GetDisplay(Model), FormatNumber(u1.SizeAmount)), Color3.new(1, 1, 1), 0.2);
        end
    };

    return u1;
end;

warn("Module does not exist for page");