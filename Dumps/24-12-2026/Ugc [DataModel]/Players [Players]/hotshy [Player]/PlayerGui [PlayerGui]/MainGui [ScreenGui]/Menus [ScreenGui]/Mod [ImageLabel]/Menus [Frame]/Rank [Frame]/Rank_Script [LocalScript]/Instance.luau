-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local Players = game:GetService("Players");
local LocalPlayer = Players.LocalPlayer;
local ServiceModule = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("source").client.ServiceModule);
local Tween = require(game:GetService("ReplicatedStorage").Modules.Tween);
local Rank = require(game:GetService("ReplicatedStorage").Modules.Rank);
local script_Parent = script.Parent;
local Buttons = script_Parent.Buttons;
local ProblemText = script_Parent.ProblemText;
local u1 = require(ServiceModule.PlayerGui:WaitForChild("PopupGuis").PlayerList)(script.Parent:WaitForChild("PlayerList"));
local _ = LocalPlayer.Character;
local u2 = {};
local u3 = {
    Kick = Buttons.Mod.Kick,
    Spawn = Buttons.Mod.Spawn,
    Teleport = Buttons.Mod.Teleport,
    Employee = Buttons.Mod.Employee,
    Log = Buttons.Mod.Log,
    Music = Buttons.Admin.Music,
    PlayerSettings = Buttons.Admin.PlayerSettings,
    Time = Buttons.Admin.Time,
    MapGeneration = Buttons.CoOwner.MapGeneration,
    Rank = Buttons.CoOwner.Rank,
    Game = Buttons.CoOwner.Game
};
local u4 = { "Kick", "Spawn", "Teleport", "Employee", "Log" };
local u5 = { "Music", "PlayerSettings", "Time" };
local u6 = { "MapGeneration", "Game", "Rank" };

function ReturnImageFromBool(p7: boolean)
    return p7 and Vector2.new(50, 0) or Vector2.zero;
end;

function PlayerChangedAttribute(p8: string)
    -- upvalues: u3 (copy), u1 (copy), Buttons (copy), u4 (copy), u5 (copy), u6 (copy)
    for i, v in pairs(u3) do
        v.Input.ImageRectOffset = ReturnImageFromBool(u1.selectedPlayer:FindFirstChild("Permissions"):GetAttribute(i));
    end;

    Buttons.Mod.Divider.Input.ImageRectOffset = Vector2.new(50, 0);
    Buttons.Admin.Divider.Input.ImageRectOffset = Vector2.new(50, 0);
    Buttons.CoOwner.Divider.Input.ImageRectOffset = Vector2.new(50, 0);

    for _, v in pairs(u4) do
        if not u1.selectedPlayer.Permissions:GetAttribute(v) then
            Buttons.Mod.Divider.Input.ImageRectOffset = Vector2.zero;
            break;
        end;
    end;

    for _, v in pairs(u5) do
        if not u1.selectedPlayer.Permissions:GetAttribute(v) then
            Buttons.Admin.Divider.Input.ImageRectOffset = Vector2.zero;
            break;
        end;
    end;

    for _, v in pairs(u6) do
        if not u1.selectedPlayer.Permissions:GetAttribute(v) then
            Buttons.CoOwner.Divider.Input.ImageRectOffset = Vector2.zero;

            return;
        end;
    end;
end;

local u9 = 0;

