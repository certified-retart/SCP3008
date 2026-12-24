-- Decompiled with Potassium's decompiler.

local ServerSettings = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings");
game:GetService("RunService");
local TextService = game:GetService("TextService");
local script_Parent = script.Parent;
local ServerJob = script.Parent.ServerJob;
local PopupGuis = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PopupGuis");
local JobIdGui = require(PopupGuis:WaitForChild("JobIdGui"));
local u1 = false;

function GetTextSize(p2)
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p2, 18, Enum.Font.Code, Vector2.new(200, 18)).X;
end;

local function UpdateJobId() -- Line: 16
    -- upvalues: ServerSettings (copy), ServerJob (copy)
    local Attribute = ServerSettings:GetAttribute("ServerJobId");
    ServerJob.Text = Attribute;
    ServerJob.Size = UDim2.fromOffset(GetTextSize(Attribute), 18);
end;

local function ToggleVisible() -- Line: 22
    -- upvalues: u1 (ref), script_Parent (copy)
    u1 = not u1;
    local v3;

    if u1 then
        v3 = Vector2.zero;
    else
        v3 = Vector2.xAxis * 18;
    end;

    script_Parent.VisibleButton.ImageRectOffset = v3;
    script_Parent.InvisibleJob.Visible = not u1;
    script_Parent.ServerJob.Visible = u1;
end;

local Attribute = ServerSettings:GetAttribute("ServerJobId");
ServerJob.Text = Attribute;
ServerJob.Size = UDim2.fromOffset(GetTextSize(Attribute), 18);
script_Parent.VisibleButton.Activated:Connect(ToggleVisible);
script_Parent.Join.Activated:Connect(JobIdGui.create);