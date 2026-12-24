-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
local u1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if u1.Frame then
    u1.ExplosionRadius = 30;
    u1.ExplosionPressure = 800000;
    local TextBox = u1.Frame.ExplosionRadius.Content.Amount.TextBox;
    local TextBox2 = u1.Frame.ExplosionPressure.Content.Amount.TextBox;

    function FormatNumber(p2: number)
        return string.format(math.round(p2) == p2 and "%i" or "%.1f", p2);
    end;

    function UpdateGui()
        -- upvalues: TextBox (copy), u1 (copy), TextBox2 (copy)
        TextBox.Text = FormatNumber(u1.ExplosionRadius);
        TextBox2.Text = FormatNumber(u1.ExplosionPressure);
    end;

    function UpdatePressureFromTextBox(p3: boolean)
        -- upvalues: TextBox2 (copy), u1 (copy)
        if p3 ~= nil and p3 == false then
            return;
        end;

        local v4 = tonumber(TextBox2.Text) or u1.ExplosionPressure;
        u1.ExplosionPressure = math.clamp(v4, 0, 1000000);
        UpdateGui();
    end;

    function UpdateRadiusFromTextBox(p5: boolean)
        -- upvalues: TextBox (copy), u1 (copy)
        local v6 = tonumber(TextBox.Text) or u1.ExplosionRadius;
        u1.ExplosionRadius = math.clamp(v6, 0, 1000000);
        UpdateGui();
    end;

    TextBox.FocusLost:Connect(UpdateRadiusFromTextBox);
    TextBox.ReturnPressedFromOnScreenKeyboard:Connect(UpdateRadiusFromTextBox);
    TextBox2.FocusLost:Connect(UpdatePressureFromTextBox);
    TextBox2.ReturnPressedFromOnScreenKeyboard:Connect(UpdatePressureFromTextBox);
    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 60
            -- upvalues: ModParents (copy), u1 (copy)
            local MouseRaycast = ModParents:GetMouseRaycast();

            if not MouseRaycast then
                return;
            end;

            ModParents:FireEvent("Explode", {
                Part = MouseRaycast.Instance,
                Position = MouseRaycast.Position,
                Radius = u1.ExplosionRadius,
                Pressure = u1.ExplosionPressure
            });
        end
    };

    return u1;
end;

warn("Module does not exist for page");