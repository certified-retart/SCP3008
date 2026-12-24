-- Decompiled with Potassium's decompiler.

local ServerSettings = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings");
local script_Parent = script.Parent;

function GetString(p1)
    -- upvalues: ServerSettings (copy)
    if p1 then
        return string.format("%s, %s, %s", ServerSettings:GetAttribute("ServerCountry"), ServerSettings:GetAttribute("ServerState"), ServerSettings:GetAttribute("ServerCity"));
    end;

    return string.format("%s, %s", ServerSettings:GetAttribute("ServerCountry"), ServerSettings:GetAttribute("ServerState"));
end;

function ShowCity()
    -- upvalues: script_Parent (copy)
    script_Parent.Text = GetString(true);
end;

function HideCity()
    -- upvalues: script_Parent (copy)
    script_Parent.Text = GetString(false);
end;

HideCity();
script_Parent.MouseEnter:Connect(ShowCity);
script_Parent.MouseLeave:Connect(HideCity);