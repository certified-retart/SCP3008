-- Decompiled with Potassium's decompiler.

local v1 = script:FindFirstAncestor("client");
local ServiceModule = require(v1.ServiceModule);
local InputFunctions = require(v1.InputFunctions);
local HurtEffects = require(v1.HurtEffects);
local u2 = ServiceModule.Character or ServiceModule.LocalPlayer.CharacterAdded:Wait();
local Humanoid = u2:WaitForChild("Humanoid");
local script_GuiAnimations = require(script.GuiAnimations);
local u3 = {
    Colors = require(script.Colors),
    OldInfo = {
        Health = 100,
        MaxHealth = 100,
        Energy = 100,
        MaxEnergy = 100,
        Hunger = 100,
        MaxHunger = 100
    },
    CurrentInfo = {
        Health = 100,
        MaxHealth = 100,
        Energy = 100,
        MaxEnergy = 100,
        Hunger = 100,
        MaxHunger = 100
    },
    PlayerStats = ServiceModule.MainGui:WaitForChild("PlayerStats")
};

function u3.GetStatInfoDifference(p4: string) -- Line: 39
    -- upvalues: u3 (copy)
    if u3.CurrentInfo[p4] then
        return u3.CurrentInfo[p4] - u3.OldInfo[p4];
    end;
end;

function u3.ApplyStatInfo(p5) -- Line: 44
    -- upvalues: Humanoid (ref)
    if not p5 then
        return;
    end;

    p5.Health = Humanoid.Health;
    p5.MaxHealth = Humanoid.MaxHealth;
    p5.Energy = Humanoid:GetAttribute("Energy");
    p5.MaxEnergy = Humanoid:GetAttribute("MaxEnergy");
    p5.Hunger = Humanoid:GetAttribute("Hunger");
    p5.MaxHunger = Humanoid:GetAttribute("MaxHunger");
end;

function u3.GetStatColorValue(p6: string, p7: number) -- Line: 56
    -- upvalues: u3 (copy), ServiceModule (copy)
    local v8 = u3.Colors[p6];
    local table_pack_ret = table.pack(v8.start:ToHSV());
    local table_pack_ret2 = table.pack(v8.finish:ToHSV());

    return Color3.fromHSV(ServiceModule:lerp(table_pack_ret[1], table_pack_ret2[1], p7), ServiceModule:lerp(table_pack_ret[2], table_pack_ret2[2], p7), ServiceModule:lerp(table_pack_ret[3], table_pack_ret2[3], p7));
end;

