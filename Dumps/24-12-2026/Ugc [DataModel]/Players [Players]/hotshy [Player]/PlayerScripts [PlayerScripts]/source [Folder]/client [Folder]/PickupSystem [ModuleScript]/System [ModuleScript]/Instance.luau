-- Decompiled with Potassium's decompiler.

local Parent = script.Parent.Parent;
local ServiceModule = require(Parent.ServiceModule);
local MobileService = require(Parent.MobileService);
local UserInputService = ServiceModule.UserInputService;
local PlayerInfoDetection = require(Parent.PlayerInfoDetection);
local Communication = require(Parent.Communication);
local ToolSystem = require(Parent.ToolSystem);
local InputActions = require(Parent.InputActions);
local Radial = require(game:GetService("ReplicatedStorage").Modules:WaitForChild("Radial"));
local Building = require(Parent.Building);
local HurtEffects = require(Parent.HurtEffects);
local TweenService = game:GetService("TweenService");
local Camera = ServiceModule.Camera;
local LocalPlayer = ServiceModule.LocalPlayer;
local Sine = Enum.EasingStyle.Sine;
local Linear = Enum.EasingStyle.Linear;
local In = Enum.EasingDirection.In;
local u1 = nil;
local ObjectHover = script.Parent.ObjectHover;
local Gui = require(script.Parent.Gui);
local SettingFolder = ServiceModule.SettingFolder;
local PickupGui = ServiceModule.MainGui.PickupGui;
local RotationIncrements = PickupGui.Axis.RotationIncrements;
local Sounds = ServiceModule.MainGui.Sounds;
local Crosshair = ServiceModule.PlayerGui.Crosshair;
local PopupGuis = ServiceModule.PlayerGui:WaitForChild("PopupGuis");
require(PopupGuis:WaitForChild("TvChannelGui"));
local u2 = Radial.new("{\"version\":1,\"size\":35,\"count\":116,\"columns\":29,\"rows\":4,\"images\":[\"rbxassetid://7237608648\"]}", Crosshair.Main.HoldE);
local u3 = Radial.new("{\"version\":1,\"size\":67,\"count\":225,\"columns\":15,\"rows\":15,\"images\":[\"rbxassetid://7238335607\"]}", Crosshair.Main.Throw);
local script_HoldValue = script.HoldValue;
local script_ThrowValue = script.ThrowValue;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
Random.new();
local _ = {
    Color3.new(1),
    Color3.new(0, 1),
    Color3.new(0, 0, 1),
    Color3.new(1, 1),
    Color3.new(1, 0, 1),
    Color3.new(0, 1, 1),
    Color3.new(1, 1, 1)
};
local _ = { Color3.new(1), Color3.new(1, 0, 0), Color3.new(0, 1, 0) };
local u8 = {
    PickupInfo = {
        SelectedAxis = "Y",
        Rotation = CFrame.identity,
        RotationAxis = {
            X = 0,
            Y = 0,
            Z = 0
        }
    }
};
local u9 = false;

function activateInteractCooldown(u10: number)
    -- upvalues: u9 (ref)
    if u9 == true then
        return;
    end;

    task.spawn(function() -- Line: 89
        -- upvalues: u9 (ref), u10 (copy)
        u9 = true;
        task.wait(u10);
        u9 = false;
    end);
end;

