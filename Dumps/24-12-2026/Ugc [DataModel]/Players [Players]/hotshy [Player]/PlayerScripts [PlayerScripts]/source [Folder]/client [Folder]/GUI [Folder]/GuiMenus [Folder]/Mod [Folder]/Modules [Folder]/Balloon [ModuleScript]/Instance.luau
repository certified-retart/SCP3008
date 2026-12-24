-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local ModParents = require(script.Parent.Parent.ModParents);
local ColorGui = require(ModParents.PopupGuis.ColorGui);
local ConfirmationGui = require(ModParents.PopupGuis.ConfirmationGui);
local u1 = {
    Frame = ModParents.ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if u1.Frame then
    u1.SelectedMode = "Create";
    u1.Rigid = false;
    u1.Collision = true;
    u1.BalloonColorBrick = u1.Frame.BalloonProperties.BalloonColor.Input;
    local Input = u1.Frame.BalloonProperties.Rigid.Input;
    local Input2 = u1.Frame.BalloonProperties.Collision.Input;
    local GuiOutline = u1.Frame.Tools[u1.SelectedMode]:FindFirstChild("GuiOutline");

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

    function ToggleCollision()
        -- upvalues: u1 (copy), Input2 (copy)
        u1.Collision = not u1.Collision;
        local v3;

        if u1.Collision then
            v3 = Vector2.xAxis * 50;
        else
            v3 = Vector2.zero;
        end;

        Input2.ImageRectOffset = v3;
    end;

    function ChangeBalloonTool(p4: string)
        -- upvalues: u1 (copy), GuiOutline (copy)
        local v5 = u1.Frame.Tools:FindFirstChild(p4);

        if not v5 then
            return;
        end;

        GuiOutline.Parent = v5;
        u1.SelectedMode = p4;
    end;

    function ChangeBalloonColor()
        -- upvalues: ColorGui (copy), u1 (copy)
        local v6 = ColorGui.create(u1.BalloonColorBrick.ColorBrick.BackgroundColor3);

        if not v6 then
            return;
        end;

        u1.BalloonColorBrick.ColorBrick.BackgroundColor3 = v6.Color;
    end;

    Input.Activated:Connect(ToggleRigid);
    Input2.Activated:Connect(ToggleCollision);
    u1.BalloonColorBrick.Activated:Connect(ChangeBalloonColor);
    u1.Frame.Tools.Create.Activated:Connect(function() -- Line: 48
        ChangeBalloonTool("Create");
    end);
    u1.Frame.Tools.Delete.Activated:Connect(function() -- Line: 51
        ChangeBalloonTool("Delete");
    end);
    u1.Frame.Tools.DeleteAll.Activated:Connect(function() -- Line: 54
        -- upvalues: ConfirmationGui (copy), ModParents (copy)
        if ConfirmationGui.create("Are you sure you want to delete ALL balloons?") then
            ModParents:FireEvent("DeleteAllBalloons", {});
        end;
    end);
    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 62
            -- upvalues: u1 (copy), ModParents (copy), CollectionService (copy)
            if u1.SelectedMode ~= "Create" then
                local MouseRaycast = ModParents:GetMouseRaycast();

                if not MouseRaycast then
                    return;
                end;

                local Instance = MouseRaycast.Instance;

                if not CollectionService:HasTag(Instance, "GAME_BALLOON") then
                    ModParents.Communication:CreateScreenMessage("Not a balloon!", Color3.new(1), 0.2);

                    return;
                end;

                ModParents.Communication:CreateScreenMessage("Attempted to delete balloon!", Color3.new(1, 1, 1), 0.2);
                ModParents:FireEvent("DeleteBalloon", {
                    Position = MouseRaycast.Position,
                    ID = Instance:GetAttribute("ID")
                });

                return;
            end;

            local MouseRaycast = ModParents:GetMouseRaycast();

            if not MouseRaycast then
                return;
            end;

            local Instance = MouseRaycast.Instance;
            local v7 = {
                StateInfo = {
                    Position = MouseRaycast.Position,
                    Part = Instance
                },
                Color = u1.BalloonColorBrick.ColorBrick.BackgroundColor3,
                Length = u1.Frame.BalloonProperties.RopeLength.Input.TextBox.Text,
                Force = u1.Frame.BalloonProperties.BalloonForce.Input.TextBox.Text,
                Rigid = u1.Rigid,
                Collision = u1.Collision,
                ID = Instance:GetAttribute("ID")
            };

            if CollectionService:HasTag(Instance, "GAME_BALLOON") then
                ModParents:FireEvent("UpdateBalloon", v7);
                ModParents.Communication:CreateScreenMessage("Balloon updated!", Color3.new(0, 1, 1), 0.2);

                return;
            end;

            ModParents:FireEvent("CreateBalloon", v7);
            ModParents.Communication:CreateScreenMessage("Balloon created!", Color3.new(1, 1, 0), 0.2);
        end
    };

    return u1;
end;

warn("Module does not exist for page");