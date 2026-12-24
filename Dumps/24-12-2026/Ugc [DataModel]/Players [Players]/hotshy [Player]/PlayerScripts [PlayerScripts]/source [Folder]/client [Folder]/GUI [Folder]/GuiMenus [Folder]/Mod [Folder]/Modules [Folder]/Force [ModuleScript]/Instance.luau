-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
require(ModParents.PopupGuis.ColorGui);
require(ModParents.PopupGuis.ConfirmationGui);
local u1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if u1.Frame then
    u1.Presets = {
        Fling = {
            Space = "Character",
            Power = 1000,
            Direction = {
                X = 0,
                Y = 0.5,
                Z = -1
            }
        },
        Pull = {
            Space = "Character",
            Power = 250,
            Direction = {
                X = 0,
                Y = 0.1,
                Z = 1
            }
        },
        Raise = {
            Space = "World",
            Power = 250,
            Direction = {
                X = 0,
                Y = 1,
                Z = 0
            }
        }
    };
    u1.UnitVector = Vector3.new(0, 0, 0);
    u1.Properties = {
        Space = "Object",
        Power = 10,
        Direction = {
            X = 0,
            Y = 0,
            Z = 0
        }
    };
    local ForceVisualizer = u1.Frame.ForceVisualizer;
    local ModelContent = ForceVisualizer.ModelContent;
    local ForceProperties = u1.Frame.ForceProperties;
    local ForcePresets = u1.Frame.ForcePresets;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 25;
    Camera.CFrame = CFrame.lookAt(ModelContent.Center.Position + Vector3.new(-17, 9, 10), ModelContent.Center.Position);
    ForceVisualizer.CurrentCamera = Camera;

    function FormatNumber(p2: number)
        return string.format(math.round(p2) == p2 and "%i" or "%.1f", p2);
    end;

    function SetPropertiesToPreset(p3: string)
        -- upvalues: u1 (copy)
        local v4 = u1.Presets[p3];

        if not v4 then
            return;
        end;

        u1.Properties.Space = v4.Space;
        u1.Properties.Power = v4.Power;
        u1.Properties.Direction.X = v4.Direction.X;
        u1.Properties.Direction.Y = v4.Direction.Y;
        u1.Properties.Direction.Z = v4.Direction.Z;
        UpdateGui();
    end;

    function UpdateVisualizer()
        -- upvalues: u1 (copy), ModelContent (copy), ModParents (copy)
        local Space = u1.Properties.Space;
        u1.UnitVector = Vector3.new(u1.Properties.Direction.X, u1.Properties.Direction.Y, u1.Properties.Direction.Z).Unit;
        local CFrame_identity = CFrame.identity;

        if Space == "World" then
            CFrame_identity = ModelContent.Object.PrimaryPart.CFrame + u1.UnitVector * 2.7;
        elseif Space == "Object" then
            u1.UnitVector = ModelContent.Object.PrimaryPart.CFrame:VectorToWorldSpace(u1.UnitVector);
            CFrame_identity = ModelContent.Object.PrimaryPart.CFrame + u1.UnitVector * 2.7;
        elseif Space == "Character" then
            u1.UnitVector = ModelContent.Character.PrimaryPart.CFrame:VectorToWorldSpace(u1.UnitVector);
            CFrame_identity = ModelContent.Object.PrimaryPart.CFrame + u1.UnitVector * 2.7;
        end;

        ModParents.Service:Tween(ModelContent.Arrow, {
            CFrame = CFrame.lookAt(CFrame_identity.Position, CFrame_identity.Position + u1.UnitVector)
        }, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end;

    function UpdateGui()
        -- upvalues: ForceProperties (copy), u1 (copy)
        ForceProperties.ForceDirection.Content.X.TextBox.Text = FormatNumber(u1.Properties.Direction.X);
        ForceProperties.ForceDirection.Content.Y.TextBox.Text = FormatNumber(u1.Properties.Direction.Y);
        ForceProperties.ForceDirection.Content.Z.TextBox.Text = FormatNumber(u1.Properties.Direction.Z);
        ForceProperties.ForcePower.Content.Power.TextBox.Text = FormatNumber(u1.Properties.Power);
        SelectSpaceType(u1.Properties.Space);
        UpdateVisualizer();
    end;

    function UpdateDirectionFromTextBox(p5: boolean)
        -- upvalues: ForceProperties (copy), u1 (copy)
        if p5 ~= nil and p5 == false then
            return;
        end;

        local v6 = {
            X = tonumber(ForceProperties.ForceDirection.Content.X.TextBox.Text) or 0,
            Y = tonumber(ForceProperties.ForceDirection.Content.Y.TextBox.Text) or 0,
            Z = tonumber(ForceProperties.ForceDirection.Content.Z.TextBox.Text) or 0
        };
        v6.X = math.clamp(v6.X, -1, 1);
        v6.Y = math.clamp(v6.Y, -1, 1);
        v6.Z = math.clamp(v6.Z, -1, 1);
        u1.Properties.Direction = {
            X = v6.X,
            Y = v6.Y,
            Z = v6.Z
        };
        UpdateGui();
    end;

    function UpdatePowerFromTextBox(p7: boolean)
        -- upvalues: ForceProperties (copy), u1 (copy)
        local v8 = tonumber(ForceProperties.ForcePower.Content.Power.TextBox.Text) or u1.Properties.Power;
        local math_clamp_ret = math.clamp(v8, 0, 2000);
        u1.Properties.Power = math_clamp_ret;
        UpdateGui();
    end;

    function SelectSpaceType(p9: string)
        -- upvalues: ForceProperties (copy), u1 (copy)
        if not ForceProperties.Space.Content:FindFirstChild(p9) then
            return;
        end;

        for _, child in ipairs(ForceProperties.Space.Content:GetChildren()) do
            if child:IsA("ImageButton") then
                local v10;

                if child.Name == p9 then
                    v10 = Vector2.xAxis * 50;
                else
                    v10 = Vector2.zero;
                end;

                child.ImageRectOffset = v10;
            end;
        end;

        u1.Properties.Space = p9;
        UpdateVisualizer();
    end;

    ForceProperties.ForcePower.Content.Power.TextBox.FocusLost:Connect(UpdatePowerFromTextBox);
    ForceProperties.ForceDirection.Content.X.TextBox.FocusLost:Connect(UpdateDirectionFromTextBox);
    ForceProperties.ForceDirection.Content.Y.TextBox.FocusLost:Connect(UpdateDirectionFromTextBox);
    ForceProperties.ForceDirection.Content.Z.TextBox.FocusLost:Connect(UpdateDirectionFromTextBox);
    ForceProperties.ForcePower.Content.Power.TextBox.ReturnPressedFromOnScreenKeyboard:Connect(UpdatePowerFromTextBox);
    ForceProperties.ForceDirection.Content.X.TextBox.ReturnPressedFromOnScreenKeyboard:Connect(UpdateDirectionFromTextBox);
    ForceProperties.ForceDirection.Content.Y.TextBox.ReturnPressedFromOnScreenKeyboard:Connect(UpdateDirectionFromTextBox);
    ForceProperties.ForceDirection.Content.Z.TextBox.ReturnPressedFromOnScreenKeyboard:Connect(UpdateDirectionFromTextBox);

    for _, child in ipairs(ForceProperties.Space.Content:GetChildren()) do
        if child:IsA("ImageButton") then
            child.Activated:Connect(function() -- Line: 179
                -- upvalues: child (copy)
                SelectSpaceType(child.Name);
            end);
        end;
    end;

    for _, child in ipairs(ForcePresets:GetChildren()) do
        if child:IsA("TextButton") then
            child.Activated:Connect(function() -- Line: 186
                -- upvalues: child (copy)
                SetPropertiesToPreset(child.Name);
            end);
        end;
    end;

    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 194
            -- upvalues: ModParents (copy), u1 (copy)
            local Model = ModParents:GetModel();

            if not Model then
                local MouseRaycast = ModParents:GetMouseRaycast();

                if not MouseRaycast then
                    return;
                end;

                if not MouseRaycast.Instance.Parent:FindFirstChildOfClass("Humanoid") then
                    return;
                end;

                Model = MouseRaycast.Instance.Parent;
            end;

            ModParents:FireEvent("ApplyForce", {
                Unit = Vector3.new(u1.Properties.Direction.X, u1.Properties.Direction.Y, u1.Properties.Direction.Z).Unit,
                Model = Model,
                Space = u1.Properties.Space,
                Power = u1.Properties.Power
            });
            ModParents.Communication:CreateScreenMessage(string.format("Force applied to %s.", ModParents:GetDisplay(Model)), Color3.new(1, 1, 1), 0.2);
        end
    };

    return u1;
end;

warn("Module does not exist for page");