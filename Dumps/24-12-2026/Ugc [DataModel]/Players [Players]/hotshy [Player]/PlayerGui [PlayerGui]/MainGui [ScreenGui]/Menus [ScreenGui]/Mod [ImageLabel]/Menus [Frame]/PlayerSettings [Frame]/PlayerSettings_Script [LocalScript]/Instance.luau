-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local Players = game:GetService("Players");
local ServiceModule = require(Players.LocalPlayer.PlayerScripts:WaitForChild("source").client.ServiceModule);
local u1 = require(ServiceModule.PlayerGui:WaitForChild("PopupGuis").PlayerList)(script.Parent:WaitForChild("PlayerList"));
local _ = Players.LocalPlayer.Character;
local PropertyDisplay = script.Parent:WaitForChild("PropertyDisplay");
local PlayerProperties = PropertyDisplay:WaitForChild("PlayerProperties");
local PlayerSettings = PropertyDisplay:WaitForChild("PlayerSettings");
local u2 = {};

function PlayerChangedInfo()
    -- upvalues: PropertyDisplay (copy)
    PropertyDisplay.LiveAlert.Visible = true;
end;

local u3 = { "AlwaysAnchor", "CanPickUp", "CanInteract" };

function ReturnImageFromBool(p4: boolean)
    if p4 == true then
        return Vector2.new(50, 0);
    end;

    return Vector2.new(0, 0);
end;

function PlayerChangedAttribute()
    -- upvalues: u3 (copy), PlayerSettings (copy), u1 (copy)
    PlayerChangedInfo();

    for _, v in pairs(u3) do
        PlayerSettings[v].BoolInput.ImageRectOffset = ReturnImageFromBool(u1.selectedPlayer:GetAttribute(v));
    end;

    PlayerSettings.MaxInventorySpace.NumberInput.Amount.Text = u1.selectedPlayer:GetAttribute("MaxInventorySpace");
    PlayerSettings.ScrollDistance.NumberInput.Amount.Text = u1.selectedPlayer:GetAttribute("ScrollDistance");
end;

function SelectPlayer(p5: userdata)
    -- upvalues: u2 (copy), PropertyDisplay (copy), u1 (copy), PlayerProperties (copy), PlayerSettings (copy)
    local Character = p5.Character;
    local v6 = Character:FindFirstChildOfClass("Humanoid");

    if not (Character and v6) then
        return;
    end;

    for _, v in pairs(u2) do
        v:Disconnect();
    end;

    PropertyDisplay.LiveAlert.Visible = false;

    if u1.selectedPlayer then
        u1.listFrame[u1.selectedPlayer.Name].Outline.Enabled = false;
    end;

    u1.functions.Post_SelectPlayer(p5);
    u1.listFrame[u1.selectedPlayer.Name].Outline.Enabled = true;
    PropertyDisplay.PropertyTitle.Text = string.format("<b>%s\'s</b> properties", p5.Name);
    PropertyDisplay.SettingsTitle.Text = string.format("<b>%s\'s</b> settings", p5.Name);
    PlayerProperties.Health.Value.Text = math.ceil(v6.Health);
    PlayerProperties.Health.Max.Text = math.ceil(v6.MaxHealth);
    PlayerProperties.Energy.Value.Text = string.format("%.2f", v6:GetAttribute("Energy"));
    local Max = PlayerProperties.Energy.Max;
    local Attribute = v6:GetAttribute("MaxEnergy");
    Max.Text = math.ceil(Attribute);
    local Value = PlayerProperties.Hunger.Value;
    local Attribute2 = v6:GetAttribute("Hunger");
    Value.Text = math.ceil(Attribute2);
    local Max2 = PlayerProperties.Hunger.Max;
    local Attribute3 = v6:GetAttribute("MaxHunger");
    Max2.Text = math.ceil(Attribute3);
    PlayerSettings.CanPickUp.BoolInput.ImageRectOffset = ReturnImageFromBool(p5:GetAttribute("CanPickUp"));
    PlayerSettings.CanInteract.BoolInput.ImageRectOffset = ReturnImageFromBool(p5:GetAttribute("CanInteract"));
    PlayerSettings.AlwaysAnchor.BoolInput.ImageRectOffset = ReturnImageFromBool(p5:GetAttribute("AlwaysAnchor"));
    PlayerSettings.MaxInventorySpace.NumberInput.Amount.Text = p5:GetAttribute("MaxInventorySpace");
    PlayerSettings.ScrollDistance.NumberInput.Amount.Text = p5:GetAttribute("ScrollDistance");
    u2.HealthChanged = v6.HealthChanged:Connect(PlayerChangedInfo);
    u2.AttributeChanged = v6.AttributeChanged:Connect(PlayerChangedInfo);
    u2.PickupChanged = p5:GetAttributeChangedSignal("CanPickUp"):Connect(PlayerChangedAttribute);
    u2.InteractChanged = p5:GetAttributeChangedSignal("CanInteract"):Connect(PlayerChangedAttribute);
    u2.AlwaysAnchorChanged = p5:GetAttributeChangedSignal("AlwaysAnchor"):Connect(PlayerChangedAttribute);
    u2.InventorySpaceChanged = p5:GetAttributeChangedSignal("MaxInventorySpace"):Connect(PlayerChangedAttribute);
    u2.ScrollDistanceChanged = p5:GetAttributeChangedSignal("ScrollDistance"):Connect(PlayerChangedAttribute);
