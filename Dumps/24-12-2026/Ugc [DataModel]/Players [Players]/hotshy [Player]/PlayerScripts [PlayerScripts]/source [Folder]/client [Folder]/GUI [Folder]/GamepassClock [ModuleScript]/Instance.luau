-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local MarketplaceService = game:GetService("MarketplaceService");
local TimeSettings = ServiceModule.ServerSettings.TimeSettings;
local u1 = {
    Parent = ServiceModule.TopBar,
    Gui = ServiceModule.TopBar.Calendar:WaitForChild("Gamepass_Clock")
};

function toMS(p2)
    if p2 >= 3600 then
        return string.format("%02i:%02i:%02i", p2 / 60 / 60 % 24, p2 / 60 % 60, p2 % 60);
    end;

    if p2 >= 60 then
        return string.format("%02i:%02i", p2 / 60 % 60, p2 % 60);
    end;

    return string.format("%02i", p2);
end;

local success, result = pcall(function() -- Line: 20
    -- upvalues: MarketplaceService (copy), ServiceModule (copy)
    return MarketplaceService:UserOwnsGamePassAsync(ServiceModule.LocalPlayer.UserId, 5861830);
end);

if not success then
    result = false;
end;

u1.ownsGamepass = result;

function HideClock()
    -- upvalues: u1 (copy)
    u1.Parent.Calendar.Position = UDim2.fromScale(0.5, 0);
    u1.Parent.Menus.Position = UDim2.new(0.5, 0, 0, 30);
end;

function ShowClock()
    -- upvalues: u1 (copy)
    u1.Parent.Calendar.Position = UDim2.new(0.5, 0, 0, 24);
    u1.Parent.Menus.Position = UDim2.new(0.5, 0, 0, 54);
end;

u1.Gui.Visible = u1.ownsGamepass;

if u1.ownsGamepass then
    if ServiceModule.SettingFolder:GetAttribute("DisableWatch") then
        HideClock();
    else
        ShowClock();
    end;

    TimeSettings.TimeLeft.Changed:Connect(function() -- Line: 46
        -- upvalues: u1 (copy), TimeSettings (copy)
        u1.Gui.Text = toMS(TimeSettings.TimeLeft.Value);

        if u1.Gui.Text == "05" and u1.Gui.Visible then
            u1.Gui.Countdown:Play();
        end;
    end);
end;

ServiceModule.SettingFolder:GetAttributeChangedSignal("DisableWatch"):Connect(function() -- Line: 56
    -- upvalues: u1 (copy), ServiceModule (copy)
    if u1.ownsGamepass then
        if not ServiceModule.SettingFolder:GetAttribute("DisableWatch") then
            ShowClock();

            return;
        end;

        HideClock();
    end;
end);

return u1;