function u3.HealthChanged(p9) -- Line: 65
    -- upvalues: Humanoid (ref), u3 (copy), InputFunctions (copy), script_GuiAnimations (copy), ServiceModule (copy)
    local Health = Humanoid.Health;
    local v10 = Health - u3.OldInfo.Health;
    local v11 = Health / Humanoid.MaxHealth;
    string.format("%i%%", (math.ceil(v11 * 100)));

    if Health < 10 and Health > 0 then
        InputFunctions.TurnOnLowHealth();
    else
        InputFunctions.TurnOffLowHealth();
    end;

    if v10 ~= 0 then
        script_GuiAnimations:CreateMarker(u3.PlayerStats.Health, v10, v10 < 0 and Color3.fromRGB(255, 42, 45) or Color3.fromRGB(43, 255, 50));
    end;

    if v10 < 0 then
        script_GuiAnimations:SpawnBloodParticle(-v10 / 2.5);

        if v10 < -3 then
            u3.PlayerStats.Health.Size = UDim2.new(1, 18, 0, 22);
            u3.PlayerStats.Health.Position = UDim2.new(0, -9, 0, -8);
            u3.PlayerStats.Health:TweenSizeAndPosition(UDim2.new(1, 0, 0, 14), UDim2.fromScale(0.5, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.2, true);
        end;

        u3.PlayerStats.Health.Fill.BackgroundColor3 = Color3.fromHSV(0, 0.6666666666666666, 0.9019607843137255);
    else
        script_GuiAnimations:SpawnHealParticle(v10 / 8);
        u3.PlayerStats.Health:TweenPosition(UDim2.fromScale(0.5, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.6, true);
        u3.PlayerStats.Health.Fill.BackgroundColor3 = Color3.new(1, 1, 1);
    end;

    u3.PlayerStats.Health.Fill:TweenSize(UDim2.new(math.clamp(v11, 0, 1), 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.7, true);
    ServiceModule:Tween(u3.PlayerStats.Health.Fill, {
        BackgroundColor3 = u3.GetStatColorValue("Health", 1 - v11)
    }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    ServiceModule:Tween(u3.PlayerStats.Health.HealthInt, {
        Value = math.ceil(Health)
    }, 0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    u3.OldInfo.Health = Health;
    u3.OldInfo.MaxHealth = Humanoid.MaxHealth;
    local v12 = Health == (1 / 0) and true or Humanoid.MaxHealth == (1 / 0);
    u3.PlayerStats.Health.InfiniteFill.Visible = v12;
    u3.PlayerStats.Health.InfiniteValue.Visible = v12;
    u3.PlayerStats.Health.Fill.Visible = not v12;
    u3.PlayerStats.Health.Value.Visible = not v12;
end;

function u3.HealthIntUpdate() -- Line: 114
    -- upvalues: u3 (copy), Humanoid (ref)
    u3.PlayerStats.Health.Value.Text = string.format("%i/%i", math.ceil(u3.PlayerStats.Health.HealthInt.Value), (math.ceil(Humanoid.MaxHealth)));
end;

function u3.UpdateStats(p13) -- Line: 119
    -- upvalues: Humanoid (ref), u3 (copy), ServiceModule (copy), HurtEffects (copy)
    if p13:sub(1, 6) == "Frozen" then
        return;
    end;

    local v14;

    if p13:find("Max") then
        v14 = p13:gsub("Max", "");
    else
        local string_format_ret = string.format("Max%s", p13);
        v14 = p13;
        p13 = string_format_ret;
    end;

    if not (v14 and p13) then
        warn("String not found! PlayerStatModule");

        return;
    end;

    local Attribute = Humanoid:GetAttribute(v14);
    local Attribute2 = Humanoid:GetAttribute(p13);
    u3.PlayerStats:FindFirstChild(v14);
    local _ = Attribute - u3.OldInfo[v14];
    local v15 = Attribute / u3.OldInfo[p13];
    local string_format_ret = string.format("%i%%", (math.ceil(v15 * 100)));
    local v16 = Attribute == (1 / 0) and true or Attribute2 == (1 / 0);
    u3.PlayerStats[v14].InfiniteFill.Visible = v16;
    u3.PlayerStats[v14].InfiniteValue.Visible = v16;
    u3.PlayerStats[v14].Fill.Visible = not v16;
    u3.PlayerStats[v14].Value.Visible = not v16;
    u3.PlayerStats[v14].Value.Text = string_format_ret;
    u3.PlayerStats[v14].Fill:TweenSize(UDim2.new(math.clamp(v15, 0, 1), 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.7, true);
    ServiceModule:Tween(u3.PlayerStats[v14].Fill, {
        BackgroundColor3 = u3.GetStatColorValue(v14, 1 - v15)
    }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

    if Humanoid:GetAttribute("Hunger") <= 10 and math.random(6) == 1 then
        HurtEffects:StomachGrowl();
    end;

    u3.OldInfo[v14] = Attribute;
end;

u3.PlayerStats.Health.HealthInt.Changed:Connect(u3.HealthIntUpdate);
local u17 = {
    StatChanged = Humanoid.AttributeChanged:Connect(u3.UpdateStats),
    HealthChanged = Humanoid.HealthChanged:Connect(u3.HealthChanged),
    MaxHealthChanged = Humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(u3.HealthChanged)
};
ServiceModule.LocalPlayer.CharacterAdded:Connect(function(p18) -- Line: 175
    -- upvalues: u2 (ref), Humanoid (ref), u17 (copy), u3 (copy)
    u2 = p18;
    Humanoid = p18:WaitForChild("Humanoid");

    for _, v in pairs(u17) do
        v:Disconnect();
    end;

    u17.StatChanged = Humanoid.AttributeChanged:Connect(u3.UpdateStats);
    u17.HealthChanged = Humanoid.HealthChanged:Connect(u3.HealthChanged);
    u17.MaxHealthChanged = Humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(u3.HealthChanged);
    u3.HealthChanged(100);
end);

return u3;