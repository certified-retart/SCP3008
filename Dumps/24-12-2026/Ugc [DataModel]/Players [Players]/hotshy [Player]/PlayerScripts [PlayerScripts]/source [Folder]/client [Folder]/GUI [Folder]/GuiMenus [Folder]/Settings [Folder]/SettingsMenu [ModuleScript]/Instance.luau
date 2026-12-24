-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings");
local Settings = LocalPlayer.PlayerGui:WaitForChild("PlayerInfo").Settings;
local Rank = require(game:GetService("ReplicatedStorage").Modules.Rank);
local script_SettingTooltips = require(script.SettingTooltips);
local Settings2 = require(script.Parent.GuiNavigation).Gui.Menus.Settings;
local v1 = game:GetService("MarketplaceService"):UserOwnsGamePassAsync(LocalPlayer.UserId, 5861830);
local v2 = {};
local v3 = {};
local v4 = {};
local v5 = {
    FieldOfView = { 50, 120, 90 },
    SnapToGridRange = { 0.05, 1, 0.25 },
    ReturnSensitivity = { 0.1, 2, 0.5 },
    CtrlRotationIncrement = { 0, 360, 15 },
    RotationIncrement = { 0, 360, 45 },
    ShiftRotationIncrement = { 0, 360, 90 },
    MasterVolume = { 0, 1, 1 },
    EnvironmentVolume = { 0, 1, 1 },
    SoundtrackVolume = { 0, 1, 1 }
};

for _, child in pairs(Settings2.List:GetChildren()) do
    for _, child2 in pairs(child:GetChildren()) do
        if child2:FindFirstChild("BoolInput") then
            table.insert(v2, child2);
            table.insert(v3, child2);
        elseif child2:FindFirstChild("NumberInput") then
            table.insert(v2, child2);
            table.insert(v4, child2);
        end;
    end;
end;

function UpdateTooltip(p6: string)
    -- upvalues: Settings2 (copy)
    for _, child in pairs(Settings2.List:GetChildren()) do
        child:FindFirstChild("ToolTip").TextBox.Text = p6;
    end;
end;

function UpdateGui(p7: string)
    -- upvalues: Settings2 (copy), Settings (copy)
    local v8 = Settings2.List:FindFirstChild(p7, true);
    local Attribute = Settings:GetAttribute(p7);

    if not v8 or Attribute == nil then
        warn(("Setting %s does not exist"):format(p7));

        return;
    end;

    if v8:FindFirstChild("BoolInput") then
        v8.BoolInput.ImageRectOffset = Vector2.xAxis * (Attribute and 50 or 0);
    elseif v8:FindFirstChild("NumberInput") then
        v8.NumberInput.Amount.Text = Attribute;
    end;

    local v9 = script.SettingFunctions:FindFirstChild(p7);

    if v9 then
        require(v9)(Attribute);
    end;
end;

function OnAttributeChanged(p10: string)
    UpdateGui(p10);
end;

for _, v in pairs(v2) do
    if Settings:GetAttribute(v.Name) == nil then
        warn(("Setting %s does not exist as an attribute"):format(v.Name));
    end;

    v.MouseEnter:Connect(function() -- Line: 81
        -- upvalues: v (copy), script_SettingTooltips (copy)
        if v.Name == "ToolTip" then
            return;
        end;

        local v11;

        if typeof(script_SettingTooltips[v.Name]) == "function" then
            v11 = script_SettingTooltips[v.Name]();
        else
            v11 = script_SettingTooltips[v.Name];
        end;

        UpdateTooltip(v11);
    end);
    v.MouseLeave:Connect(function() -- Line: 92
        UpdateTooltip("");
    end);
    UpdateGui(v.Name);
end;

for _, v in pairs(v3) do
    v.BoolInput.Activated:Connect(function() -- Line: 100
        -- upvalues: Settings (copy), v (copy)
        local Attribute = Settings:GetAttribute(v.Name);

        if Attribute == nil then
            warn(("Setting %s does not exist"):format(v.Name));

            return;
        end;

        Settings:SetAttribute(v.Name, not Attribute);
    end);
end;

for _, v in pairs(v4) do
    local u12 = v5[v.Name];
    v.NumberInput.Amount.PlaceholderText = u12[3];
    v.NumberInput.Amount.FocusLost:Connect(function(p13) -- Line: 113
        -- upvalues: v (copy), Settings (copy), u12 (copy)
        local v14 = tonumber(v.NumberInput.Amount.Text);

        if not v14 then
            return;
        end;

        if Settings:GetAttribute(v.Name) == nil then
            warn(("Setting %s does not exist"):format(v.Name));

            return;
        end;

        local math_clamp_ret = math.clamp(v14, u12[1], u12[2]);
        Settings:SetAttribute(v.Name, math_clamp_ret);
    end);
end;

Settings2.List.Gameplay.DisableWatch.Visible = v1;
Settings2.List.Gameplay.HideRank.Visible = Rank:GetGroupRank(LocalPlayer) >= 150;
Settings.AttributeChanged:Connect(OnAttributeChanged);

return {};