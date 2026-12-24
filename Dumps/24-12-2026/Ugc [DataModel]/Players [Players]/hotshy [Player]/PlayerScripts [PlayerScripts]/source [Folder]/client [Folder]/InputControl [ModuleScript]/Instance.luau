-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local ServiceModule = require(script.Parent.ServiceModule);
local MobileService = require(script.Parent.MobileService);
local InputFunctions = require(script.Parent.InputFunctions);
require(script.Parent.Communication);
local ToolSystem = require(script.Parent.ToolSystem);
local Playerlist = require(script.Parent.Playerlist);
local MenuInputs = require(script.Parent.GUI.GuiMenus.MenuInputs);
local PictureMode = require(script.Parent.GUI.PictureMode);
local InputActions = require(script.Parent.InputActions);
local Building = require(script.Parent.Building);
local System = require(script.Parent.PickupSystem):GetSystem();
local script_EmoteMenu = require(script.EmoteMenu);
local u1 = {
    PcKeybinds = ServiceModule.PlayerInfo.PcKeybinds,
    LastInputType = nil,
    InputBeganTable = {
        Run = InputFunctions.StartRun,
        ToggleRun = InputFunctions.ToggleRun,
        Crouch = InputFunctions.DetermineCrouch,
        Zoom = InputFunctions.StartZoom,
        TogglePlayerlist = Playerlist.TogglePlayerlist,
        PictureMode = PictureMode,
        MouseButton1 = ToolSystem.ConsumeBegan,
        MouseButton2 = ToolSystem.Button2ConsumeBegan,
        EmoteMenu = script_EmoteMenu.ToggleMenu,
        OpenMod = MenuInputs.Actions.Open.Mod,
        OpenObjectives = MenuInputs.Actions.Open.Objectives,
        OpenExtras = MenuInputs.Actions.Open.Extras,
        OpenSettings = MenuInputs.Actions.Open.Settings,
        OpenInventory = MenuInputs.Actions.Open.Inventory,
        MainInteract = System.InputSheet.MainInteract.InputBegan,
        SecondInteract = System.SecondInteract,
        Throw = System.InputSheet.Throw.InputBegan,
        Whistle = InputFunctions.Whistle,
        PushEmployee = InputFunctions.PushEmployee,
        VipDelete = System.VipDelete,
        VipDuplicate = System.VipDuplicate,
        Rotate = System.Rotate,
        ResetRotation = System.ResetRotation,
        AxisX = System.InputSheet.Axis.X,
        AxisY = System.InputSheet.Axis.Y,
        AxisZ = System.InputSheet.Axis.Z,
        ZoomItemIn = System.InputSheet.Zoom.In,
        ZoomItemOut = System.InputSheet.Zoom.Out,
        ShiftBuild = System.UpdateIncrement,
        CtrlBuild = System.UpdateIncrement
    },
    InputChangedTable = {},
    InputEndedTable = {
        Run = InputFunctions.StopRun,
        Zoom = InputFunctions.StopZoom,
        MouseButton1 = ToolSystem.ConsumeEnded,
        MouseButton2 = ToolSystem.Button2ConsumeEnded,
        MainInteract = System.InputSheet.MainInteract.InputEnded,
        Throw = System.InputSheet.Throw.InputEnded,
        ShiftBuild = System.UpdateIncrement,
        CtrlBuild = System.UpdateIncrement
    }
};

function ApplyActions(p2: userdata, p3: userdata)
    -- upvalues: InputActions (copy), u1 (copy)
    InputActions.KeybindScope = p2;
    local ListOfActions = InputActions:GetListOfActions(p3.KeyCode);

    for _, v in ipairs(ListOfActions) do
        if u1.InputBeganTable[v] then
            u1.InputBeganTable[v]();
        end;
    end;
end;

function InputBegan(p4: userdata, p5: any)
    -- upvalues: ServiceModule (copy), InputActions (copy), ToolSystem (copy), Building (copy), InputFunctions (copy)
    if p4.KeyCode == Enum.KeyCode.F9 then
        game.StarterGui:GetCore("DevConsoleVisible");
        ServiceModule.MainGui.TopBar.Menus.Console.Visible = true;
    end;

    if p5 then
        return;
    end;

    if table.find(InputActions.UserInputTypeFormat.Mice, p4.UserInputType) then
        for _, child in ipairs(ServiceModule.MainGui.Menus:GetChildren()) do
            if child.Visible then
                return;
            end;
        end;

        if ToolSystem:GetViewmodel() then
            ToolSystem:Interact(p4);

            return;
        end;

        local HumanoidAtCrosshair = Building:GetHumanoidAtCrosshair();

        if HumanoidAtCrosshair then
            InputFunctions.PushEmployee(HumanoidAtCrosshair.Humanoid);
        end;
    else
        if table.find(InputActions.UserInputTypeFormat.PC, p4.UserInputType) then
            ApplyActions(InputActions.PcKeybinds, p4);

            return;
        end;

        if table.find(InputActions.UserInputTypeFormat.Gamepad, p4.UserInputType) then
            ApplyActions(InputActions.ConsoleKeybinds, p4);
        end;
    end;
end;

function InputChanged(p6: userdata, p7: any)
    -- upvalues: System (copy)
    if p7 then
        return;
    end;

    if p6.UserInputType == Enum.UserInputType.MouseWheel then
        System.AdjustDistance(p6.Position.Z);
    end;
end;

function InputEnded(p8: userdata, p9: any)
    -- upvalues: InputActions (copy), ServiceModule (copy), ToolSystem (copy), u1 (copy)
    if p9 then
        return;
    end;

    if table.find(InputActions.UserInputTypeFormat.Mice, p8.UserInputType) then
        for _, child in ipairs(ServiceModule.MainGui.Menus:GetChildren()) do
            if child.Visible then
                return;
            end;
        end;

        if ToolSystem:GetViewmodel() then
            ToolSystem:Interact(p8);
        end;
    else
        local ListOfActions = InputActions:GetListOfActions(p8.KeyCode);

        for _, v in ipairs(ListOfActions) do
            if u1.InputEndedTable[v] then
                u1.InputEndedTable[v]();
            end;
        end;
    end;
end;

function JumpRequest()
    -- upvalues: InputFunctions (copy)
    if InputFunctions.States.Sliding == true then
        InputFunctions.StopSlide();
    end;
end;

local u10 = {};

function BindMobileEvents()
    -- upvalues: MobileService (copy), u10 (copy), InputFunctions (copy)
    local JumpButton = MobileService:GetJumpButton();

    if not JumpButton then
        return;
    end;

    for _, v in u10 do
        v:Disconnect();
    end;

    u10.Whistle = JumpButton.Whistle.MouseButton1Down:Connect(InputFunctions.Whistle);
    u10.Run = JumpButton.Run.MouseButton1Up:Connect(InputFunctions.ToggleRun);
    u10.Crouch = JumpButton.Crouch.Activated:Connect(function() -- Line: 175
        -- upvalues: InputFunctions (ref)
        if InputFunctions.States.Running then
            InputFunctions.StartSlide();

            return;
        end;

        InputFunctions.ToggleCrouch();
    end);
end;

BindMobileEvents();
MobileService.JumpButtonAdded.Event:Connect(BindMobileEvents);
UserInputService.InputBegan:Connect(InputBegan);
UserInputService.InputChanged:Connect(InputChanged);
UserInputService.InputEnded:Connect(InputEnded);
UserInputService.JumpRequest:Connect(JumpRequest);

return u1;