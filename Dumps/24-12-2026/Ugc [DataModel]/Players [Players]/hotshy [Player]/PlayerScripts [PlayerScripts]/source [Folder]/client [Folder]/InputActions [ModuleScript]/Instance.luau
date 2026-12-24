-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local InputTypeChanged = require(script.Parent.InputTypeChanged);
local ServiceModule = require(script.Parent.ServiceModule);
local u1 = {
    PcKeybinds = ServiceModule.PlayerInfo.PcKeybinds,
    ConsoleKeybinds = ServiceModule.PlayerInfo.ConsoleKeybinds
};
u1.KeybindScope = u1.PcKeybinds;
u1.LastInputType = nil;
u1.UserInputTypeFormat = {
    Mice = { Enum.UserInputType.MouseButton1, Enum.UserInputType.MouseButton2, Enum.UserInputType.MouseButton3 },
    PC = {
        Enum.UserInputType.MouseButton1,
        Enum.UserInputType.MouseButton2,
        Enum.UserInputType.MouseButton3,
        Enum.UserInputType.MouseWheel,
        Enum.UserInputType.MouseMovement,
        Enum.UserInputType.Keyboard,
        Enum.UserInputType.TextInput,
        Enum.UserInputType.Focus
    },
    Mobile = { Enum.UserInputType.Touch, Enum.UserInputType.Gyro, Enum.UserInputType.Accelerometer },
    Gamepad = {
        Enum.UserInputType.Gamepad1,
        Enum.UserInputType.Gamepad2,
        Enum.UserInputType.Gamepad3,
        Enum.UserInputType.Gamepad4,
        Enum.UserInputType.Gamepad5,
        Enum.UserInputType.Gamepad6,
        Enum.UserInputType.Gamepad7,
        Enum.UserInputType.Gamepad8
    }
};

function u1.GetListOfActions(p2, p3) -- Line: 47
    -- upvalues: u1 (copy)
    local v4 = {};

    for i, v in pairs(u1.KeybindScope:GetAttributes()) do
        if v == p3.Name then
            table.insert(v4, i);
        end;
    end;

    return v4;
end;

function u1.IsAction(p5: table, p6: any, p7: string) -- Line: 57
    -- upvalues: u1 (copy)
    for i, v in pairs(u1.KeybindScope:GetAttributes()) do
        if v == p6.Name and i == p7 then
            return true;
        end;
    end;
end;

function u1.GetAction(p8, p9) -- Line: 65
    -- upvalues: u1 (copy)
    for i, v in pairs(u1.KeybindScope:GetAttributes()) do
        if v == p9.Name then
            return i;
        end;
    end;
end;

function u1.IsActionHeld(p10: table, p11: string) -- Line: 73
    -- upvalues: UserInputService (copy), u1 (copy)
    local KeysPressed = UserInputService:GetKeysPressed();

    for _, v in ipairs(KeysPressed) do
        local ListOfActions = u1:GetListOfActions(v.KeyCode);

        if u1:GetListOfActions(v.KeyCode) then
            for _, v2 in ipairs(ListOfActions) do
                if v2 == p11 then
                    return true;
                end;
            end;
        end;
    end;
end;

function u1.GetInputType(p12, p13) -- Line: 87
    -- upvalues: UserInputService (copy), u1 (copy)
    local v14 = p13 or UserInputService:GetLastInputType();

    return table.find(u1.UserInputTypeFormat.PC, v14) and "PC" or (table.find(u1.UserInputTypeFormat.Mobile, v14) and "Mobile" or (table.find(u1.UserInputTypeFormat.Gamepad, v14) and "Gamepad" or v14.Name));
end;

function u1.LastInputTypeChanged(p15: string) -- Line: 100
    -- upvalues: u1 (copy), InputTypeChanged (copy)
    if u1.LastInputType ~= p15 then
        u1.LastInputType = p15;
        local v16 = InputTypeChanged.FunctionList[p15];

        if v16 then
            v16();
        end;
    end;
end;

function uisinputchange(p17)
    -- upvalues: u1 (copy)
    u1.LastInputTypeChanged(u1:GetInputType(p17));
end;

UserInputService.LastInputTypeChanged:Connect(uisinputchange);
uisinputchange(UserInputService:GetLastInputType());
u1.LastInputType = u1:GetInputType(UserInputService:GetLastInputType());

return u1;