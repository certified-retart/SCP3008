-- Decompiled with Potassium's decompiler.

local ServerSettings = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings");
local TextService = game:GetService("TextService");
local ServerSeed = script.Parent.ServerSeed;

function GetTextSize(p1)
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p1, 18, Enum.Font.Code, Vector2.new(200, 18)).X;
end;

local Attribute = ServerSettings:GetAttribute("ServerSeed");
local string_format_ret = string.format("%010i", Attribute);
ServerSeed.Text = string_format_ret;
ServerSeed.Size = UDim2.fromOffset(GetTextSize(string_format_ret), 18);
ServerSettings:GetAttributeChangedSignal("ServerSeed"):Connect(function() -- Line: 9, Name: UpdateSeed
    -- upvalues: ServerSettings (copy), ServerSeed (copy)
    local Attribute2 = ServerSettings:GetAttribute("ServerSeed");
    local string_format_ret2 = string.format("%010i", Attribute2);
    ServerSeed.Text = string_format_ret2;
    ServerSeed.Size = UDim2.fromOffset(GetTextSize(string_format_ret2), 18);
end);