function ShowProblem(u10: userdata, u11: string)
    -- upvalues: u9 (ref), Rank (copy), ProblemText (copy), Tween (copy)
    coroutine.wrap(function() -- Line: 92
        -- upvalues: u9 (ref), u10 (copy), Rank (ref), u11 (copy), ProblemText (ref), Tween (ref)
        u9 = u9 + 1;
        local Attribute = u10:GetAttribute("GroupRank");
        local v12 = Rank.RankColors[Rank.Ranks[Attribute]];

        if not v12 then
            warn("Error, rank not found");

            return;
        end;

        local v13 = {
            R = math.round(v12.R * 255),
            G = math.round(v12.G * 255),
            B = math.round(v12.B * 255)
        };
        ProblemText.Text = string.format("<stroke color=\"#000000\" thickness=\"1\" transparency=\"0.7\"><font color=\"rgb(%i,%i,%i)\"><b>%s</b></font></stroke> %s", v13.R, v13.G, v13.B, u10.Name, u11);
        Tween:Tween(ProblemText, {
            TextTransparency = 0
        }, 0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        task.wait(3.5);

        if u9 == u9 then
            Tween:Tween(ProblemText, {
                TextTransparency = 1
            }, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut);
        end;
    end)();
end;

function Apply(p14)
    -- upvalues: u1 (copy), LocalPlayer (copy), Vip (copy)
    local selectedPlayer = u1.selectedPlayer;
    local Attribute = LocalPlayer:GetAttribute("IngameRank");
    local Attribute2 = selectedPlayer:GetAttribute("GroupRank");
    local Attribute3 = selectedPlayer:GetAttribute("IngameRank");

    if selectedPlayer == LocalPlayer then
        ShowProblem(LocalPlayer, "is you. You cannot change your own ranks.");

        return;
    end;

    if Attribute <= Attribute2 then
        ShowProblem(selectedPlayer, "is an in-game moderator or above, and cannot have their ranks modified.");

        return;
    end;

    if Attribute <= Attribute3 then
        ShowProblem(selectedPlayer, "has the same or higher in-game rank than you, and cannot have their ranks modified.");

        return;
    end;

    if u1.selectedPlayer then
        Vip:FireServer("UpdatePlayerRank", {
            Ranks = p14,
            ToPlayer = selectedPlayer
        });
    end;
end;

function SelectPlayer(p15: userdata)
    -- upvalues: u2 (copy), u1 (copy), Rank (copy)
    local Character = p15.Character;

    if not (Character and Character:FindFirstChildOfClass("Humanoid")) then
        return;
    end;

    for _, v in pairs(u2) do
        v:Disconnect();
    end;

    if u1.selectedPlayer then
        u1.listFrame[u1.selectedPlayer.Name].Outline.Enabled = false;
    end;

    u1.functions.Post_SelectPlayer(p15);
    u1.listFrame[u1.selectedPlayer.Name].Outline.Enabled = true;
    local Attribute = u1.selectedPlayer:GetAttribute("GroupRank");

    if Attribute then
        u1.listFrame[u1.selectedPlayer.Name].TextColor3 = Rank.RankColors[Rank.Ranks[Attribute]];
    end;

    PlayerChangedAttribute();
    u2.attributeChanged = u1.selectedPlayer.Permissions.AttributeChanged:Connect(PlayerChangedAttribute);
end;

for _, child in pairs(Buttons:GetChildren()) do
    if child:IsA("Frame") then
        for _, child2 in pairs(child:GetChildren()) do
            if child2:IsA("ImageLabel") then
                child2.Input.MouseButton1Click:Connect(function() -- Line: 182
                    -- upvalues: child2 (copy), u1 (copy)
                    local v16 = {
                        [child2.Name] = not u1.selectedPlayer.Permissions:GetAttribute(child2.Name)
                    };
                    Apply(v16);
                end);
            end;
        end;
    end;
end;

function ClickMod()
    -- upvalues: Buttons (copy)
    local v17 = Buttons.Mod.Divider.Input.ImageRectOffset == Vector2.new(50, 0);
    Apply({
        Kick = not v17,
        Spawn = not v17,
        Teleport = not v17,
        Employee = not v17,
        Log = not v17
    });
end;

function ClickAdmin()
    -- upvalues: Buttons (copy)
    local v18 = Buttons.Admin.Divider.Input.ImageRectOffset == Vector2.new(50, 0);
    Apply({
        Music = not v18,
        PlayerSettings = not v18,
        Time = not v18
    });
end;

function ClickCoOwner()
    -- upvalues: Buttons (copy)
    local v19 = Buttons.CoOwner.Divider.Input.ImageRectOffset == Vector2.new(50, 0);
    Apply({
        Game = not v19,
        MapGeneration = not v19,
        Rank = not v19
    });
end;

Buttons.Mod.Divider.Input.MouseButton1Click:Connect(ClickMod);
Buttons.Admin.Divider.Input.MouseButton1Click:Connect(ClickAdmin);
Buttons.CoOwner.Divider.Input.MouseButton1Click:Connect(ClickCoOwner);
u1.functions.SelectPlayer = SelectPlayer;
SelectPlayer(Players.LocalPlayer);