end;

function Apply(p7)
    -- upvalues: u1 (copy), Vip (copy)
    if u1.selectedPlayer then
        Vip:FireServer("UpdatePlayerProperties", {
            Properties = p7,
            ToPlayer = u1.selectedPlayer
        });
        task.wait(0.05);
        SelectPlayer(u1.selectedPlayer);
    end;
end;

local u12 = {
    ApplyStat = function(p8: table) -- Line: 110, Name: ApplyStat
        Apply({
            [p8.stat] = p8.value
        });
    end,

    SetStat = function(p9, p10) -- Line: 117, Name: SetStat
        local v11 = {
            [p9] = p10,
            [string.format("Max%s", p9)] = p10
        };
        Apply(v11);
    end
};

for _, child in pairs(PlayerProperties:GetChildren()) do
    if not child:IsA("UIComponent") then
        local u13 = {
            Regen = child:FindFirstChild("Regen"),
            God = child:FindFirstChild("God"),
            Value = child:FindFirstChild("Value"),
            Max = child:FindFirstChild("Max")
        };
        u13.God.MouseButton1Click:Connect(function() -- Line: 135
            -- upvalues: u12 (copy), child (copy)
            u12.SetStat(child.Name, (1 / 0));
        end);
        u13.Regen.MouseButton1Click:Connect(function() -- Line: 138
            -- upvalues: u12 (copy), child (copy)
            u12.SetStat(child.Name, 100);
        end);
        u13.Value.FocusLost:Connect(function(p14) -- Line: 142
            -- upvalues: u12 (copy), child (copy), u13 (copy)
            u12.ApplyStat({
                stat = child.Name,
                value = u13.Value.Text
            });
        end);
        u13.Value.ReturnPressedFromOnScreenKeyboard:Connect(function() -- Line: 146
            -- upvalues: u12 (copy), child (copy), u13 (copy)
            u12.ApplyStat({
                stat = child.Name,
                value = u13.Value.Text
            });
        end);
        u13.Max.FocusLost:Connect(function(p15) -- Line: 149
            -- upvalues: u12 (copy), child (copy), u13 (copy)
            u12.ApplyStat({
                stat = child.Name,
                value = u13.Max.Text
            });
        end);
        u13.Max.ReturnPressedFromOnScreenKeyboard:Connect(function() -- Line: 153
            -- upvalues: u12 (copy), child (copy), u13 (copy)
            u12.ApplyStat({
                stat = child.Name,
                value = u13.Max.Text
            });
        end);
    end;
end;

PlayerSettings.AlwaysAnchor.BoolInput.MouseButton1Click:Connect(function() -- Line: 159
    -- upvalues: u1 (copy)
    local v16 = {
        AlwaysAnchor = not u1.selectedPlayer:GetAttribute("AlwaysAnchor")
    };
    Apply(v16);
end);
PlayerSettings.CanPickUp.BoolInput.MouseButton1Click:Connect(function() -- Line: 165
    -- upvalues: u1 (copy)
    local v17 = {
        CanPickUp = not u1.selectedPlayer:GetAttribute("CanPickUp")
    };
    Apply(v17);
end);
PlayerSettings.CanInteract.BoolInput.MouseButton1Click:Connect(function() -- Line: 171
    -- upvalues: u1 (copy)
    local v18 = {
        CanInteract = not u1.selectedPlayer:GetAttribute("CanInteract")
    };
    Apply(v18);
end);

function u12.ApplyScrollDistance(p19) -- Line: 177
    -- upvalues: PlayerSettings (copy)
    local v20 = tonumber(PlayerSettings.ScrollDistance.NumberInput.Amount.Text) or 0;
    local v21 = {
        ScrollDistance = math.clamp(v20, 2, 100)
    };
    Apply(v21);
end;

function u12.ApplyMaxInventorySpace(p22) -- Line: 184
    -- upvalues: PlayerSettings (copy)
    local _ = tonumber(PlayerSettings.MaxInventorySpace.NumberInput.Amount.Text) or 0;
    local v23 = {
        MaxInventorySpace = math.clamp(PlayerSettings.MaxInventorySpace.NumberInput.Amount.Text, 1, 100)
    };
    Apply(v23);
end;

PlayerSettings.ScrollDistance.NumberInput.Amount.ReturnPressedFromOnScreenKeyboard:Connect(u12.ApplyScrollDistance);
PlayerSettings.ScrollDistance.NumberInput.Amount.FocusLost:Connect(u12.ApplyScrollDistance);
PlayerSettings.MaxInventorySpace.NumberInput.Amount.ReturnPressedFromOnScreenKeyboard:Connect(u12.ApplyMaxInventorySpace);
PlayerSettings.MaxInventorySpace.NumberInput.Amount.FocusLost:Connect(u12.ApplyMaxInventorySpace);
u1.functions.SelectPlayer = SelectPlayer;
SelectPlayer(Players.LocalPlayer);