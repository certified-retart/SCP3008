-- Decompiled with Potassium's decompiler.

local TextService = game:GetService("TextService");
local Date = require(game:GetService("ReplicatedStorage"):WaitForChild("Modules").Date);
local ServerSettings = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings");
local TimeElapsed = script.Parent.TimeElapsed;
local ServerCreationDate = script.Parent.Parent.ServerCreationDate;
local u1 = false;
local v2 = ServerSettings:GetAttribute("ServerAgeUnix") or 0;
ServerCreationDate.DateTime.Text = os.date("Created: %B %d, %Y | %H:%M %p", v2);

function GetTextSize(p3)
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p3, 22, Enum.Font.RobotoMono, Vector2.new(10000, 10000)).X + 22;
end;

function Update()
    -- upvalues: ServerSettings (copy), u1 (ref), Date (copy), TimeElapsed (copy), ServerCreationDate (copy)
    local Attribute = ServerSettings:GetAttribute("ServerAge");
    local string_format = string.format;
    local v4;

    if u1 then
        v4 = Date.GetTimeInDateFormat(Attribute);
    else
        v4 = Date.GetTimeInClockFormat(Attribute);
    end;

    local v5 = string_format("%s", v4);
    TimeElapsed.Text = v5;
    ServerCreationDate.Visible = u1;
    script.Parent.Size = UDim2.fromOffset(GetTextSize(v5), 28);
end;

function ExpandSize()
    -- upvalues: u1 (ref)
    u1 = true;
    Update();
end;

function Minimize()
    -- upvalues: u1 (ref)
    u1 = false;
    Update();
end;

script.Parent.Hover.MouseEnter:Connect(ExpandSize);
script.Parent.Hover.MouseLeave:Connect(Minimize);
Update();
ServerSettings:GetAttributeChangedSignal("ServerAge"):Connect(Update);