-- Decompiled with Potassium's decompiler.

local TextChatService = game:GetService("TextChatService");
local Players = game:GetService("Players");
local Rank = require(game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Rank"));
local u1 = { "User", "Mod", "Admin", "CoOwner", "Server Host", "Owner" };

function TextChatService.OnIncomingMessage(p2: userdata) -- Line: 14
    -- upvalues: Players (copy), Rank (copy), u1 (copy)
    local TextChatMessageProperties = Instance.new("TextChatMessageProperties");

    if p2.TextSource then
        local PlayerByUserId = Players:GetPlayerByUserId(p2.TextSource.UserId);

        if PlayerByUserId:GetAttribute("Undercover") then
            return;
        end;

        local v3 = PlayerByUserId:GetAttribute("GroupRank") or 0;

        if v3 == 1 or v3 == 4 then
            return;
        end;

        local v4 = Rank:NumberToRank(v3);
        TextChatMessageProperties.PrefixText = "<font color=\'#" .. Rank.RankColors[v4]:ToHex() .. "\'>[" .. u1[v3] .. "]</font> " .. p2.PrefixText;
    end;

    return TextChatMessageProperties;
end;