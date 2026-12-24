-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent:WaitForChild("ServiceModule"));
local Item = require(game:GetService("ReplicatedStorage"):WaitForChild("Modules").Item);
local Camera = require(script.Parent:WaitForChild("Camera"));
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local Gui = require(script.Parent.PickupSystem.Gui);
local MobileService = require(script.Parent.MobileService);
local PlayerInfoDetection = require(script.Parent.PlayerInfoDetection);
local ToolgunMenus = require(script.Parent.GUI.GuiMenus.Mod.ToolgunMenus);
local ToolgunFunctions = require(script.Parent.GUI.GuiMenus.Mod.ToolgunFunctions);
local v1 = {
    Medkit = require(script.Medkit)
};
local Enum_UserInputType = Enum.UserInputType;
local Enum_UserInputState = Enum.UserInputState;
local u3 = {
    Connections = {},
    CurrentViewmodel = nil,
    ViewmodelProperties = {},
    WobbleLerp = Vector3.new(0, 0, 0),
    BasePosition = Vector3.new(0, 0, 0),
    ViewmodelOffset = CFrame.identity,
    DefaultPosition = CFrame.new(0.9, -1.3, -1.6),
    DefaultRotation = CFrame.Angles(0, 0, -0.06981317007977318),
    SelectionFunctions = {
        ["Tool Gun"] = {
            Selected = function(p2: boolean) -- Line: 35
                -- upvalues: ServiceModule (copy), MobileService (copy)
                ServiceModule.TopBar.Menus.Mod.HoldingToolgun.Visible = p2;
                ServiceModule.MainGui.Menus.Mod.StartMenu.ToolgunMenu.InvisibleMessage.Visible = not p2;
                ServiceModule.MainGui.Menus.Mod.StartMenu.ToolgunMenu.ControlPanel.Visible = p2;
                local JumpButton = MobileService:GetJumpButton();

                if JumpButton then
                    if p2 then
                        ServiceModule:Tween(JumpButton.MouseButton2, {
                            Visible = true,
                            ImageTransparency = 0
                        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

                        return;
                    end;

                    ServiceModule:Tween(JumpButton.MouseButton2, {
                        Visible = false,
                        ImageTransparency = 1
                    }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                end;
            end
        }
    }
};

function SparkToolgun(p4: string)
    -- upvalues: u3 (copy)
    u3:AddOffsetImpulse(CFrame.new(0, 0.1, 0.3) * CFrame.Angles(0.2792526803190927, 0, 0));
    u3.CurrentViewmodel.Handle.InteractSound:Play();
    u3.CurrentViewmodel.Handle.Attachment[p4]:Emit(4);
end;

u3.InteractFunctions = {
    ["Tool Gun"] = {
        [Enum_UserInputType.MouseButton1] = {
            [Enum_UserInputState.Begin] = function(p5: userdata) -- Line: 61
                -- upvalues: ToolgunFunctions (copy), ToolgunMenus (copy)
                SparkToolgun("LeftSpark");
                ToolgunFunctions:SendJob(ToolgunMenus.SelectedMenu, p5.UserInputType, {});
            end
        },
        [Enum_UserInputType.MouseButton2] = {
            [Enum_UserInputState.Begin] = function(p6: userdata) -- Line: 67
                -- upvalues: ToolgunFunctions (copy), ToolgunMenus (copy)
                SparkToolgun("RightSpark");
                ToolgunFunctions:SendJob(ToolgunMenus.SelectedMenu, p6.UserInputType, {});
            end
        }
    },
    Medkit = {
        [Enum_UserInputType.MouseButton1] = {
            [Enum_UserInputState.Begin] = v1.Medkit.Start,
            [Enum_UserInputState.End] = v1.Medkit.End
        }
    }
};

function u3.FireConsumeEvent(p7, u8) -- Line: 81
    -- upvalues: ServiceModule (copy), u3 (copy), PlayerInfoDetection (copy), Lighting (copy)
    local Remotes, _ = ServiceModule:GetRemotes();

    if not Remotes then
        return;
    end;

    local v9, _ = Remotes:InvokeServer("Inventory_Consume", {
        Tool = u3:GetViewmodel().Name
    });

    if not v9 then
        return;
    end;

    PlayerInfoDetection:UpdateFoodEaten();

    if u8.Properties.RegenStats and (u8.Properties.RegenStats.Health and u8.Properties.RegenStats.Health < 0) then
        Lighting.PoisonEffect.Saturation = 2;
        Lighting.PoisonEffect.TintColor = Color3.fromHSV(0.3, 0.2, 1);
        ServiceModule:Tween(Lighting.PoisonEffect, {
            Saturation = 0,
            TintColor = Color3.new(1, 1, 1)
        }, 1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    end;

    task.spawn(function() -- Line: 102
        -- upvalues: u8 (copy), ServiceModule (ref)
        local InteractSound = u8.Properties.InteractSound;

        if not InteractSound then
            return;
        end;

        local Sound = Instance.new("Sound");
        Sound.SoundGroup = ServiceModule.SoundService.Master.Environment.InteractSounds;
        Sound.Volume = 0.15;
        Sound.SoundId = InteractSound;
        Sound.Name = "INTERACTION_SOUND";
        Sound.Parent = ServiceModule.SoundService;
        Sound:Play();
        Sound.Ended:Wait();
        Sound:Destroy();
    end);
end;

function u3.Interact(p10: table, p11: userdata) -- Line: 117
    -- upvalues: u3 (copy), Item (copy)
    local Viewmodel = u3:GetViewmodel();

    if not Viewmodel then
        return;
    end;

    local v12 = (u3.InteractFunctions[u3.CurrentViewmodel.Name] or {})[p11.UserInputType];

    if v12 then
        if v12[p11.UserInputState] then
            v12[p11.UserInputState](p11);
        end;
    else
        if p11.UserInputType ~= Enum.UserInputType.MouseButton1 or p11.UserInputState ~= Enum.UserInputState.Begin then
            return;
        end;

        local v13 = Item.get(Viewmodel.Name);

        if v13 and (v13.Properties.RegenStats and v13.Properties.Consumable == true) then
            u3:FireConsumeEvent(v13);
        end;
    end;
end;

function u3.MobileInteract(p14: table, p15: string, p16: string) -- Line: 140
    -- upvalues: u3 (copy)
    if not u3:GetViewmodel() then
        return;
    end;

    u3:Interact({
        Delta = Vector3.new(0, 0, 0),
        Position = Vector3.new(0, 0, 0),
        KeyCode = Enum.KeyCode.Unknown,
        UserInputState = Enum.UserInputState[p16],
        UserInputType = Enum.UserInputType[p15]
    });
end;

function u3.ConsumeBegan() -- Line: 152
    -- upvalues: u3 (copy)
    u3:MobileInteract("MouseButton1", "Begin");
end;

function u3.ConsumeEnded() -- Line: 156
    -- upvalues: u3 (copy)
    u3:MobileInteract("MouseButton1", "End");
end;

function u3.Button2ConsumeBegan() -- Line: 160
    -- upvalues: u3 (copy)
    u3:MobileInteract("MouseButton2", "Begin");
end;

function u3.Button2ConsumeEnded() -- Line: 164
    -- upvalues: u3 (copy)
    u3:MobileInteract("MouseButton2", "End");
end;

function u3.AddOffsetImpulse(p17: table, p18) -- Line: 169
    -- upvalues: u3 (copy)
    local v19 = u3;
    v19.ViewmodelOffset = v19.ViewmodelOffset * p18;
end;

function u3.GetItemModel(p20: table, p21: string) -- Line: 173
    -- upvalues: ServiceModule (copy)
    for _, child in pairs(ServiceModule.ServerSettings.ItemModels:GetChildren()) do
        local v22 = child:FindFirstChild(p21);

        if v22 then
            return v22;
        end;
    end;
end;

function u3.GlobalRenderStep(p23) -- Line: 183
    -- upvalues: u3 (copy), Camera (copy), ServiceModule (copy)
    local v24 = p23 * 60;
    u3.WobbleLerp = u3.WobbleLerp:Lerp(Camera.settings.WalkWobble, 0.1 * v24);
    u3.BasePosition = u3.BasePosition:Lerp(Camera.settings.BaseOffset, 0.12 * v24);
    local v25 = 450 * v24;
    local v26 = 30 * v24;
    local MouseDelta = ServiceModule.UserInputService:GetMouseDelta();
    local v27 = math.cos((Camera.settings.IdleFrame - 3.5) * 3.5) / 90;
    local v28 = u3;
    v28.ViewmodelOffset = v28.ViewmodelOffset * (CFrame.new(-MouseDelta.X / v25, MouseDelta.Y / v25, 0) * CFrame.Angles(math.rad(MouseDelta.Y / v26), 0, (math.rad(-MouseDelta.X / v26))));
    u3.CurrentViewmodel.Handle.CFrame = ServiceModule.Camera.CFrame * u3.ViewmodelProperties.OffsetPosition * u3.ViewmodelOffset * CFrame.new(0, v27, 0) * CFrame.new(-(u3.WobbleLerp / 1.5) - u3.BasePosition / 5) * u3.ViewmodelProperties.OffsetRotation;
    u3.ViewmodelOffset = u3.ViewmodelOffset:Lerp(CFrame.identity, 0.125 * v24);
end;

function u3.SetViewmodel(p29: table, p30: userdata, p31, p32) -- Line: 196
    -- upvalues: u3 (copy), ServiceModule (copy), RunService (copy), Gui (copy)
    local v33 = p31 or u3.DefaultPosition;
    local v34 = p32 or u3.DefaultRotation;
    local Model = Instance.new("Model");
    Model.Name = p30.Name;
    local v35 = p30:Clone();

    for _, child in ipairs(v35:GetChildren()) do
        if child:IsA("BasePart") then
            child.CanCollide = false;
            child.Massless = true;
            child.CastShadow = false;
            child.Parent = Model;
        end;
    end;

    u3.CurrentViewmodel = Model;
    v35:Destroy();
    u3.ViewmodelProperties = {
        OffsetPosition = v33,
        OffsetRotation = v34
    };
    Model.Parent = ServiceModule.Camera;
    local v36 = u3;
    v36.ViewmodelOffset = v36.ViewmodelOffset + Vector3.new(-0, -4, -0);
    u3.Connections.RenderStepped = RunService.RenderStepped:Connect(u3.GlobalRenderStep);
    Gui.ItemHoverObjectChanged();
end;

function u3.ClearViewmodel(p37) -- Line: 226
    -- upvalues: u3 (copy), Gui (copy)
    if not u3.CurrentViewmodel then
        return;
    end;

    local Name = u3.CurrentViewmodel.Name;

    for _, v in pairs(u3.Connections) do
        if v.Connected then
            v:Disconnect();
        end;
    end;

    u3.Connections = {};
    u3.ViewmodelProperties = {};
    u3.CurrentViewmodel:Destroy();
    u3.CurrentViewmodel = nil;
    local v38 = u3.SelectionFunctions[Name];

    if not v38 then
        return;
    end;

    if v38.Selected then
        v38.Selected(false);
    end;

    Gui.ItemHoverObjectChanged();
end;

function u3.GetViewmodel(p39) -- Line: 249
    -- upvalues: u3 (copy)
    return u3.CurrentViewmodel;
end;

return u3;