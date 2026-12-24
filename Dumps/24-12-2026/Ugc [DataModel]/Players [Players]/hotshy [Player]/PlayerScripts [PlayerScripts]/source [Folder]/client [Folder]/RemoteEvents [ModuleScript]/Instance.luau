-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent.ServiceModule);
local Communication = require(script.Parent.Communication);
local WhistlingHighlighting = require(script.Parent.InputFunctions.WhistlingHighlighting);
local PlayerInfoDetection = require(script.Parent.PlayerInfoDetection);
local ErrorWatcher = require(script.Parent.ErrorWatcher);
local Playerlist = require(script.Parent.Playerlist);
local Players = game:GetService("Players");
game:GetService("StarterGui");
local u1 = {};
game:GetService("TextChatService"):WaitForChild("TextChannels"):WaitForChild("RBXGeneral");
u1.Jobs = {
    ShowTip = function(p2) -- Line: 18
        -- upvalues: ServiceModule (copy)
        if not ServiceModule.SettingFolder:GetAttribute("EnableTips") then
            return;
        end;

        ServiceModule:CreateChatMessage(p2.Tip, Color3.fromRGB(255, 226, 61));
    end,

    OnPlayerLeave = function(p3) -- Line: 23
        -- upvalues: ServiceModule (copy)
        if not ServiceModule.SettingFolder:GetAttribute("EnableLeaveMessages") then
            return;
        end;

        ServiceModule:CreateChatMessage(string.format("%s left.", p3.Player.Name), Color3.fromRGB(255, 194, 94));
    end,

    OnPlayerDeath = function(p4) -- Line: 28
        -- upvalues: ServiceModule (copy)
        ServiceModule:CreateChatMessage(p4.Message, Color3.fromRGB(255, 115, 117));
    end,

    BombWarning = function(p5) -- Line: 32
        -- upvalues: ServiceModule (copy)
        ServiceModule:CreateChatMessage("A Bomb Will Fall In 10 Seconds", Color3.fromRGB(255, 32, 32));
    end,

    RequestHiddenPlayer = function(p6) -- Line: 36
        -- upvalues: Playerlist (copy)
        if p6.Hide == true then
            Playerlist:HideTags(p6.Player);

            return;
        end;

        Playerlist:ShowTags(p6.Player);
    end,

    NightEnded = function(p7) -- Line: 44
        -- upvalues: PlayerInfoDetection (copy)
        PlayerInfoDetection:NightSurvived();
    end,

    ServerError = function(p8) -- Line: 48
        -- upvalues: ErrorWatcher (copy)
        ErrorWatcher:AddError();
    end,

    Broadcast = function(p9) -- Line: 52
        -- upvalues: Communication (copy)
        Communication:CreateBroadcastMessage(p9.Author, p9.Message, p9.Color);
    end,

    RequestCommandLog = function(p10) -- Line: 56
        -- upvalues: Communication (copy)
        Communication:AddCommandLog(p10.timestamp, p10.message);
    end,

    ShowWhistle = function(p11: table) -- Line: 60
        -- upvalues: WhistlingHighlighting (copy)
        WhistlingHighlighting:CreatePlayerGui(p11);
    end
};

function u1.OnClientEvent(u12, u13) -- Line: 65
    -- upvalues: u1 (copy)
    if u1.Jobs[u12] then
        task.spawn(function() -- Line: 67
            -- upvalues: u1 (ref), u12 (copy), u13 (copy)
            u1.Jobs[u12](u13);
        end);
    end;
end;

ServiceModule.ReplicatedStorage.Remotes.Communication.OnClientEvent:Connect(u1.OnClientEvent);
Players.PlayerRemoving:Connect(function(p14) -- Line: 73, Name: PlayerLeft
    -- upvalues: u1 (copy)
    u1.Jobs.OnPlayerLeave({
        Player = p14
    });
end);

return u1;