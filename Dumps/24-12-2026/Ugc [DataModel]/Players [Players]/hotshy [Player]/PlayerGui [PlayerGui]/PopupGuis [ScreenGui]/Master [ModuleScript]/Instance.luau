-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local u1 = false;
local u2 = {
    RunService = game:GetService("RunService"),
    Mouse = game:GetService("Players").LocalPlayer:GetMouse(),
    PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
};
u2.ExtraGui = u2.PlayerGui:WaitForChild("ExtraGui");
u2.fadetime = 0.3;
local u3 = nil;

function u2.SetModule(p4: table, p5: userdata) -- Line: 16
    -- upvalues: u3 (ref)
    u3 = p5;
end;

function u2.SetHoldDown(p6, p7) -- Line: 20
    -- upvalues: u1 (ref)
    u1 = p7;
end;

function u2.GetHoldDown(p8) -- Line: 24
    -- upvalues: u1 (ref)
    return u1;
end;

function u2.Tween(p9, p10, p11, p12, p13, p14) -- Line: 28
    local TweenInfo_new_ret = TweenInfo.new(p12 or 1, p13 or Enum.EasingStyle.Quad, p14 or Enum.EasingDirection.InOut, 0, false, 0);
    game:GetService("TweenService"):Create(p10, TweenInfo_new_ret, p11):Play();
end;

function u2.IsBusy(p15) -- Line: 42
    -- upvalues: u2 (copy)
    return #u2.ExtraGui:GetChildren() > 0;
end;

local u16 = {
    Enum.KeyCode.Escape,
    Enum.KeyCode.End,
    Enum.KeyCode.Return,
    Enum.KeyCode.KeypadEnter
};
local u17 = false;
UserInputService.InputBegan:Connect(function(p18, p19) -- Line: 48
    -- upvalues: u2 (copy), u16 (copy), u17 (ref)
    if p19 == true or u2:IsBusy() == false then
        return;
    end;

    if table.find(u16, p18.KeyCode) then
        u17 = not u17;
        script:SetAttribute("EnterToggle", u17);
    end;
end);
UserInputService.InputEnded:Connect(function(p20, p21) -- Line: 56
    -- upvalues: u2 (copy)
    if p20.UserInputType == Enum.UserInputType.MouseButton1 or p20.UserInputType == Enum.UserInputType.Touch then
        u2:SetHoldDown(false);
    end;
end);

return u2;