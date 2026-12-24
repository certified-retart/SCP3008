-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent.Parent.ServiceModule);
local InputActions = require(script.Parent.Parent.InputActions);
local InputFunctions = require(script.Parent.Parent.InputFunctions);
local TweenService = game:GetService("TweenService");
local Main = ServiceModule.PlayerGui.Crosshair.Main;
local Default = Main.Default;
local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false, 0);
local u1 = {};
local u2 = "Default";
local u3 = {};

for i, v in {
    Default = Color3.new(1, 1, 1),
    Player = Color3.new(0.3, 1, 0.3),
    Enemy = Color3.new(1, 0.4, 0.4)
} do
    u1[i] = TweenService:Create(Default, TweenInfo_new_ret, {
        ImageColor3 = v
    });
end;

function u3.GetType(p4) -- Line: 23
    -- upvalues: u2 (ref)
    return u2;
end;

function u3.IsType(p5: table, p6: string) -- Line: 27
    -- upvalues: u2 (ref)
    return u2 == p6;
end;

function u3.ShowTouchShove(p7, p8) -- Line: 31
    -- upvalues: Main (copy)
    Main.TouchShove.Visible = p8;
end;

function TweenColor(p9: string)
    -- upvalues: u3 (copy), u2 (ref), u1 (copy)
    if u3:IsType(p9) then
        return;
    end;

    u2 = p9;
    u1[p9]:Play();
end;

function u3.TweenCrosshairColor(p10: table, p11: userdata?) -- Line: 41
    -- upvalues: InputActions (copy), u3 (copy)
    if InputActions:GetInputType() == "Mobile" then
        local v12;

        if p11 then
            v12 = p11.Humanoid.Name == "Enemy";
        else
            v12 = false;
        end;

        u3:ShowTouchShove(v12);
    end;

    if p11 then
        TweenColor(p11.Humanoid.Name == "Enemy" and "Enemy" or "Player");

        return;
    end;

    TweenColor("Default");
end;

Main.TouchShove.MouseButton1Click:Connect(function() -- Line: 52
    -- upvalues: InputFunctions (copy)
    InputFunctions.PushEmployee();
end);

return u3;