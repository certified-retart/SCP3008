-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent.Parent.ServiceModule);
local MobileService = require(script.Parent.Parent.MobileService);
local LocalPlayer = ServiceModule.LocalPlayer;
local _ = ServiceModule.Character;
local InputActions = require(script.Parent.Parent.InputActions);
local Building = require(script.Parent.Parent.Building);
local HumanoidCrosshair = require(script.Parent.HumanoidCrosshair);
local u1 = {};
game:GetService("UserInputService");
local RunService = ServiceModule.RunService;
local _ = workspace.CurrentCamera;
local ObjectHover = script.Parent.ObjectHover;
local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
local PickupGui = ServiceModule.MainGui.PickupGui;
local Crosshair = ServiceModule.PlayerGui.Crosshair;
local ItemHover = ServiceModule.MainGui.ItemHover;
local bg_cursor = Crosshair.bg_cursor;
local Main = Crosshair.Main;
local u8 = {
    fadein = {
        PC = function() -- Line: 34, Name: PC
            -- upvalues: ServiceModule (copy), ObjectHover (copy), ItemHover (copy), Building (copy)
            local v2 = ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Interactable") or ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Storable");
            ServiceModule:Tween(ItemHover, {
                Visible = true,
                Position = UDim2.new(0.5, 0, 1, -36)
            }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.Line, {
                ImageTransparency = 0,
                Size = UDim2.new(1, 0, 0, 1)
            }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName, {
                Visible = true,
                Position = UDim2.new(0.5, 0, 1, -9)
            }, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName.VisibleText, {
                TextTransparency = 0,
                TextStrokeTransparency = 0.65
            }, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

            if not Building:CanInteract() then
                ServiceModule:Tween(ItemHover.PcPickup, {
                    Visible = false,
                    TextTransparency = 1,
                    TextStrokeTransparency = 1,
                    Position = UDim2.new(0.5, 0, 1, -27)
                }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                ServiceModule:Tween(ItemHover.PcInteract, {
                    Visible = false,
                    TextTransparency = 1,
                    TextStrokeTransparency = 1,
                    Position = UDim2.new(0.5, 0, 1, -17)
                }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

                return;
            end;

            if Building:CanPickUp() then
                local PcPickup = ItemHover.PcPickup;
                local v3 = {
                    Visible = true,
                    TextTransparency = 0,
                    TextStrokeTransparency = 0.8
                };
                local v4;

                if v2 then
                    v4 = UDim2.new(0.5, 0, 1, -45);
                else
                    v4 = UDim2.new(0.5, 0, 1, -27);
                end;

                v3.Position = v4;
                ServiceModule:Tween(PcPickup, v3, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            else
                ServiceModule:Tween(ItemHover.PcPickup, {
                    Visible = false,
                    TextTransparency = 1,
                    TextStrokeTransparency = 1,
                    Position = UDim2.new(0.5, 0, 1, -27)
                }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            end;

            if v2 then
                ServiceModule:Tween(ItemHover.PcInteract, {
                    Visible = true,
                    TextTransparency = 0,
                    TextStrokeTransparency = 0.8,
                    Position = UDim2.new(0.5, 0, 1, -27)
                }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

                return;
            end;

            ServiceModule:Tween(ItemHover.PcInteract, {
                Visible = false,
                TextTransparency = 1,
                TextStrokeTransparency = 1,
                Position = UDim2.new(0.5, 0, 1, -17)
            }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        end,

        Mobile = function() -- Line: 62, Name: Mobile
            -- upvalues: MobileService (copy), Building (copy), ServiceModule (copy), ObjectHover (copy)
            local JumpButton = MobileService:GetJumpButton();

            if not JumpButton then
                return;
            end;

            if not Building:CanInteract() then
                ServiceModule:Tween(JumpButton.Pickup, {
                    Visible = false,
                    ImageTransparency = 1
                }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                ServiceModule:Tween(JumpButton.Inventory, {
                    Visible = false,
                    ImageTransparency = 1
                }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                ServiceModule:Tween(JumpButton.Interact, {
                    Visible = false,
                    ImageTransparency = 1
                }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

                return;
            end;

            if Building:CanPickUp() then
                ServiceModule:Tween(JumpButton.Pickup, {
                    Visible = true,
                    ImageTransparency = 0
                }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            else
                ServiceModule:Tween(JumpButton.Pickup, {
                    Visible = false,
                    ImageTransparency = 1
                }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            end;

            if ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Storable") then
                ServiceModule:Tween(JumpButton.Inventory, {
                    Visible = true,
                    ImageTransparency = 0
                }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            else
                ServiceModule:Tween(JumpButton.Inventory, {
                    Visible = false,
                    ImageTransparency = 1
                }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            end;

            if ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Interactable") then
                ServiceModule:Tween(JumpButton.Interact, {
                    Visible = true,
                    ImageTransparency = 0
                }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

                return;
            end;

            ServiceModule:Tween(JumpButton.Interact, {
                Visible = false,
                ImageTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        end,

        Gamepad = function() -- Line: 88, Name: Gamepad
            -- upvalues: ServiceModule (copy), ObjectHover (copy), ItemHover (copy), Building (copy)
            local v5 = ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Interactable") or ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Storable");
            ServiceModule:Tween(ItemHover, {
                Visible = true,
                Position = UDim2.new(0.5, 0, 0.975, -36)
            }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.Line, {
                Visible = true,
                ImageTransparency = 0,
                Size = UDim2.new(1, 0, 0, 1)
            }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName, {
                Visible = true,
                Position = UDim2.new(0.5, 0, 1, -9)
            }, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName.VisibleText, {
                TextTransparency = 0,
                TextStrokeTransparency = 0.65
            }, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

            if Building:CanInteract() then
                if Building:CanPickUp() then
                    local ConsolePickup = ItemHover.ConsolePickup;
                    local v6 = {
                        Visible = true
                    };
                    local v7;

                    if v5 then
                        v7 = UDim2.new(0.5, 0, 1, -58);
                    else
                        v7 = UDim2.new(0.5, 0, 1, -30);
                    end;

                    v6.Position = v7;
                    ServiceModule:Tween(ConsolePickup, v6, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                    ServiceModule:Tween(ItemHover.ConsolePickup.Icon, {
                        ImageTransparency = 0
                    }, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                    ServiceModule:Tween(ItemHover.ConsolePickup.Text, {
                        TextTransparency = 0,
                        TextStrokeTransparency = 0.8
                    }, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                else
                    ServiceModule:Tween(ItemHover.ConsolePickup, {
                        Visible = false,
                        Position = UDim2.new(0.5, 0, 1, -20)
                    }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                    ServiceModule:Tween(ItemHover.ConsolePickup.Icon, {
                        ImageTransparency = 1
                    }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                    ServiceModule:Tween(ItemHover.ConsolePickup.Text, {
                        TextTransparency = 1,
                        TextStrokeTransparency = 1
                    }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                end;

                if ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Interactable") or ServiceModule.CollectionService:HasTag(ObjectHover.Value, "Storable") then
                    ServiceModule:Tween(ItemHover.ConsoleInteract, {
                        Visible = true,
                        Position = UDim2.new(0.5, 0, 1, -30)
                    }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                    ServiceModule:Tween(ItemHover.ConsoleInteract.Icon, {
                        ImageTransparency = 0
                    }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                    ServiceModule:Tween(ItemHover.ConsoleInteract.Text, {
                        TextTransparency = 0,
                        TextStrokeTransparency = 0.8
                    }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

                    return;
                end;

                ServiceModule:Tween(ItemHover.ConsoleInteract, {
                    Visible = false,
                    Position = UDim2.new(0.5, 0, 1, -20)
                }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                ServiceModule:Tween(ItemHover.ConsoleInteract.Icon, {
                    ImageTransparency = 1
                }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                ServiceModule:Tween(ItemHover.ConsoleInteract.Text, {
                    TextTransparency = 1,
                    TextStrokeTransparency = 1
                }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

                return;
            end;

            ServiceModule:Tween(ItemHover.ConsolePickup, {
                Visible = false,
                Position = UDim2.new(0.5, 0, 1, -20)
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsolePickup.Icon, {
                ImageTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsolePickup.Text, {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsoleInteract, {
                Visible = false,
                Position = UDim2.new(0.5, 0, 1, -20)
            }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsoleInteract.Icon, {
                ImageTransparency = 1
            }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsoleInteract.Text, {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        end
    },
    fadeout = {
        PC = function() -- Line: 131, Name: PC
            -- upvalues: ServiceModule (copy), ItemHover (copy)
            ServiceModule:Tween(ItemHover, {
                Visible = false
            }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.Line, {
                ImageTransparency = 1,
                Size = UDim2.new(0.4, 0, 0, 1)
            }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName, {
                Visible = false,
                Position = UDim2.new(0.5, 0, 1, 0)
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName.VisibleText, {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.PcPickup, {
                Visible = false,
                TextTransparency = 1,
                TextStrokeTransparency = 1,
                Position = UDim2.new(0.5, 0, 1, -27)
            }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.PcInteract, {
                Visible = false,
                TextTransparency = 1,
                TextStrokeTransparency = 1,
                Position = UDim2.new(0.5, 0, 1, -20)
            }, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        end,

        Mobile = function() -- Line: 143, Name: Mobile
            -- upvalues: MobileService (copy), ServiceModule (copy)
            local JumpButton = MobileService:GetJumpButton();

            if not JumpButton then
                return;
            end;

            ServiceModule:Tween(JumpButton.Pickup, {
                Visible = false,
                ImageTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(JumpButton.Inventory, {
                Visible = false,
                ImageTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(JumpButton.Interact, {
                Visible = false,
                ImageTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        end,

        Gamepad = function() -- Line: 151, Name: Gamepad
            -- upvalues: ServiceModule (copy), ItemHover (copy)
            ServiceModule:Tween(ItemHover, {
                Visible = false
            }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.Line, {
                ImageTransparency = 1,
                Size = UDim2.new(0.4, 0, 0, 1)
            }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName, {
                Position = UDim2.new(0.5, 0, 1, 0)
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ItemName.VisibleText, {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsolePickup, {
                Visible = false,
                Position = UDim2.new(0.5, 0, 1, -20)
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsolePickup.Icon, {
                ImageTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsolePickup.Text, {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsoleInteract, {
                Visible = false,
                Position = UDim2.new(0.5, 0, 1, -48)
            }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsoleInteract.Icon, {
                ImageTransparency = 1
            }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(ItemHover.ConsoleInteract.Text, {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        end
    }
};

function u1.GetDistanceFromCenter(p9, p10) -- Line: 169
    -- upvalues: bg_cursor (copy)
    return (p10 - bg_cursor.AbsolutePosition).Magnitude;
end;

function IsHoldingChanged()
    -- upvalues: LocalPlayer (copy), PickupGui (copy), InputActions (copy)
    local Attribute = LocalPlayer:GetAttribute("IsHolding");
    PickupGui.Axis.Visible = Attribute;
    local InputType = InputActions:GetInputType();
    local v11;

    if Attribute then
        v11 = InputType == "PC";
    else
        v11 = Attribute;
    end;

    PickupGui.PcHold.Visible = v11;
    local v12;

    if Attribute then
        v12 = InputType == "Mobile";
    else
        v12 = Attribute;
    end;

    PickupGui.MobileHold.Visible = v12;

    if Attribute then
        Attribute = InputType == "Gamepad";
    end;

    PickupGui.ConsoleHold.Visible = Attribute;
end;

function ToggleItemHoverGui(p13)
    -- upvalues: InputActions (copy), u8 (copy)
    if p13 then
        local InputType = InputActions:GetInputType();

        if u8.fadein[InputType] then
            u8.fadein[InputType]();
        end;
    else
        for _, v in pairs(u8.fadeout) do
            v();
        end;
    end;
end;

function u1.ItemHoverObjectChanged() -- Line: 199
    -- upvalues: ObjectHover (copy), ServiceModule (copy), ItemHover (copy)
    local Value = ObjectHover.Value;
    ToggleItemHoverGui(Value);

    if Value then
        if ServiceModule.CollectionService:HasTag(Value, "Interactable") then
            ItemHover.PcInteract.Text = string.format("%s - Interact", ServiceModule.PcKeybinds:GetAttribute("SecondInteract"));
            ItemHover.ConsoleInteract.Text.Text = "Interact";
            ItemHover.ConsoleInteract.Text.Size = UDim2.new(0, 78, 1, 0);
        elseif ServiceModule.CollectionService:HasTag(Value, "Storable") then
            ItemHover.PcInteract.Text = string.format("%s - Store", ServiceModule.PcKeybinds:GetAttribute("SecondInteract"));
            ItemHover.ConsoleInteract.Text.Text = "Store";
            ItemHover.ConsoleInteract.Text.Size = UDim2.new(0, 54, 1, 0);
        end;

        ItemHover.PcPickup.Text = string.format("%s - Pickup", ServiceModule.PcKeybinds:GetAttribute("MainInteract"));
        ItemHover.ItemName.VisibleText.Text = string.format("\"%s\"", Value:GetAttribute("DisplayName") or Value.Name);
    end;
end;

function Stepped()
    -- upvalues: Building (copy), ObjectHover (copy), Main (copy), UDim2_fromScale_ret (copy), HumanoidCrosshair (copy), u1 (copy)
    local ModelAtCrosshair = Building:GetModelAtCrosshair();

    if script.Parent then
        local v14;

        if ModelAtCrosshair then
            v14 = ModelAtCrosshair.Model;
        else
            v14 = nil;
        end;

        ObjectHover.Value = v14;
        script.Parent:SetAttribute("ItemHover", ModelAtCrosshair ~= nil);
    end;

    if ModelAtCrosshair and Building:CanPickUp() then
        Main:TweenPosition(UDim2_fromScale_ret:Lerp(UDim2.fromOffset(ModelAtCrosshair.ScreenPoint.X, ModelAtCrosshair.ScreenPoint.Y), 0.8), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.075, true);
        HumanoidCrosshair:TweenCrosshairColor();
    else
        Main:TweenPosition(UDim2.new(0.5, 0, 0.5, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.2, false);
        HumanoidCrosshair:TweenCrosshairColor((Building:GetHumanoidAtCrosshair()));
    end;

    local DistanceFromCenter = u1:GetDistanceFromCenter(Main.Center.AbsolutePosition);
    Main.Default.ImageTransparency = math.clamp((DistanceFromCenter - 80) / 150, 0, 1);
end;

u1.ItemHoverObjectChanged();
RunService.Stepped:Connect(Stepped);
ObjectHover.Changed:Connect(u1.ItemHoverObjectChanged);
LocalPlayer:GetAttributeChangedSignal("IsHolding"):Connect(IsHoldingChanged);

return u1;