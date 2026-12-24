-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
game:GetService("MarketplaceService");
Gui = ServiceModule.TopBar:WaitForChild("Calendar").Middle;
ParentGui = Gui.Parent;
Pinned = false;

function ShowDay()
    -- upvalues: ServiceModule (copy)
    ServiceModule:Tween(Gui.CurrentDay, {
        TextTransparency = 1,
        Position = UDim2.fromScale(0.5, -1)
    }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0);
    ServiceModule:Tween(Gui.CurrentWeekday, {
        TextTransparency = 0,
        Position = UDim2.fromScale(0.5, 0)
    }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0);
end;

function ShowWeekday()
    -- upvalues: ServiceModule (copy)
    ServiceModule:Tween(Gui.CurrentDay, {
        TextTransparency = 0,
        Position = UDim2.fromScale(0.5, 0)
    }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0);
    ServiceModule:Tween(Gui.CurrentWeekday, {
        TextTransparency = 1,
        Position = UDim2.fromScale(0.5, 1)
    }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0);
end;

function Pin()
    -- upvalues: ServiceModule (copy)
    ServiceModule:Tween(ParentGui.Pin, {
        Visible = true,
        ImageTransparency = 0
    }, 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
end;

function Unpin()
    -- upvalues: ServiceModule (copy)
    ServiceModule:Tween(ParentGui.Pin, {
        Visible = false,
        ImageTransparency = 1
    }, 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
end;

function Hover()
    if Pinned then
        ShowWeekday();

        return;
    end;

    ShowDay();
end;

function Leave()
    if Pinned then
        ShowDay();

        return;
    end;

    ShowWeekday();
end;

function Click()
    Pinned = not Pinned;

    if Pinned then
        Pin();

        return;
    end;

    Unpin();
end;

Gui.MouseEnter:Connect(Hover);
Gui.MouseLeave:Connect(Leave);
Gui.Activated:Connect(Click);
Unpin();