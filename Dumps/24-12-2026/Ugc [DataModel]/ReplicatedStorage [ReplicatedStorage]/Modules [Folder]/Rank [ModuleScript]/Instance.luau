-- Decompiled with Potassium's decompiler.

local ServerSettings = game.ReplicatedStorage:WaitForChild("ServerSettings");
local u1 = {};
local u2 = {
    Ranks = { "User", "Mod", "Admin", "CoOwner", "Owner", "GameOwner" },
    RankName = {
        User = 1,
        Mod = 2,
        Admin = 3,
        CoOwner = 4,
        Owner = 5,
        GameOwner = 6
    },
    RankCommands = {
        Mod = { "Employee", "Kick", "Spawn", "Teleport", "Log" },
        Admin = { "Music", "PlayerSettings", "Time" },
        CoOwner = { "MapGeneration", "Rank", "Game" },
        Owner = { "Broadcast" },
        GameOwner = { "Code" }
    },
    RankColors = {
        User = Color3.fromRGB(255, 255, 255),
        Mod = Color3.fromRGB(255, 0, 255),
        Admin = Color3.fromRGB(0, 255, 0),
        CoOwner = Color3.fromRGB(179, 255, 0),
        Owner = Color3.fromRGB(0, 255, 127),
        GameOwner = Color3.fromRGB(162, 100, 250)
    }
};

function u2.GetMenuRank(p3: table, p4: string) -- Line: 58
    -- upvalues: u2 (copy)
    for i, v in u2.RankCommands do
        if table.find(v, p4) then
            return i, u2.RankName[i];
        end;
    end;
end;

function u2.GetPlayerRank(p5, p6) -- Line: 66
    -- upvalues: u2 (copy)
    local Attribute = p6:GetAttribute("UserRank");

    return Attribute, u2.RankDictionary[Attribute];
end;

function u2.RankToNumber(p7: table, p8: string) -- Line: 72
    -- upvalues: u2 (copy)
    return u2.RankNumbered[p8];
end;

function u2.NumberToRank(p9: table, p10: number) -- Line: 76
    -- upvalues: u2 (copy)
    return u2.Ranks[p10];
end;

function u2.ReturnAvailableCommandsFromPreset(p11: table, p12: number) -- Line: 80
    -- upvalues: u2 (copy)
    if type(p12) ~= "number" then
        return {};
    end;

    local v13 = {};

    for i = 1, p12 do
        local v14 = u2:NumberToRank(i);
        local v15 = u2.RankCommands[v14];
        local v16;

        if v15 then
            v16 = i;

            for _, v in v15 do
                v13[v] = true;
            end;
        else
            v16 = i;
        end;
    end;

    return v13;
end;

function u2.GetGroupRank(p17: table, u18: userdata) -- Line: 94
    -- upvalues: u1 (copy)
    local v19 = 0;
    local success, result = pcall(function() -- Line: 96
        -- upvalues: u1 (ref), u18 (copy)
        return u1[u18] or u18:GetRankInGroup(4769215);
    end);

    if success then
        if not u1[u18] then
            u1[u18] = result;

            return result;
        end;

        v19 = result;
    else
        warn("Failed to recieve group rank");
    end;

    return v19;
end;

function u2.GetRank(p20: table, p21: userdata) -- Line: 111
    -- upvalues: u2 (copy), ServerSettings (copy)
    local User = u2.RankName.User;
    local GroupRank = u2:GetGroupRank(p21);

    if GroupRank >= 150 then
        User = u2.RankName.Mod;
    end;

    if GroupRank >= 200 then
        User = u2.RankName.Admin;
    end;

    if p21.UserId == ServerSettings:GetAttribute("ServerOwner") then
        User = u2.RankName.Owner;
    end;

    if p21.UserId == 22718068 or p21.UserId == 1786366691 then
        User = u2.RankName.GameOwner;
    end;

    return User;
end;

function u2.GetIngameRank(p22: table, p23: userdata) -- Line: 134
    -- upvalues: u2 (copy)
    local v24 = 0;

    for i, v in p23:WaitForChild("Permissions"):GetAttributes() do
        if v ~= false then
            local _, v25 = u2:GetMenuRank(i);

            if v24 < v25 then
                v24 = v25;
            end;
        end;
    end;

    return v24;
end;

return u2;