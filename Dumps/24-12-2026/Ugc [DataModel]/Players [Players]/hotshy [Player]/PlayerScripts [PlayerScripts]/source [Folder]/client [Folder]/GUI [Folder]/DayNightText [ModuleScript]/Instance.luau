-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
game:GetService("MarketplaceService");
local ServerSettings = ServiceModule.ServerSettings;
local TimeSettings = ServerSettings.TimeSettings;
local Attribute = ServerSettings:GetAttribute("ServerAgeUnix");
local Date = require(game.ReplicatedStorage.Modules.Date);
local u1 = {
    Gui = ServiceModule.TopBar.Calendar
};

function ShowDate(p2: string)
    -- upvalues: u1 (copy), ServiceModule (copy)
    u1.Gui.WeekdayLine.Visible = true;
    u1.Gui.WeekdayLine.Text = p2;
    u1.Gui.WeekdayLine.TextTransparency = 0;
    u1.Gui.WeekdayLine.TextStrokeTransparency = 0.8;
    ServiceModule:Tween(u1.Gui.WeekdayLine, {
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        Visible = false
    }, 5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
end;

function Update()
    -- upvalues: TimeSettings (copy), u1 (copy), Attribute (copy), Date (copy)
    local Attribute2 = TimeSettings:GetAttribute("Night");
    local Attribute3 = TimeSettings:GetAttribute("CurrentDay");

    if Attribute2 then
        u1.Gui.Middle.CurrentDay.Text = ("NIGHT %i"):format(Attribute3);
    else
        u1.Gui.Middle.CurrentDay.Text = ("DAY %i"):format(Attribute3);
        local v3 = Attribute + math.min(Attribute3, 100000) * 86400;
        local v4 = os.date("%b %d, %Y", v3):upper();
        ShowDate(v4);
    end;

    local WeekDayInt = Date.GetWeekDayInt(Attribute3 % 7 + 1);
    u1.Gui.Middle.CurrentWeekday.Text = not WeekDayInt and "NIL" or WeekDayInt:upper();
end;

Update();
TimeSettings:GetAttributeChangedSignal("CurrentDay"):Connect(Update);
TimeSettings:GetAttributeChangedSignal("Night"):Connect(Update);

return u1;