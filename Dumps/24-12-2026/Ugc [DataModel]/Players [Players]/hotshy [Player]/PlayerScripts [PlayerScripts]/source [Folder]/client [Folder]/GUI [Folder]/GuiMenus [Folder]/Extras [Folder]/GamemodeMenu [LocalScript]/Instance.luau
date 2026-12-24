-- Decompiled with Potassium's decompiler.

local Gui = require(script.Parent.GuiNavigation).Gui;
local Content = Gui.Menus.Gamemodes.Content;
local Versions = Gui.Menus.Gamemodes.Versions;
local LocalPlayer = game.Players.LocalPlayer;
local PopupGuis = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PopupGuis");
local ConfirmationGui = require(PopupGuis.ConfirmationGui);
local VoiceChatService = game:GetService("VoiceChatService");
local TeleportService = game:GetService("TeleportService");
local _ = game.PlaceId;
local u1 = {};
local v2 = { {
        Codename = "3008",
        Name = "3008",
        Description = "The main game.",
        Id = 2768379856,
        Image = "rbxassetid://11591821990"
    }, {
        Codename = "Singleplayer",
        Name = "Singleplayer",
        Description = "3008 but with just you and your thoughts.\nIncludes an optional mod menu.",
        Id = 3824662112,
        Image = "rbxassetid://11591816578"
    }, {
        Codename = "100Players",
        Name = "100 Players",
        Description = "3008 with a max of 100 players.",
        Id = 9240295147,
        Image = "rbxassetid://11591817057"
    }, {
        Codename = "700Players",
        Name = "700 Players",
        Description = "3008 with a max of 700 players.",
        Id = 9240353587,
        Image = "rbxassetid://11591816945"
    }, {
        Codename = "Shattered",
        Name = "Shattered Reality",
        Description = "3008 but something is incredibly wrong.",
        Id = 6704458668,
        Image = "rbxassetid://11591816648"
    }, {
        Codename = "Voice",
        Name = "Voice Only",
        Description = "3008 but with only the voices of angels.",
        Id = 11614543894,
        Image = "rbxassetid://11591816466"
    } };

function GrayOutButton(p3: userdata)
    -- upvalues: u1 (copy)
    if u1[p3.Name] then
        u1[p3.Name]:Disconnect();
    end;

    p3.Active = false;
    p3.Selectable = false;
    p3.Locked.Visible = true;

    if p3.ClassName ~= "ImageButton" then
        p3.AutoButtonColor = false;
        p3.BackgroundTransparency = 0.4;
        p3.TextTransparency = 0.9;

        return;
    end;

    p3.ImageTransparency = 0.4;
    p3.ImageColor3 = Color3.new(0.5, 0.5, 0.5);
    p3.Title.TextTransparency = 0.9;
    p3.Description.TextTransparency = 0.9;
end;

function IndicateHere(p4: userdata)
    GrayOutButton(p4);
    p4.Locked.Visible = false;
    p4.Here.Visible = true;
end;

local v5 = { {
        Codename = "4125",
        Name = "4125",
        Id = 127222215565383
    }, {
        Codename = "4124",
        Name = "4124",
        Id = 16988541929
    }, {
        Codename = "4123",
        Name = "4123",
        Id = 13003089266
    }, {
        Codename = "4122",
        Name = "4122",
        Id = 16988606884
    }, {
        Codename = "4121",
        Name = "4121",
        Id = 6590467814
    }, {
        Codename = "2.7",
        Name = "v2.7",
        Id = 12146548680
    }, {
        Codename = "2.5",
        Name = "v2.5",
        Id = 12146555326
    }, {
        Codename = "2.4",
        Name = "v2.4",
        Id = 12146559508
    }, {
        Codename = "2.3",
        Name = "v2.3",
        Id = 12146562770
    }, {
        Codename = "2.2",
        Name = "v2.2",
        Id = 12146572337
    }, {
        Codename = "1.4",
        Name = "v1.4",
        Id = 12146577494
    } };

for i, v in v2 do
    local v6 = script.GameButton:Clone();
    v6.LayoutOrder = i;
    v6.Name = v.Codename;
    v6.Image = v.Image;
    v6.Description.Text = v.Description;
    v6.Title.Text = v.Name;
    v6.Parent = Content;
    u1[v.Codename] = v6.Activated:Connect(function() -- Line: 172
        -- upvalues: ConfirmationGui (copy), v (copy), TeleportService (copy), LocalPlayer (copy)
        if ConfirmationGui.create(string.format("Are you sure you want to teleport to %s?", v.Name)) then
            TeleportService:Teleport(v.Id, LocalPlayer);
        end;
    end);
end;

for i, v in v5 do
    local v7 = script.VersionButton:Clone();
    v7.LayoutOrder = i;
    v7.Name = v.Codename;
    v7.Text = v.Name;
    v7.Parent = Versions;
    u1[v.Codename] = v7.Activated:Connect(function() -- Line: 190
        -- upvalues: ConfirmationGui (copy), v (copy), TeleportService (copy), LocalPlayer (copy)
        if ConfirmationGui.create(string.format("Are you sure you want to teleport to 3008 %s?\nPrevious versions may be broken/unplayable.", v.Name)) then
            TeleportService:Teleport(v.Id, LocalPlayer);
        end;
    end);
end;

local success, result = pcall(VoiceChatService.IsVoiceEnabledForUserIdAsync, VoiceChatService, LocalPlayer.UserId);

if not (success and result) then
    GrayOutButton(Content.Voice);
end;

for _, v in v2 do
    if v.Id == game.PlaceId then
        IndicateHere(Content[v.Codename]);

        return;
    end;
end;