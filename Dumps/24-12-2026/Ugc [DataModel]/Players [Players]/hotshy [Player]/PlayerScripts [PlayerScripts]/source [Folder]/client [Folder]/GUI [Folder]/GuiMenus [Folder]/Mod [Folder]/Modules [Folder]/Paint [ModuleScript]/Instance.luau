-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
require(ModParents.PopupGuis.ConfirmationGui);
local ToolgunMenu = ModParents.ToolgunMenu;
local ColorGui = require(ModParents.PopupGuis.ColorGui);
local MaterialGui = require(ModParents.PopupGuis.MaterialGui);
local SliderGui = require(ModParents.PopupGuis.SliderGui);
local v1 = {
    Frame = ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};

if v1.Frame then
    local u2 = false;
    local u3 = true;
    local PaintTools = v1.Frame.PaintTools;
    local Model = v1.Frame.Model;
    local Limit = v1.Frame.Limit;
    Model.Input.Activated:Connect(function() -- Line: 24
        -- upvalues: u3 (ref), Model (copy)
        u3 = not u3;
        local v4;

        if u3 then
            v4 = Vector2.xAxis * 50;
        else
            v4 = Vector2.zero;
        end;

        Model.Input.ImageRectOffset = v4;
    end);
    Limit.Input.Activated:Connect(function() -- Line: 28
        -- upvalues: u2 (ref), Model (copy), Limit (copy)
        u2 = not u2;
        Model.Visible = u2;
        local v5;

        if u2 then
            v5 = Vector2.xAxis * 50;
        else
            v5 = Vector2.zero;
        end;

        Limit.Input.ImageRectOffset = v5;
    end);
    PaintTools.Color.Button.Activated:Connect(function() -- Line: 35
        -- upvalues: ColorGui (copy), PaintTools (copy)
        local v6 = ColorGui.create(PaintTools.Color.Button.BackgroundColor3);

        if not v6 then
            return;
        end;

        PaintTools.Color.Button.BackgroundColor3 = v6.Color;
    end);
    PaintTools.Material.Button.Activated:Connect(function() -- Line: 39
        -- upvalues: MaterialGui (copy), PaintTools (copy)
        local v7 = MaterialGui.create(Enum.Material[PaintTools.Material.Button:GetAttribute("SelectedMaterial")]);

        if not v7 then
            return;
        end;

        PaintTools.Material.Button:SetAttribute("SelectedMaterial", v7.Material.Name);
        PaintTools.Material.Button:SetAttribute("SelectedMaterialVariant", v7.MaterialVariant);
    end);
    PaintTools.TransparencySlider.Button.Activated:Connect(function() -- Line: 44
        -- upvalues: SliderGui (copy), PaintTools (copy)
        local v8 = SliderGui.create({
            name = "Paint Tool Transparency",
            min = 0,
            max = 1,
            precision = 2,
            locked = true
        }, PaintTools.TransparencySlider.Button:GetAttribute("SetTransparency"));

        if not v8 then
            return;
        end;

        PaintTools.TransparencySlider.Button:SetAttribute("SetTransparency", v8.Percent);
        PaintTools.TransparencySlider.Button.Gradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.8, v8.Percent), NumberSequenceKeypoint.new(1, v8.Percent) });
    end);
    v1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 62
            -- upvalues: u2 (ref), ModParents (copy), PaintTools (copy), u3 (ref)
            if u2 == false then
                local MouseRaycast = ModParents:GetMouseRaycast();

                if not MouseRaycast then
                    return;
                end;

                ModParents.Communication:CreateScreenMessage(string.format("%s painted.", MouseRaycast.Instance.ClassName), Color3.new(1, 1, 1), 0.2);
                ModParents:FireEvent("Paint", {
                    ColorInfo = {
                        Color = PaintTools.Color.Button.BackgroundColor3,
                        Material = PaintTools.Material.Button:GetAttribute("SelectedMaterial"),
                        MaterialVariant = PaintTools.Material.Button:GetAttribute("SelectedMaterialVariant"),
                        Transparency = PaintTools.TransparencySlider.Button:GetAttribute("SetTransparency")
                    },
                    Part = MouseRaycast.Instance,
                    PaintModel = false
                });

                return;
            end;

            local MouseRaycast = ModParents:GetMouseRaycast();

            if not MouseRaycast then
                return;
            end;

            local Model2 = ModParents:GetModel();

            if not Model2 then
                return;
            end;

            if u3 then
                ModParents.Communication:CreateScreenMessage(string.format("%s painted.", ModParents:GetDisplay(Model2)), Color3.new(1, 1, 1), 0.2);
            else
                ModParents.Communication:CreateScreenMessage(string.format("Piece of %s painted.", ModParents:GetDisplay(Model2)), Color3.new(1, 1, 1), 0.2);
            end;

            ModParents:FireEvent("Paint", {
                ColorInfo = {
                    Color = PaintTools.Color.Button.BackgroundColor3,
                    Material = PaintTools.Material.Button:GetAttribute("SelectedMaterial"),
                    MaterialVariant = PaintTools.Material.Button:GetAttribute("SelectedMaterialVariant"),
                    Transparency = PaintTools.TransparencySlider.Button:GetAttribute("SetTransparency")
                },
                Part = MouseRaycast.Instance,
                PaintModel = u3
            });
        end
    };

    return v1;
end;

warn("Module does not exist for page");