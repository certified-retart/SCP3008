-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

local function Tween(p1: userdata, p2: table, p3: number, p4: any, p5: any) -- Line: 2
    -- upvalues: TweenService (copy)
    TweenService:Create(p1, TweenInfo.new(p3 or 1, p4 or Enum.EasingStyle.Linear, p5 or Enum.EasingDirection.InOut), p2):Play();
end;

local u6 = {};
u6.__index = u6;

function u6.new(p7: userdata, p8, p9: number, p10: any, p11: any) -- Line: 16
    -- upvalues: u6 (copy)
    local v12 = setmetatable({}, u6);
    v12.Frame = p7;
    v12.Duration = p9 or 0.3;
    v12.Style = p10 or Enum.EasingStyle.Quart;
    v12.Direction = p11 or Enum.EasingDirection.Out;
    v12.OpenPosition = p7.Position;
    v12.ClosePosition = p8 or UDim2.fromScale(1.5, 0.5);
    p7.Position = v12.ClosePosition;

    return v12;
end;

function u6.Open(p13) -- Line: 31
    -- upvalues: Tween (copy)
    Tween(p13.Frame, {
        Visible = true,
        Position = p13.OpenPosition
    }, p13.Duration, p13.Style, p13.Direction);
end;

function u6.Close(p14) -- Line: 35
    -- upvalues: Tween (copy)
    Tween(p14.Frame, {
        Visible = false,
        Position = p14.ClosePosition
    }, p14.Duration, p14.Style, p14.Direction);
end;

return u6.new;