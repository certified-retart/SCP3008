-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
local ColorGui = require(ModParents.PopupGuis.ColorGui);
local ConfirmationGui = require(ModParents.PopupGuis.ConfirmationGui);
local u1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if u1.Frame then
    u1.SelectedMode = "Create";
    u1.Rigid = false;
    u1.RopeColorBrick = u1.Frame.RopeProperties.RopeColor.Input;
    local Input = u1.Frame.RopeProperties.Rigid.Input;
    local GuiOutline = u1.Frame.Tools[u1.SelectedMode]:FindFirstChild("GuiOutline");
    u1.StateInfo = {
        StartedRope = false,
        Start = {
            Position = Vector3.new(0, 0, 0),
            Model = nil
        },
        End = {
            Position = Vector3.new(0, 0, 0),
            Model = nil
        }
    };

    function ResetStateInfo()
        -- upvalues: u1 (copy)
        u1.StateInfo = {
            StartedRope = false,
            Start = {
                Position = Vector3.new(0, 0, 0),
                Model = nil
            },
            End = {
                Position = Vector3.new(0, 0, 0),
                Model = nil
            }
        };
    end;

    function ToggleRigid()
        -- upvalues: u1 (copy), Input (copy)
        u1.Rigid = not u1.Rigid;
        local v2;

        if u1.Rigid then
            v2 = Vector2.xAxis * 50;
        else
            v2 = Vector2.zero;
        end;

        Input.ImageRectOffset = v2;
    end;

    function ChangeRopeTool(p3: string)
        -- upvalues: u1 (copy), GuiOutline (copy)
        local v4 = u1.Frame.Tools:FindFirstChild(p3);

        if not v4 then
            return;
        end;

        GuiOutline.Parent = v4;
        u1.SelectedMode = p3;
    end;

    function ChangeRopeColor()
        -- upvalues: ColorGui (copy), u1 (copy)
        local v5 = ColorGui.create(u1.RopeColorBrick.ColorBrick.BackgroundColor3);

        if not v5 then
            return;
        end;

        u1.RopeColorBrick.ColorBrick.BackgroundColor3 = v5.Color;
    end;

    Input.Activated:Connect(ToggleRigid);
    u1.RopeColorBrick.Activated:Connect(ChangeRopeColor);
    u1.Frame.Tools.Create.Activated:Connect(function() -- Line: 65
        ChangeRopeTool("Create");
    end);
    u1.Frame.Tools.Delete.Activated:Connect(function() -- Line: 68
        ChangeRopeTool("Delete");
    end);
    u1.Frame.Tools.DeleteAll.Activated:Connect(function() -- Line: 71
        -- upvalues: ConfirmationGui (copy), ModParents (copy)
        if ConfirmationGui.create("Are you sure you want to delete ALL ropes?") then
            ModParents:FireEvent("DeleteAllRopes", {});
        end;
    end);
    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 79
            -- upvalues: u1 (copy), ModParents (copy)
            if u1.SelectedMode == "Create" then
                if u1.StateInfo.StartedRope == false then
                    u1.StateInfo.StartedRope = true;
                    local MouseRaycast = ModParents:GetMouseRaycast();

                    if not MouseRaycast then
                        return;
                    end;

                    ModParents.Communication:CreateScreenMessage("First attachment created!", Color3.new(1, 1, 1), 0.2);
                    u1.StateInfo.Start.Position = MouseRaycast.Position;
                    u1.StateInfo.Start.Part = MouseRaycast.Instance;

                    return;
                end;

                u1.StateInfo.StartedRope = false;
                local MouseRaycast = ModParents:GetMouseRaycast();

                if not MouseRaycast then
                    return;
                end;

                u1.StateInfo.End.Position = MouseRaycast.Position;
                u1.StateInfo.End.Part = MouseRaycast.Instance;

                if u1.StateInfo.Start.Position and u1.StateInfo.End.Position then
                    ModParents:FireEvent("CreateRope", {
                        StateInfo = u1.StateInfo,
                        Color = u1.RopeColorBrick.ColorBrick.BackgroundColor3,
                        ExtraLength = u1.Frame.RopeProperties.RopeLength.Input.TextBox.Text,
                        Thickness = u1.Frame.RopeProperties.RopeThickness.Input.TextBox.Text,
                        Rigid = u1.Rigid
                    });
                    ModParents.Communication:CreateScreenMessage(string.format("%s created!", u1.Rigid and "Rod" or "Rope"), Color3.new(1, 1, 0), 0.2);
                end;
            else
                ResetStateInfo();
                local MouseRaycast = ModParents:GetMouseRaycast();

                if not MouseRaycast then
                    return;
                end;

                ModParents.Communication:CreateScreenMessage("Attempted to delete attachments.", Color3.new(1, 1, 1), 0.2);
                ModParents:FireEvent("DeleteRope", {
                    Position = MouseRaycast.Position
                });
            end;
        end
    };

    return u1;
end;

warn("Module does not exist for page");