function CreateInventoryNotification(u11: userdata)
    -- upvalues: ServiceModule (copy)
    task.spawn(function() -- Line: 98
        -- upvalues: u11 (copy), ServiceModule (ref)
        local ViewportFrame = Instance.new("ViewportFrame");
        local WorldModel = Instance.new("WorldModel");
        WorldModel.Parent = ViewportFrame;

        if not u11.PrimaryPart then
            u11.PrimaryPart = u11:FindFirstChildWhichIsA("BasePart");
        end;

        local LookVector = u11.PrimaryPart.CFrame.LookVector;
        u11.Parent = WorldModel;
        local Camera2 = Instance.new("Camera");
        Camera2.FieldOfView = ServiceModule.Camera.FieldOfView;
        Camera2.CFrame = ServiceModule.Camera.CFrame;
        ViewportFrame.LightColor = Color3.new(0.9, 0.9, 0.9);
        ViewportFrame.Ambient = game.Lighting.OutdoorAmbient;
        ViewportFrame.BackgroundTransparency = 1;
        ViewportFrame.Size = UDim2.fromScale(1, 1);
        ViewportFrame.CurrentCamera = Camera2;
        local Inventory = ServiceModule.TopBar.Menus.Inventory;
        local v12 = Inventory.AbsolutePosition + Inventory.AbsoluteSize / 2;
        local v13 = ServiceModule.Camera:ScreenPointToRay(v12.X, v12.Y, 15);
        ViewportFrame.Parent = ServiceModule.MainGui.InventoryViewport;
        ServiceModule:Tween(ViewportFrame, {
            ImageTransparency = 1
        }, 1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out);
        ServiceModule:Tween(u11.PrimaryPart, {
            CFrame = CFrame.lookAt(v13.Origin + v13.Direction, LookVector)
        }, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        game:GetService("Debris"):AddItem(ViewportFrame, 1);
    end);
end;

function CreatePowerNotification(u14: number)
    -- upvalues: ServiceModule (copy), Crosshair (copy)
    if u14 < 10 or ServiceModule.SettingFolder:GetAttribute("ShowThrowEnergy") ~= true then
        return;
    end;

    task.spawn(function() -- Line: 135
        -- upvalues: Crosshair (ref), ServiceModule (ref), u14 (copy)
        local u15 = script.POWER_ALERT:Clone();
        u15.Content.Position = UDim2.new(-1, 11, 0.5);
        u15.Content.Amount.Position = UDim2.new(0, -8, 1);
        u15.Side.outline.Transparency = 1;
        u15.Side.Size = UDim2.new(0, 2, 0);
        u15.Parent = Crosshair.Main;
        ServiceModule:Tween(u15.Side, {
            Size = UDim2.new(0, 2, 1, -4)
        }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(u15.Side.outline, {
            Transparency = 0.7
        }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        task.wait(0.1);
        ServiceModule:Tween(u15.Content, {
            Position = UDim2.new(0, 11, 0.5)
        }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        ServiceModule:Tween(u15.Content.Amount, {
            Position = UDim2.fromScale(0, 1)
        }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(u15.Power, {
            Value = u14
        }, 1.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        local v16 = u15.Power.Changed:Connect(function() -- Line: 157
            -- upvalues: u15 (copy)
            u15.Content.Amount.Text = string.format("%.1f%%", u15.Power.Value);
        end);

        if u14 == 100 then
            ServiceModule:AdvTween(u15.Content.Amount, {
                TextColor3 = Color3.new(1, 1, 0)
            }, 0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 35, true, 0);
        else
            ServiceModule:AdvTween(u15.Content.Amount, {
                TextColor3 = Color3.new(0.9, 0.9, 0.9)
            }, 0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 25, true, 0);
        end;

        task.wait(1.4);
        ServiceModule:Tween(u15.Side, {
            BackgroundTransparency = 1
        }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        ServiceModule:Tween(u15.Side.outline, {
            Transparency = 1
        }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        ServiceModule:Tween(u15.Content.Title, {
            TextTransparency = 1
        }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        ServiceModule:Tween(u15.Content.Title.outline, {
            Transparency = 1
        }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        ServiceModule:Tween(u15.Content.Amount, {
            TextTransparency = 1
        }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        ServiceModule:Tween(u15.Content.Amount.outline, {
            Transparency = 1
        }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        game:GetService("Debris"):AddItem(u15, 2);
        task.wait(2);
        v16:Disconnect();
    end);
end;

local u17 = nil;

local function GamepadBumperScope(p18) -- Line: 190
    -- upvalues: Building (copy), UserInputService (copy), LocalPlayer (copy)
    local v19 = p18 * 60;
    local ScrollDistance = Building:GetScrollDistance();

    if UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR1) then
        Building:SetScrollDistance((math.clamp(ScrollDistance + 0.2 * v19, 2.1, LocalPlayer:GetAttribute("ScrollDistance"))));

        return;
    end;

    if UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL1) then
        Building:SetScrollDistance((math.clamp(ScrollDistance - 0.2 * v19, 2.1, LocalPlayer:GetAttribute("ScrollDistance"))));
    end;
end;

function u8.UpdateBoundingBox(p20) -- Line: 201
    -- upvalues: Building (copy), PickupGui (copy), SettingFolder (copy)
    local ReplicatedModel = Building:GetReplicatedModel();

    if not ReplicatedModel then
        return;
    end;

    local math_clamp_ret = math.clamp(ReplicatedModel.PrimaryPart.Size.Magnitude / 2.5, 0.4, 1.5);

    for _, child in pairs(PickupGui.HandleViewport.Gizmo:GetChildren()) do
        child.CFrame = ReplicatedModel.PrimaryPart.CFrame;
        child.Size = Building.RotationGizmoSizes[child.Name] * math_clamp_ret;
    end;

    local TouchingParts, _ = Building:GetTouchingParts(ReplicatedModel);
    local v21 = Building:NearPreviousPosition();
    local v22 = TouchingParts or v21;
    local Attribute = SettingFolder:GetAttribute("PickupHighlights");
    PickupGui.ItemCollisionBox.Visible = v22;
    PickupGui.ItemCollisionBox.SurfaceTransparency = Attribute and 1 or 0.96;
    local v23;

    if Attribute then
        v23 = v22;
    else
        v23 = false;
    end;

    PickupGui.Highlight.Enabled = v23;

    if v22 then
        Color3.new(1, 1, 1);
        local v24 = Building:TouchingHumanoid(ReplicatedModel);
        local v25;

        if v24 then
            v25 = Building.BoundColors.Unavailable;
        elseif v21 and not v24 then
            v25 = Building.BoundColors.SnapClose;
        else
            v25 = Building.BoundColors.Available;
        end;

        PickupGui.Highlight.FillColor = v25;
        PickupGui.Highlight.OutlineColor = v25;
        PickupGui.ItemCollisionBox.Color3 = v25;
        PickupGui.ItemCollisionBox.SurfaceColor3 = v25;
    end;
end;

function u8.AdjustDistance(p26) -- Line: 240
    -- upvalues: Building (copy), InputActions (copy), Sounds (copy), LocalPlayer (copy)
    if Building:IsHolding() then
        if InputActions:IsActionHeld("CtrlBuild") then
            p26 = p26 / 2;
            Sounds.scroll.Volume = 0.08;
        elseif InputActions:IsActionHeld("ShiftBuild") then
            p26 = p26 * 2;
            Sounds.scroll.Volume = 0.24;
        else
            Sounds.scroll.Volume = 0.15;
        end;

        Sounds.scroll:Play();
        local v27 = Building:GetScrollDistance() + p26;
        Building:SetScrollDistance((math.clamp(v27, 2.1, LocalPlayer:GetAttribute("ScrollDistance"))));
    end;
end;

function SetTrueAmount(p28)
    -- upvalues: ServiceModule (copy)
    ServiceModule:Tween(script.RotationValue, {
        Value = p28
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
end;

function u8.UpdateIncrement() -- Line: 260
    -- upvalues: Building (copy), InputActions (copy), ServiceModule (copy), RotationIncrements (copy), SettingFolder (copy)
    if not Building:IsHolding() then
        return;
    end;

    local v29 = InputActions:IsActionHeld("ShiftBuild");
    local v30 = InputActions:IsActionHeld("CtrlBuild");
    local v31 = v29 and v30;

    if v31 then
        ServiceModule:Tween(RotationIncrements.TrueAmount, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Reset, {
            TextTransparency = 0,
            TextStrokeTransparency = 0.5
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    else
        ServiceModule:Tween(RotationIncrements.TrueAmount, {
            TextTransparency = 0,
            TextStrokeTransparency = 0.5
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Reset, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end;

    local v32;

    if v31 then
        v32 = Vector2.new(1, 0.5);
        ServiceModule:Tween(RotationIncrements.base.Shift, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Ctrl, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Default, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    elseif v30 then
        v32 = Vector2.zero;
        SetTrueAmount(SettingFolder:GetAttribute("CtrlRotationIncrement"));
        ServiceModule:Tween(RotationIncrements.base.Ctrl, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Shift, {
            TextTransparency = 0.96,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Default, {
            TextTransparency = 0.6,
            TextStrokeTransparency = 0.9
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    elseif v29 then
        v32 = Vector2.new(0, 1);
        SetTrueAmount(SettingFolder:GetAttribute("ShiftRotationIncrement"));
        ServiceModule:Tween(RotationIncrements.base.Shift, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Ctrl, {
            TextTransparency = 0.96,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Default, {
            TextTransparency = 0.6,
            TextStrokeTransparency = 0.9
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    else
        v32 = Vector2.new(0, 0.5);
        SetTrueAmount(SettingFolder:GetAttribute("RotationIncrement"));
        ServiceModule:Tween(RotationIncrements.base.Default, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Shift, {
            TextTransparency = 0.6,
            TextStrokeTransparency = 0.9
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(RotationIncrements.base.Ctrl, {
            TextTransparency = 0.6,
            TextStrokeTransparency = 0.9
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end;

    ServiceModule:Tween(RotationIncrements.base, {
        AnchorPoint = v32
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
end;

local function PickupRenderLoop(p33) -- Line: 303
    -- upvalues: Building (copy), Camera (copy), Crosshair (copy), ServiceModule (copy), u8 (copy)
    local ReplicatedModel = Building:GetReplicatedModel();

    if not ReplicatedModel then
        warn("No model");

        return;
    end;

    if not ReplicatedModel.PrimaryPart then
        warn("No primary part in model");

        return;
    end;

    local ScrollDistance = Building:GetScrollDistance();
    local v34 = Camera:ScreenPointToRay(Crosshair.bg_cursor.AbsolutePosition.X, Crosshair.bg_cursor.AbsolutePosition.Y);
    local Position = (workspace:Raycast(v34.Origin, v34.Direction * ScrollDistance, Building.Parameters) or {
        Position = CFrame.new(v34.Origin + v34.Direction * ScrollDistance)
    }).Position;
    local v35 = {};
    local Attribute = ServiceModule.PlayerInfo.Settings:GetAttribute("SnapToGridRange");
    v35.X = math.floor(Position.X / Attribute + 0.5) * Attribute;
    v35.Y = math.floor(Position.Y / Attribute + 0.5) * Attribute;
    v35.Z = math.floor(Position.Z / Attribute + 0.5) * Attribute;
    local Vector3_new_ret = Vector3.new(v35.X, v35.Y, v35.Z);
    local v36 = CFrame.new(Vector3_new_ret) * u8.PickupInfo.Rotation;
    Building:SetTargetCFrame(v36);
    ReplicatedModel:PivotTo(ReplicatedModel:GetPivot():Lerp(v36, 0.26 * (p33 * 60)));
    u8:UpdateBoundingBox();
end;

function Pickup()
    -- upvalues: Building (copy), ServiceModule (copy), PlayerInfoDetection (copy), Camera (copy), SettingFolder (copy), PickupGui (copy), Gui (copy), InputActions (copy), u17 (ref), GamepadBumperScope (copy), u1 (ref), PickupRenderLoop (copy)
    if not Building:CanPickUp() then
        return;
    end;

    local ModelAtCrosshair = Building:GetModelAtCrosshair();

    if not ModelAtCrosshair then
        return;
    end;

    local v37 = {
        Model = ModelAtCrosshair.Model
    };
    local Remotes, _ = ServiceModule:GetRemotes();
    local v38, v39 = Remotes:InvokeServer("Pickup", v37);

    if not v38 then
        return;
    end;

    PlayerInfoDetection:AddToItemData(v39.Model.Name);
    Building.Parameters.FilterDescendantsInstances = { ServiceModule.Character, Camera, v39.Parts };
    Building:SetHoldingModel(v39.Model);
    Building:SetTargetCFrame(v39.SentCFrame);

    if SettingFolder:GetAttribute("ShowLastPositionGhost") == true then
        local v40 = v39.Model:Clone();
        v40.PrimaryPart.Anchored = true;

        for _, descendant in pairs(v40:GetDescendants()) do
            if descendant:IsA("BasePart") then
                if descendant:IsA("MeshPart") then
                    descendant.TextureID = "";
                end;

                descendant.Anchored = true;
                descendant.Color = Color3.new(1, 1, 1);
                descendant.Material = Enum.Material.ForceField;
                descendant.CanCollide = false;
                descendant.CanTouch = false;
                descendant.CanQuery = false;
                descendant.Transparency = 0.8;
                descendant.Size = descendant.Size + Vector3.new(0.005, 0.005, 0.005);
            else
                descendant:Destroy();
            end;
        end;

        v40:PivotTo(v39.SentCFrame);
        v40.Name = "PreviousGhostModel";
        v40.Parent = workspace.CurrentCamera;
    end;

    local v41 = v39.Model:Clone();
    Building:SetReplicatedModel(v41);
    PickupGui.HandleViewport.CurrentCamera = Camera;
    PickupGui.HandleViewport.Visible = true;
    PickupGui.Highlight.Adornee = v41;
    PickupGui.ItemCollisionBox.Adornee = v41;
    v41.PrimaryPart.Anchored = true;

    for _, descendant in ipairs(v41:GetDescendants()) do
        if descendant:IsA("Constraint") then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Transparency = 1 - (1 - descendant:GetAttribute("OriginalTransparency")) * Building.DefaultTransparency;
        elseif descendant:IsA("Decal") then
            descendant.Transparency = 1 - (1 - descendant:GetAttribute("OriginalTransparency")) * Building.DefaultTransparency / 1.5;
        elseif descendant:IsA("ImageLabel") then
            descendant.ImageTransparency = 1 - (1 - descendant:GetAttribute("OriginalImageTransparency")) * Building.DefaultTransparency / 1.5;
        end;
    end;

    local Part = Instance.new("Part");
    Part.CFrame = v41.PrimaryPart.CFrame;
    Part.Name = "HIGHLIGHT_ENABLER";
    Part.Size = Vector3.new(0.001, 0.001, 0.001);
    Part.CastShadow = false;
    Part.CanCollide = false;
    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = Part;
    WeldConstraint.Part1 = v41.PrimaryPart;
    Part.Parent = v41;
    WeldConstraint.Parent = Part;
    v41.Name = "ReplicatedModel";
    v41.Parent = workspace.CurrentCamera;

    for _, descendant in ipairs(v39.Model:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Transparency = 1;
        elseif descendant:IsA("Decal") then
            descendant.Transparency = 1;
        elseif descendant:IsA("ImageLabel") then
            descendant.ImageTransparency = 1;
        elseif descendant:IsA("Light") then
            descendant.Enabled = false;
        elseif descendant:IsA("ParticleEmitter") then
            descendant:Clear();
            descendant.Enabled = false;
        end;
    end;

    Gui.ItemHoverObjectChanged();
    Building:SetTargetCFrame(v39.SentCFrame);

    if InputActions:GetInputType() == "Gamepad" then
        u17 = ServiceModule.RunService.Heartbeat:Connect(GamepadBumperScope);
    end;

    u1 = ServiceModule.RunService.Heartbeat:Connect(PickupRenderLoop);
end;

function u8.SecondInteract() -- Line: 466
    -- upvalues: Building (copy), u9 (ref), ServiceModule (copy), Sounds (copy), Communication (copy)
    if not Building:CanInteract() then
        return;
    end;

    local ModelAtCrosshair = Building:GetModelAtCrosshair();

    if not ModelAtCrosshair then
        return;
    end;

    local Model = ModelAtCrosshair.Model;

    if u9 then
        return;
    end;

    if ServiceModule.CollectionService:HasTag(Model, "Interactable") then
        activateInteractCooldown(1);
        local Remotes, _ = ServiceModule:GetRemotes();
        local v42, _ = Remotes:InvokeServer("Interact", {
            Model = Model
        });

        if not v42 then
        end;
    elseif ServiceModule.CollectionService:HasTag(Model, "Storable") then
        activateInteractCooldown(0.3333333333333333);
        local v43 = Model:Clone();
        local Remotes, _ = ServiceModule:GetRemotes();
        local v44, v45 = Remotes:InvokeServer("Store", {
            Model = Model
        });

        if not v44 then
            if v45 then
                if v45:find("Inventory") then
                    Sounds.FullInventory:Play();
                end;

                Communication:CreateScreenMessage(v45);
            end;

            v43:Destroy();

            return;
        end;

        Sounds.Store:Play();
        CreateInventoryNotification(v43);
    end;
end;

function u8.Drop(p46: boolean, p47: number) -- Line: 520
    -- upvalues: Building (copy), Communication (copy), ServiceModule (copy), Camera (copy), u8 (copy), PickupGui (copy), u1 (ref), u17 (ref), Sounds (copy), Crosshair (copy)
    local v48 = p47 or 0;
    local ReplicatedModel = Building:GetReplicatedModel();

    if not Building:IsHolding() then
        return Communication:CreateScreenMessage(Building.CannotDrop);
    end;

    if Building:TouchingHumanoid(ReplicatedModel) and ServiceModule.Humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
        return Communication:CreateScreenMessage(Building.CannotDrop);
    end;

    local v49 = {
        EndCFrame = Building:GetTargetCFrame(),
        Throw = p46,
        CameraCFrame = Camera.CFrame.LookVector,
        ThrowPower = v48
    };
    local string_format_ret = string.format("%.1f", v48 * 100);
    local Remotes, _ = ServiceModule:GetRemotes();
    local v50, v51 = Remotes:InvokeServer("Drop", v49);

    if not v50 then
        Communication:CreateScreenMessage(Building.CannotDrop);

        return;
    end;

    u8.InputSheet.Throw.InputEnded();
    PickupGui.HandleViewport.Visible = false;
    PickupGui.Highlight.Adornee = nil;
    PickupGui.ItemCollisionBox.Adornee = nil;

    for _, v in next, v51.Model:GetDescendants() do
        if v:IsA("BasePart") then
            v.Transparency = v:GetAttribute("OriginalTransparency");
        elseif v:IsA("Decal") then
            v.Transparency = v:GetAttribute("OriginalTransparency");
        elseif v:IsA("ImageLabel") then
            v.ImageTransparency = v:GetAttribute("OriginalImageTransparency");
        elseif v:IsA("ParticleEmitter") then
            v.Enabled = true;
        end;
    end;

    if v51.Lights then
        for _, v in pairs(v51.Lights) do
            v[1].Enabled = v[2];
        end;
    end;

    Building.Parameters.FilterDescendantsInstances = { ServiceModule.Character, Camera };
    u1:Disconnect();

    if u17 then
        u17:Disconnect();
    end;

    ReplicatedModel:Destroy();
    Building:SetReplicatedModel(nil);

    if Camera:FindFirstChild("PreviousGhostModel") then
        Camera.PreviousGhostModel:Destroy();
    end;

    if v51.Anchor == true then
        for _, descendant in ipairs(v51.Model:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                descendant.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            end;
        end;

        v51.Model:PivotTo(v51.SentCFrame);
        Sounds.Anchor:Play();
        coroutine.wrap(function() -- Line: 608
            -- upvalues: ServiceModule (ref), Crosshair (ref)
            for i = 1, math.random(2, 7) do
                local coroutine_create_ret = coroutine.create(function() -- Line: 610
                    -- upvalues: ServiceModule (ref), Crosshair (ref)
                    local math_random_ret = math.random(3, 8);
                    local math_random_ret2 = math.random(-3, 3);
                    local math_random_ret3 = math.random(-15, 15);
                    local math_random_ret4 = math.random(-17, -8);
                    local v52 = math.random(0, 30) / 100;
                    local math_random_ret5 = math.random();
                    local math_random_ret6 = math.random(2, 4);
                    local UDim2_fromOffset_ret = UDim2.fromOffset(math_random_ret6, math_random_ret6);
                    local u53 = script.Spark:Clone();
                    u53.BackgroundTransparency = v52;
                    u53.Position = UDim2.fromScale(math_random_ret5, 0.5);
                    u53.Size = UDim2_fromOffset_ret;
                    ServiceModule:Tween(u53, {
                        BackgroundColor3 = Color3.fromRGB(255, 179, 0)
                    }, 0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
                    u53.Parent = Crosshair.Main;
                    local u54 = nil;
                    u54 = ServiceModule.RunService.Heartbeat:Connect(function(p55) -- Line: 636
                        -- upvalues: u53 (copy), math_random_ret2 (copy), math_random_ret (ref), math_random_ret3 (copy), math_random_ret4 (copy), u54 (ref)
                        local v56 = p55 * 60;
                        local v57 = u53;
                        v57.Position = v57.Position + UDim2.fromOffset(math_random_ret2 * v56, -math_random_ret * v56);
                        local v58 = u53;
                        v58.Rotation = v58.Rotation + math_random_ret3 * v56;
                        math_random_ret = math_random_ret - 0.4 * v56;

                        if math_random_ret < math_random_ret4 then
                            u53:Destroy();
                            u54:Disconnect();
                        end;
                    end);
                end);
                coroutine.resume(coroutine_create_ret);
                task.wait();
                local _ = i;
            end;
        end)();
    end;

    if v51.Type == "Throw" then
        if v51.EnergyPercent <= 0.5 then
            local string_format = string.format;
            local Attribute = ServiceModule.Humanoid:GetAttribute("Energy");
            Communication:CreateScreenMessage(string_format("Your throw power is low due to your energy. (%i%%)", (math.ceil(Attribute))));
        end;

        CreatePowerNotification((tonumber(string_format_ret)));
    end;
end;

function u8.ResetRotation() -- Line: 658
    -- upvalues: u8 (copy)
    u8.PickupInfo.Rotation = CFrame.Angles(0, 0, 0);
end;

function u8.Rotate() -- Line: 662
    -- upvalues: Building (copy), u8 (copy), SettingFolder (copy), InputActions (copy), Sounds (copy)
    if not Building:IsHolding() then
        return;
    end;

    local SelectedAxis = u8.PickupInfo.SelectedAxis;
    local Attribute = SettingFolder:GetAttribute("RotationIncrement");
    local Vector3_FromAxis_ret = Vector3.FromAxis(Enum.Axis[SelectedAxis]);
    local v59 = InputActions:IsActionHeld("ShiftBuild");
    local v60 = InputActions:IsActionHeld("CtrlBuild");

    if v59 then
        Attribute = SettingFolder:GetAttribute("ShiftRotationIncrement");
    elseif v60 then
        Attribute = SettingFolder:GetAttribute("CtrlRotationIncrement");
    end;

    if v59 and v60 then
        u8.ResetRotation();
    else
        local PickupInfo = u8.PickupInfo;
        PickupInfo.Rotation = PickupInfo.Rotation * CFrame.fromAxisAngle(Vector3_FromAxis_ret, (math.rad(Attribute)));
    end;

    Sounds.RotationSounds[SelectedAxis]:Play();
end;

function u8.SelectAxis(p61: string) -- Line: 685
    -- upvalues: Building (copy), u8 (copy), PickupGui (copy)
    if not Building:IsHolding() then
        return;
    end;

    local SelectedAxis = u8.PickupInfo.SelectedAxis;
    u8.PickupInfo.SelectedAxis = p61;
    local v62 = PickupGui.Axis:FindFirstChild(SelectedAxis .. "_Axis");
    local v63 = PickupGui.Axis:FindFirstChild(p61 .. "_Axis");

    for _, child in pairs(PickupGui.HandleViewport.Gizmo:GetChildren()) do
        child.Transparency = child.Name == p61 and 0 or 0.5;
    end;

    if v62 and v63 then
        v62.ImageTransparency = 0.35;
        v62.ImageColor3 = Color3.fromRGB(94, 94, 94);
        v63.ImageTransparency = 0;
        v63.ImageColor3 = Color3.new(1, 1, 1);
    end;
end;

function u8.VipDelete() -- Line: 706
    -- upvalues: LocalPlayer (copy), Building (copy), ServiceModule (copy), Communication (copy)
    if LocalPlayer.Permissions:GetAttribute("Spawn") ~= true then
        return;
    end;

    if Building:IsHolding() then
        return;
    end;

    local ModelAtCrosshair = Building:GetModelAtCrosshair();

    if not ModelAtCrosshair then
        return;
    end;

    local v64 = {
        Model = ModelAtCrosshair.Model
    };
    local Remotes, _ = ServiceModule:GetRemotes();
    local v65, _ = Remotes:InvokeServer("VipDelete", v64);

    if not v65 then
        return;
    end;

    Communication:CreateScreenMessage(string.format("%s deleted.", ModelAtCrosshair.Model:GetAttribute("DisplayName") or ModelAtCrosshair.Model.Name));
end;

function u8.VipDuplicate() -- Line: 720
    -- upvalues: LocalPlayer (copy), Building (copy), ServiceModule (copy), Communication (copy)
    if LocalPlayer.Permissions:GetAttribute("Spawn") ~= true then
        return;
    end;

    if Building:IsHolding() then
        return;
    end;

    local ModelAtCrosshair = Building:GetModelAtCrosshair();

    if not ModelAtCrosshair then
        return;
    end;

    local v66 = {
        Model = ModelAtCrosshair.Model
    };
    local Remotes, _ = ServiceModule:GetRemotes();
    local v67, _ = Remotes:InvokeServer("VipDuplicate", v66);

    if not v67 then
        return;
    end;

    Communication:CreateScreenMessage(string.format("%s duplicated.", ModelAtCrosshair.Model:GetAttribute("DisplayName") or ModelAtCrosshair.Model.Name));
end;

function u8.OnClientEvent(p68, p69) -- Line: 734
    -- upvalues: HurtEffects (copy)
    if p68 == "EmployeePunch" then
        HurtEffects:HitShock();
    end;
end;

u8.InputSheet = {};
u8.InputSheet.MainInteract = {
    Complete = function(p70) -- Line: 744
        -- upvalues: Crosshair (copy)
        Crosshair.Main.HoldE.Visible = false;

        if p70 ~= Enum.PlaybackState.Completed then
            return;
        end;

        Pickup();
    end,

    InputBegan = function() -- Line: 750
        -- upvalues: Building (copy), ObjectHover (copy), u8 (copy), Communication (copy), Crosshair (copy), Linear (copy), Sine (copy), In (copy), u6 (ref), TweenService (copy), script_HoldValue (copy), u7 (ref)
        if not Building:CanPickUp() or ObjectHover.Value == nil then
            if Building:IsHolding() then
                u8.Drop();
            end;

            return;
        end;

        if ObjectHover.Value ~= nil and Building:HoldingTool() then
            Communication:CreateScreenMessage("Cannot pick up object while having an item selected.");

            return;
        end;

        Crosshair.Main.HoldE.Visible = true;
        local v71 = (Building:GetItemModule(ObjectHover.Value) or {}).PickupTime or 0.75;
        local v72;

        if v71 >= 2 then
            v72 = Linear;
        else
            v72 = Sine;
        end;

        u6 = TweenService:Create(script_HoldValue, TweenInfo.new(v71, v72, In), {
            Value = 1
        });
        u7 = u6.Completed:Connect(u8.InputSheet.MainInteract.Complete);
        u6:Play();
    end,

    InputEnded = function() -- Line: 773
        -- upvalues: u6 (ref), script_HoldValue (copy), u7 (ref)
        if u6 then
            u6:Cancel();
        end;

        script_HoldValue.Value = 0;
        u6 = nil;
        u7 = nil;
    end
};
u8.InputSheet.Throw = {
    Complete = function() -- Line: 786
        -- upvalues: Crosshair (copy)
        Crosshair.Main.Throw.Visible = false;
    end,

    InputBegan = function() -- Line: 790
        -- upvalues: Building (copy), Crosshair (copy), u4 (ref), TweenService (copy), script_ThrowValue (copy), u5 (ref), u8 (copy)
        if Building:IsHolding() then
            Crosshair.Main.Throw.Visible = true;
            u4 = TweenService:Create(script_ThrowValue, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, 0), {
                Value = 1
            });
            u5 = u4.Completed:Connect(u8.InputSheet.Throw.Complete);
            u4:Play();
        end;
    end,

    InputEnded = function() -- Line: 803
        -- upvalues: u4 (ref), u5 (ref), u8 (copy), script_ThrowValue (copy)
        if u4 then
            u4:Cancel();
            u5 = nil;
            u4 = nil;
            u8.Drop(true, script_ThrowValue.Value);
            script_ThrowValue.Value = 0;
        end;
    end
};
u8.InputSheet.Zoom = {
    In = function() -- Line: 818
        -- upvalues: u8 (copy)
        u8.AdjustDistance(-1);
    end,

    Out = function() -- Line: 819
        -- upvalues: u8 (copy)
        u8.AdjustDistance(1);
    end
};
u8.InputSheet.Axis = {
    X = function() -- Line: 823
        -- upvalues: u8 (copy)
        u8.SelectAxis("X");
    end,

    Y = function() -- Line: 824
        -- upvalues: u8 (copy)
        u8.SelectAxis("Y");
    end,

    Z = function() -- Line: 825
        -- upvalues: u8 (copy)
        u8.SelectAxis("Z");
    end
};
u8.InputSheet.MobileInteract = {
    MouseButton1 = {
        Begin = function() -- Line: 830
            -- upvalues: ToolSystem (copy)
            ToolSystem:MobileInteract("MouseButton1", "Begin");
        end,

        End = function() -- Line: 833
            -- upvalues: ToolSystem (copy)
            ToolSystem:MobileInteract("MouseButton1", "End");
        end
    },
    MouseButton2 = {
        Begin = function() -- Line: 838
            -- upvalues: ToolSystem (copy)
            ToolSystem:MobileInteract("MouseButton2", "Begin");
        end,

        End = function() -- Line: 841
            -- upvalues: ToolSystem (copy)
            ToolSystem:MobileInteract("MouseButton2", "End");
        end
    }
};
local u73 = {};

function BindMobileEvents()
    -- upvalues: MobileService (copy), u73 (copy), u8 (copy)
    local JumpButton = MobileService:GetJumpButton();

    if not JumpButton then
        return;
    end;

    for _, v in u73 do
        v:Disconnect();
    end;

    u73.PickupDown = JumpButton.Pickup.MouseButton1Down:Connect(u8.InputSheet.MainInteract.InputBegan);
    u73.PickupUp = JumpButton.Pickup.MouseButton1Up:Connect(u8.InputSheet.MainInteract.InputEnded);
    u73.Interact = JumpButton.Interact.Activated:Connect(u8.SecondInteract);
    u73.InventoryInteract = JumpButton.Inventory.Activated:Connect(u8.SecondInteract);
    u73.Mouse1Down = JumpButton.MouseButton1.MouseButton1Down:Connect(u8.InputSheet.MobileInteract.MouseButton1.Begin);
    u73.Mouse1Up = JumpButton.MouseButton1.MouseButton1Up:Connect(u8.InputSheet.MobileInteract.MouseButton1.End);
    u73.Mouse2Down = JumpButton.MouseButton2.MouseButton1Down:Connect(u8.InputSheet.MobileInteract.MouseButton2.Begin);
    u73.Mouse2Up = JumpButton.MouseButton2.MouseButton1Up:Connect(u8.InputSheet.MobileInteract.MouseButton2.End);
end;

BindMobileEvents();
MobileService.JumpButtonAdded.Event:Connect(BindMobileEvents);
PickupGui.MobileHold.Rotate.Activated:Connect(u8.Rotate);
PickupGui.MobileHold.Drop.Activated:Connect(u8.Drop);
PickupGui.MobileHold.Push.Activated:Connect(u8.InputSheet.Zoom.Out);
PickupGui.MobileHold.Bring.Activated:Connect(u8.InputSheet.Zoom.In);
PickupGui.MobileHold.Throw.MouseButton1Down:Connect(u8.InputSheet.Throw.InputBegan);
PickupGui.MobileHold.Throw.MouseButton1Up:Connect(u8.InputSheet.Throw.InputEnded);
PickupGui.Axis.X_Axis.Activated:Connect(u8.InputSheet.Axis.X);
PickupGui.Axis.Y_Axis.Activated:Connect(u8.InputSheet.Axis.Y);
PickupGui.Axis.Z_Axis.Activated:Connect(u8.InputSheet.Axis.Z);
PickupGui.Axis.Reset.Activated:Connect(u8.ResetRotation);

function HoldValueChanged()
    -- upvalues: u2 (copy)
    u2:UpdateLabel(script.HoldValue.Value);
end;

function ThrowValueChanged()
    -- upvalues: ServiceModule (copy), Crosshair (copy), u3 (copy)
    local Value = script.ThrowValue.Value;
    local v74 = ServiceModule:lerp(0, 113, Value) / 360;
    Crosshair.Main.Throw.ImageColor3 = Color3.fromHSV(v74, 0.7411764705882353, 0.807843137254902);
    u3:UpdateLabel(Value);
end;

function RotationValueChanged()
    -- upvalues: RotationIncrements (copy)
    local math_round_ret = math.round(script.RotationValue.Value);
    RotationIncrements.TrueAmount.Text = ("%i°"):format(math_round_ret);
end;

script.HoldValue.Changed:Connect(HoldValueChanged);
script.ThrowValue.Changed:Connect(ThrowValueChanged);
script.RotationValue.Changed:Connect(RotationValueChanged);
ObjectHover.Changed:Connect(u8.InputSheet.MainInteract.InputEnded);
local _, v75 = ServiceModule:GetRemotes();
u8.DiedEvent = ServiceModule.Humanoid.Died:Connect(u8.Drop);
u8.ClientEvent = v75.OnClientEvent:Connect(u8.OnClientEvent);
LocalPlayer.CharacterAdded:Connect(function(p76) -- Line: 918
    -- upvalues: ServiceModule (copy), u8 (copy)
    local _, v77 = ServiceModule:GetRemotes();
    u8.DiedEvent = p76:WaitForChild("Humanoid").Died:Connect(u8.Drop);
    u8.ClientEvent = v77.OnClientEvent:Connect(u8.OnClientEvent);
end);

return u8;