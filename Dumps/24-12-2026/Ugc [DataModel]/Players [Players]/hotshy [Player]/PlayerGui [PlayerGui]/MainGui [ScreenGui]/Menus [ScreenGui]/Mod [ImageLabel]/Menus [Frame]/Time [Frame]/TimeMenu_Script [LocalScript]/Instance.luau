-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local Players = game:GetService("Players");
local TimeSettings = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings"):WaitForChild("TimeSettings");
require(Players.LocalPlayer.PlayerScripts:WaitForChild("source").client.ServiceModule);
local script_Parent = script.Parent;
local CommonSettings = script_Parent.CommonSettings;
local StateSettings = script_Parent.StateSettings;
local TextBox = CommonSettings.TimeLeft.Input.TextBox;
local TextBox2 = CommonSettings.CurrentDay.Input.TextBox;
local _ = CommonSettings.TimeLeft.Input.TextBox;
local u1 = false;
local u2 = "Day";

function SelectState(p3: string)
    -- upvalues: StateSettings (copy), u2 (ref)
    StateSettings[u2].ImageTransparency = 0.5;
    StateSettings[p3].ImageTransparency = 0;
    u2 = p3;
end;

local u4 = 0;

function ShowConfirm(u5: string)
    -- upvalues: u4 (ref), StateSettings (copy)
    coroutine.wrap(function() -- Line: 24
        -- upvalues: u4 (ref), StateSettings (ref), u5 (copy)
        u4 = u4 + 1;
        StateSettings.SetState.SetState.Visible = true;
        StateSettings.SetState.SetState.Text = u5;
        task.wait(1.75);

        if u4 == u4 then
            StateSettings.SetState.SetState.Visible = false;
        end;
    end)();
end;

function SetState()
    -- upvalues: Vip (copy), u2 (ref), TimeSettings (copy)
    Vip:FireServer("SetState", {
        State = u2
    });
    local v6 = TimeSettings:GetAttribute("Night") and "Day" or "Night";
    local Attribute = TimeSettings:GetAttribute("CurrentDay");

    if v6 == "Day" then
        Attribute = Attribute + 1;
    end;

    local string_format_ret = string.format("Set \"%s\" as next state for %s %i", u2, v6, Attribute);
    ShowConfirm(string_format_ret);
end;

function OnTimeFocus()
    -- upvalues: u1 (ref)
    u1 = true;
end;

function OnTimeFocusLost()
    -- upvalues: u1 (ref)
    u1 = false;
end;

function setTime()
    -- upvalues: Vip (copy), TextBox (copy)
    Vip:FireServer("SetSecondsLeft", {
        Seconds = TextBox.Text
    });
    OnTimeFocusLost();
end;

function setDay()
    -- upvalues: Vip (copy), TextBox2 (copy)
    Vip:FireServer("SetCurrentDay", {
        Day = TextBox2.Text
    });
end;

function SetSecondsLeft(p7)
    if p7 then
        setTime();
    end;
end;

function SetDays(p8)
    if p8 then
        setDay();
    end;
end;

function SkipState()
    -- upvalues: Vip (copy)
    Vip:FireServer("AdvanceState", {});
end;

function OnSecondsChanged()
    -- upvalues: u1 (ref), TextBox (copy), TimeSettings (copy)
    if not u1 then
        TextBox.Text = TimeSettings.TimeLeft.Value;
    end;
end;

function OnDayChanged()
    -- upvalues: TextBox2 (copy), TimeSettings (copy)
    TextBox2.Text = TimeSettings:GetAttribute("CurrentDay");
end;

function ClickPaused()
    -- upvalues: Vip (copy)
    Vip:FireServer("TogglePauseTime", {});
end;

function OnPausedChanged()
    -- upvalues: CommonSettings (copy), TimeSettings (copy)
    CommonSettings.TimePaused.Input.ImageRectOffset = TimeSettings:GetAttribute("Paused") and Vector2.zero or Vector2.new(50, 0);
end;

for _, child in pairs(StateSettings:GetChildren()) do
    if child:IsA("ImageButton") and child.Name ~= "SetState" then
        child.MouseButton1Click:Connect(function() -- Line: 114
            -- upvalues: child (copy)
            SelectState(child.Name);
        end);
    end;
end;

StateSettings.SetState.MouseButton1Click:Connect(SetState);
CommonSettings.SkipState.MouseButton1Click:Connect(SkipState);
TextBox.FocusLost:Connect(SetSecondsLeft);
TextBox2.FocusLost:Connect(SetDays);
TextBox.Focused:Connect(OnTimeFocus);
TextBox.ReturnPressedFromOnScreenKeyboard:Connect(setTime);
TextBox2.ReturnPressedFromOnScreenKeyboard:Connect(setDay);
TimeSettings.TimeLeft.Changed:Connect(OnSecondsChanged);
TimeSettings:GetAttributeChangedSignal("CurrentDay"):Connect(OnDayChanged);
CommonSettings.TimePaused.Input.MouseButton1Click:Connect(ClickPaused);
TimeSettings:GetAttributeChangedSignal("Paused"):Connect(OnPausedChanged);
OnDayChanged();