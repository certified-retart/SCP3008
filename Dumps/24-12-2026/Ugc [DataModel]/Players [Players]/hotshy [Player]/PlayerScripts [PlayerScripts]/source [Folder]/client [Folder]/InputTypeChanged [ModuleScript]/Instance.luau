-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local CollectionService = game:GetService("CollectionService");
local ServiceModule = require(script.Parent.ServiceModule);
local u3 = {
    PcKeybinds = ServiceModule.PlayerInfo.PcKeybinds,
    Atlas = {
        ButtonA = "rbxassetid://8676921371",
        ButtonCross = "rbxassetid://14970443628"
    },

    ShowPcKeycodes = function(p1: table, p2: boolean) -- Line: 18, Name: ShowPcKeycodes
        -- upvalues: ServiceModule (copy)
        ServiceModule.MainGui.Menus.Settings.Sections.Keybinds.Visible = p2;

        for _, descendant in pairs(ServiceModule.MainGui:GetDescendants()) do
            if descendant.Name == "PcControl" then
                descendant.Visible = p2;
            end;
        end;
    end
};

function u3.ShowConsoleKeycodes(p4: table, p5: boolean) -- Line: 28
    -- upvalues: UserInputService (copy), CollectionService (copy), u3 (copy), ServiceModule (copy)
    if p5 then
        local StringForKeyCode = UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA);

        for _, v in CollectionService:GetTagged("ConsoleIcon") do
            v.Image = u3.Atlas[StringForKeyCode];
        end;
    end;

    for _, descendant in pairs(ServiceModule.MainGui:GetDescendants()) do
        if descendant.Name == "ConsoleControl" then
            descendant.Visible = p5;
        end;
    end;
end;

u3.FunctionList = {
    PC = function() -- Line: 48
        -- upvalues: u3 (copy)
        u3:ShowConsoleKeycodes(false);
        u3:ShowPcKeycodes(true);
    end,

    Mobile = function() -- Line: 53
        -- upvalues: u3 (copy)
        u3:ShowConsoleKeycodes(false);
        u3:ShowPcKeycodes(false);
    end,

    Gamepad = function() -- Line: 58
        -- upvalues: u3 (copy)
        u3:ShowConsoleKeycodes(true);
        u3:ShowPcKeycodes(false);
    end
};

return u3;