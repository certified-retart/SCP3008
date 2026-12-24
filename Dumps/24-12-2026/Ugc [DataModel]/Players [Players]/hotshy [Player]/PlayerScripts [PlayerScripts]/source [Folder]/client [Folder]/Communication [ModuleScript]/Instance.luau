-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent.ServiceModule);
local VoiceChatService = game:GetService("VoiceChatService");
game:GetService("PolicyService");
game:GetService("StarterGui");
local u1 = {};
local TextService = game:GetService("TextService");
local u2 = {};
local u3 = 0;
local u4 = "";
local u5 = nil;
local u6 = 0;
u1.VoiceChatEnabled = nil;
local u7 = nil;
local u8 = nil;
local Log = ServiceModule.MainGui.Menus.Mod:WaitForChild("Menus").Log;

function u1.CreateLog(p9, p10) -- Line: 25
    -- upvalues: Log (copy), u4 (ref), u6 (ref), TextService (copy), u5 (ref)
    local v11 = p10:sub(46);
    local v12 = Log.LogScroll:FindFirstChild(v11);

    if v12 and u4 == v11 then
        v12.Amount.Visible = true;
        local v13 = tonumber(v12.Amount.Text:match("%d+"));
        v12.Amount.Text = string.format("(x%i)", v13 + 1);
        local os_date_ret = os.date("<font transparency = \"0.4\">%X -</font>");
        v12.TextLabel.Text = string.format("%s %s", os_date_ret, v11);

        return;
    end;

    u6 = -p9;
    local v14 = script.log:Clone();
    v14.Name = v11;
    v14.LayoutOrder = u6;
    v14.TextLabel.Text = p10;
    v14.Parent = Log.LogScroll;
    local TextSize = TextService:GetTextSize(v14.TextLabel.ContentText, 18, Enum.Font.SourceSans, v14.AbsoluteSize);
    v14.TextLabel.Size = UDim2.new(0, TextSize.X, 1, 0);
    u4 = v11;
    u5 = v14;
    Log.LogScroll.UnreadMarker.Visible = true;
end;

function u1.RefreshLogs() -- Line: 54
    -- upvalues: Log (copy), u2 (ref), u1 (copy)
    for _, child in pairs(Log.LogScroll:GetChildren()) do
        if child:IsA("Frame") and child.Name ~= "UnreadMarker" then
            child:Destroy();
        end;
    end;

    for i, v in pairs(u2) do
        u1.CreateLog(i, v);
    end;
end;

function u1.ClearAllLogs() -- Line: 65
    -- upvalues: u2 (ref), Log (copy)
    u2 = {};

    for _, child in pairs(Log.LogScroll:GetChildren()) do
        if child:IsA("Frame") and child.Name ~= "UnreadMarker" then
            child:Destroy();
        end;
    end;
end;

Log.Clear.Activated:Connect(u1.ClearAllLogs);

function u1.GetCommandLogs(p15) -- Line: 76
    -- upvalues: u2 (ref)
    return u2;
end;

function u1.AddCommandLog(p16, p17, p18) -- Line: 80
    -- upvalues: u3 (ref), u2 (ref), u1 (copy)
    u3 = u3 + 1;
    u2[p17 + u3] = p18;
    u1.CreateLog(p17 + u3, p18);
end;

function u1.CreateBroadcastMessage(p19: table, u20: userdata, u21: string, u22) -- Line: 88
    -- upvalues: ServiceModule (copy)
    ServiceModule.MainGui.Broadcast.Charm:Play();
    task.defer(function() -- Line: 90
        -- upvalues: u20 (copy), u21 (copy), u22 (copy), ServiceModule (ref)
        local v23 = script.BroadcastMessage:Clone();
        v23.Author.Text = string.format("<b>%s</b> says:", u20.DisplayName);
        v23.Message.MaxVisibleGraphemes = 0;
        v23.Message.Text = u21;
        v23.Message.TextColor3 = u22;
        v23.Size = UDim2.new(0, 0, 0, 72);
        v23.Parent = ServiceModule.MainGui.Broadcast;
        v23:TweenSize(UDim2.new(1, 0, 0, 72), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 1, true);
        task.wait(1);

        for i = 1, #u21 do
            v23.Message.MaxVisibleGraphemes = i;
            task.wait(0.01);
            local _ = i;
        end;

        task.wait(4.6);

        for i = #u21, 0, -1 do
            v23.Message.MaxVisibleGraphemes = i;
            task.wait(0.005);
            local _ = i;
        end;

        v23:TweenSize(UDim2.new(0, 0, 0, 72), Enum.EasingDirection.In, Enum.EasingStyle.Quart, 0.6, true);
        task.wait(0.6);
        v23:Destroy();
    end);
end;

function u1.CreateScreenMessage(p24: table, u25: string, u26, u27: number?) -- Line: 115
    -- upvalues: u8 (ref), ServiceModule (copy)
    coroutine.wrap(function() -- Line: 116
        -- upvalues: u8 (ref), ServiceModule (ref), u26 (copy), u25 (copy), u27 (copy)
        if u8 then
            u8:TweenPosition(UDim2.new(0.5, 0, 2, -8), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.35, true);
            ServiceModule:Tween(u8.UIStroke, {
                Transparency = 1
            }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            ServiceModule:Tween(u8, {
                TextTransparency = 1
            }, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        end;

        local v28 = script.Message:Clone();
        v28.TextColor3 = u26 or Color3.new(1, 1, 1);
        v28.Text = u25;
        v28.Position = UDim2.new(0.5, 0, 2, 16);
        v28.TextTransparency = 1;
        v28.UIStroke.Transparency = 1;
        v28.Parent = ServiceModule.PlayerGui.Crosshair.Main;
        u8 = v28;
        v28:TweenPosition(UDim2.fromScale(0.5, 2), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.5, true);
        ServiceModule:Tween(v28.UIStroke, {
            Transparency = 0.65
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(v28, {
            TextTransparency = 0
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        task.wait(u27 or 1.5);
        v28:TweenPosition(UDim2.new(0.5, 0, 2, -6), Enum.EasingDirection.In, Enum.EasingStyle.Quart, 0.6, true);
        ServiceModule:Tween(v28.UIStroke, {
            Transparency = 1
        }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.In);
        ServiceModule:Tween(v28, {
            TextTransparency = 1
        }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.In);
        task.wait(0.6);

        if u8 == v28 then
            u8 = nil;
        end;

        v28:Destroy();
    end)();
end;

function u1.CanUseDiscord(p29) -- Line: 155
    -- upvalues: u7 (ref), u1 (copy)
    if not u7 then
        u1:GetPolicyInfo();

        return false;
    end;

    if table.find(u7.AllowedExternalLinkReferences, "Discord") then
        return true;
    end;
end;

function u1.GetPolicyInfo(p30) -- Line: 162
    -- upvalues: u7 (ref)
    if u7 ~= nil then
        return u7;
    end;

    local PolicyService = game:GetService("PolicyService");
    local success, result = pcall(function() -- Line: 167
        -- upvalues: PolicyService (copy)
        return PolicyService:GetPolicyInfoForPlayerAsync(game.Players.LocalPlayer);
    end);

    if success then
        u7 = result;

        return result;
    end;

    warn("Failed to get player policy information.");
end;

local success, result = pcall(function() -- Line: 178
    -- upvalues: VoiceChatService (copy)
    return VoiceChatService:IsVoiceEnabledForUserIdAsync(game.Players.LocalPlayer);
end);

if success and result then
    ServiceModule.SettingFolder:SetAttribute("ReverbEnabled", false);
end;

u1:GetPolicyInfo();

return u1;