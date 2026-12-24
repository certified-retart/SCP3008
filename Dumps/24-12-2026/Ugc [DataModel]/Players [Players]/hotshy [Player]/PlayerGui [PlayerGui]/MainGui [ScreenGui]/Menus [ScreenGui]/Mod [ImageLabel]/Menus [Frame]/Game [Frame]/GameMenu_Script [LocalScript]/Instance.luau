-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local Players = game:GetService("Players");
local PopupGuis = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PopupGuis");
local TextGui = require(PopupGuis.TextGui);
local SliderGui = require(PopupGuis.SliderGui);
require(Players.LocalPlayer.PlayerScripts:WaitForChild("source").client.ServiceModule);
local script_Parent = script.Parent;
local ServerProperties = script_Parent:WaitForChild("ServerProperties");
local DefaultSettings = script_Parent:WaitForChild("DefaultSettings");
local PlayerProperties = DefaultSettings.PlayerProperties;
local ServerSettings = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings");
local _ = ServerSettings.DefaultProperties;

function ReturnImageFromBool(p1: boolean)
    return p1 and Vector2.new(50, 0) or Vector2.zero;
end;

function Fire(p2, p3, p4)
    -- upvalues: Vip (copy)
    Vip:FireServer(p2, {
        Property = p3,
        Value = p4
    });
end;

function ApplyServerName()
    -- upvalues: TextGui (copy), ServerProperties (copy)
    local v5 = TextGui.create({
        title = "Server Name",
        characterlimit = 30,
        fontsize = 18,
        multiline = false
    }, ServerProperties.ServerName.Button.Text);

    if v5 then
        ServerProperties.ServerName.Button.Text = v5.Text;
        Fire("ApplyServerProperty", "ServerName", v5.Text);
    end;
end;

function ApplyJoinMessage()
    -- upvalues: TextGui (copy), ServerProperties (copy)
    local v6 = TextGui.create({
        title = "Join Message",
        characterlimit = 80,
        fontsize = 18,
        multiline = false
    }, ServerProperties.JoinMessage.Button.Text);

    if v6 then
        ServerProperties.JoinMessage.Button.Text = v6.Text;
        Fire("ApplyServerProperty", "JoinMessage", v6.Text);
    end;
end;

function ApplyGravity()
    -- upvalues: SliderGui (copy), ServerProperties (copy)
    local v7 = SliderGui.create({
        name = "Gravity - 196.2",
        min = -500,
        max = 500,
        precision = 1
    }, workspace.Gravity);

    if v7 then
        ServerProperties.Gravity.Button.Text = v7.Value;
        Fire("ChangeGameValue", "Gravity", v7.Value);
    end;
end;

function ApplyThrowForce()
    -- upvalues: SliderGui (copy), ServerSettings (copy), ServerProperties (copy)
    local v8 = SliderGui.create({
        name = "Throw Force - 1",
        min = -50,
        max = 50,
        precision = 0
    }, ServerSettings:GetAttribute("ThrowForce"));

    if v8 then
        ServerProperties.ThrowForce.Button.Text = v8.Value;
        Fire("ChangeGameValue", "ThrowForce", v8.Value);
    end;
end;

function ApplyBombDrop()
    -- upvalues: ServerSettings (copy), DefaultSettings (copy)
    local v9 = not ServerSettings:GetAttribute("BombDrop");
    Fire("ApplyServerProperty", "BombDrop", v9);
    DefaultSettings.GameSettings.RandomBomb.BoolInput.ImageRectOffset = ReturnImageFromBool(v9);
end;

function ApplyDefaultProperties()
    -- upvalues: PlayerProperties (copy), Vip (copy)
    Vip:FireServer("UpdateDefaultPlayerProperties", {
        Properties = {
            Health = PlayerProperties.Health.Value.Text,
            MaxHealth = PlayerProperties.Health.Max.Text,
            Energy = PlayerProperties.Energy.Value.Text,
            MaxEnergy = PlayerProperties.Energy.Max.Text,
            Hunger = PlayerProperties.Hunger.Value.Text,
            MaxHunger = PlayerProperties.Hunger.Max.Text
        }
    });
end;

DefaultSettings.GameSettings.RandomBomb.BoolInput.MouseButton1Click:Connect(ApplyBombDrop);
DefaultSettings.PlayerProperties.ApplyValues.MouseButton1Click:Connect(ApplyDefaultProperties);
ServerProperties.ServerName.Button.MouseButton1Click:Connect(ApplyServerName);
ServerProperties.JoinMessage.Button.MouseButton1Click:Connect(ApplyJoinMessage);
ServerProperties.Gravity.Button.MouseButton1Click:Connect(ApplyGravity);
ServerProperties.ThrowForce.Button.MouseButton1Click:Connect(ApplyThrowForce);