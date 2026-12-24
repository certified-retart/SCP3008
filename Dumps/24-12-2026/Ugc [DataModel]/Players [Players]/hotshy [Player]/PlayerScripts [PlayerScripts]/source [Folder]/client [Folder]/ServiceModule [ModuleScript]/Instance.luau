-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("PolicyService");
local v1 = {};
local u2 = {
    BrickColor.new("Bright red").Color,
    BrickColor.new("Bright blue").Color,
    BrickColor.new("Earth green").Color,
    BrickColor.new("Bright violet").Color,
    BrickColor.new("Bright orange").Color,
    BrickColor.new("Bright yellow").Color,
    BrickColor.new("Light reddish violet").Color,
    BrickColor.new("Brick yellow").Color
};
local RBXGeneral = game:GetService("TextChatService"):WaitForChild("TextChannels"):WaitForChild("RBXGeneral");

function v1.new() -- Line: 20
    -- upvalues: TweenService (copy), RBXGeneral (copy), u2 (copy)
    local u3 = {};
    print("Player services loaded. (this should appear only once)");
    u3.Camera = workspace.CurrentCamera;
    u3.Players = game:GetService("Players");
    u3.CollectionService = game:GetService("CollectionService");
    u3.ReplicatedStorage = game:GetService("ReplicatedStorage");
    u3.UserInputService = game:GetService("UserInputService");
    u3.GuiService = game:GetService("GuiService");
    u3.StarterGui = game:GetService("StarterGui");
    u3.RunService = game:GetService("RunService");
    u3.SoundService = game:GetService("SoundService");
    u3.SoundFolder = workspace.GameObjects.SoundFolder;
    u3.ServerSettings = game:GetService("ReplicatedStorage").ServerSettings;
    u3.LocalPlayer = u3.Players.LocalPlayer;
    u3.Mouse = u3.LocalPlayer:GetMouse();
    u3.PlayerGui = u3.LocalPlayer:WaitForChild("PlayerGui");
    u3.Backpack = u3.LocalPlayer:WaitForChild("Backpack");
    u3.MainGui = u3.PlayerGui:WaitForChild("MainGui");
    u3.PickupGui = u3.MainGui.PickupGui;
    u3.HurtGui = u3.PlayerGui:WaitForChild("Hurt");
    u3.PlayerInfo = u3.PlayerGui:WaitForChild("PlayerInfo");
    u3.PcKeybinds = u3.PlayerInfo.PcKeybinds;
    u3.SettingFolder = u3.PlayerInfo.Settings;
    u3.TopBar = u3.MainGui:WaitForChild("TopBar");
    u3.Character = u3.LocalPlayer.Character or u3.LocalPlayer.CharacterAdded:Wait();
    u3.Humanoid = u3.Character:WaitForChild("Humanoid");
    u3.RootPart = u3.Character:WaitForChild("HumanoidRootPart");
    u3.LocalPlayer.CharacterAdded:Connect(function(p4) -- Line: 57
        -- upvalues: u3 (copy)
        u3.Character = p4;
        u3.Humanoid = u3.Character:WaitForChild("Humanoid");
        u3.RootPart = u3.Character:WaitForChild("HumanoidRootPart");
        u3.Backpack = u3.LocalPlayer:WaitForChild("Backpack");
    end);

    function u3.Alive(p5) -- Line: 64
        return p5.Humanoid:GetState() ~= Enum.HumanoidStateType.Dead;
    end;

    function u3.careful_lerp(p6, p7, p8, p9) -- Line: 68
        if p7 == "nan" then
            return p8;
        end;

        return p7 * (1 - p9) + p8 * p9;
    end;

    function u3.lerp(p10, p11, p12, p13) -- Line: 76
        return p11 + (p12 - p11) * p13;
    end;

    function u3.GetRemotes(p14) -- Line: 80
        local v15 = p14.Character and p14.Character:FindFirstChild("System");

        if v15 then
            return v15:FindFirstChild("Action"), v15:FindFirstChild("Event");
        end;

        return nil, nil;
    end;

    function u3.Tween(p16: table, p17: userdata, p18: table, p19: number, p20: any, p21: any) -- Line: 86
        -- upvalues: TweenService (ref)
        local TweenInfo_new_ret = TweenInfo.new(p19 or 1, p20 or Enum.EasingStyle.Linear, p21 or Enum.EasingDirection.InOut);
        local u22 = TweenService:Create(p17, TweenInfo_new_ret, p18);
        u22:Play();
        u22.Completed:Once(function() -- Line: 94
            -- upvalues: TweenInfo_new_ret (ref), u22 (copy)
            TweenInfo_new_ret = nil;
            u22:Destroy();
        end);
    end;

    function u3.AdvTween(p23: table, p24: userdata, p25: table, p26: number, p27: any, p28: any, p29: number, p30: boolean, p31: number) -- Line: 100
        -- upvalues: TweenService (ref)
        local TweenInfo_new_ret = TweenInfo.new(p26 or 1, p27 or Enum.EasingStyle.Linear, p28 or Enum.EasingDirection.InOut, p29, p30, p31);
        local u32 = TweenService:Create(p24, TweenInfo_new_ret, p25);
        u32:Play();
        u32.Completed:Once(function() -- Line: 108
            -- upvalues: TweenInfo_new_ret (ref), u32 (copy)
            TweenInfo_new_ret = nil;
            u32:Destroy();
        end);
    end;

    function u3.CreateChatMessage(p33: table, p34: string, p35, p36: any, p37: number) -- Line: 114
        -- upvalues: RBXGeneral (ref)
        RBXGeneral:DisplaySystemMessage((`<font color="#{(p35 or Color3.new(1, 1, 1)):ToHex()}">{p34}</font>`));
    end;

    function u3.GetNameColor(p38: table, p39: string) -- Line: 119
        -- upvalues: u2 (ref)
        local v40 = 0;

        for i = 1, #p39 do
            local string_sub_ret = string.sub(p39, i, i);
            local string_byte_ret = string.byte(string_sub_ret);
            local v41 = #p39 - i + 1;

            if #p39 % 2 == 1 then
                v41 = v41 - 1;
            end;

            if v41 % 4 >= 2 then
                string_byte_ret = -string_byte_ret;
            end;

            v40 = v40 + string_byte_ret;
            local _ = i;
        end;

        return u2[v40 % #u2 + 1];
    end;

    return u3;
end;

return v1.new();