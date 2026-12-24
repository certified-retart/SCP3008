-- Decompiled with Potassium's decompiler.

local v1 = {};
local LocalPlayer = game:GetService("Players").LocalPlayer;
local _ = LocalPlayer.PlayerGui;
game:GetService("TextService");
game:GetService("ReplicatedStorage");
local Communication = require(script:FindFirstAncestor("client").Communication);
local TextWarning = require(script.Parent.GuiNavigation).Gui.Menus.Report.TextWarning;

function v1.OldAccount(p2) -- Line: 16
    -- upvalues: LocalPlayer (copy)
    local v3 = LocalPlayer.AccountAge > 31;

    if v3 then
        return v3, nil;
    end;

    return v3, 31 - LocalPlayer.AccountAge;
end;

function v1.CanLocalPlayerReport(p4) -- Line: 21
    -- upvalues: Communication (copy)
    if CanReport == nil then
        return Communication:CanUseDiscord();
    end;

    return CanReport;
end;

local v5, v6 = v1:OldAccount();

if v5 then
    if not Communication:CanUseDiscord() then
        return v1;
    end;

    TextWarning.Text = "To report, go to <font face=\"RobotoMono\"><font color=\"#F5C400\">discord.gg/w7XCMHD</font></font> <font face=\"RobotoMono\">(<font color = \"#00F4C3\">#3008-reports</font></font><font face=\"RobotoMono\">)</font> to provide your evidence.<br />This method is not 100% dependable.<br />Report for exploiting or for griefing. Please give evidence with screenshots and the <b>user(s) ID</b>.";

    return v1;
end;

CanReport = false;
TextWarning.TextSize = 18;
TextWarning.Text = string.format("Your account is not old enough to report. %i days left.", v6);

return v1;