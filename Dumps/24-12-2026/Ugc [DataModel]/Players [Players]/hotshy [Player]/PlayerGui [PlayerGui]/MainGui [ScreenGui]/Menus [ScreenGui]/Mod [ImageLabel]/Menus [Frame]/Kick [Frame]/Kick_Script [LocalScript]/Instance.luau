-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ServiceModule = require(Players.LocalPlayer.PlayerScripts:WaitForChild("source").client.ServiceModule);
local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local BanList = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings"):WaitForChild("BanList");
local v1 = require(ServiceModule.PlayerGui:WaitForChild("PopupGuis").PlayerList)(script.Parent:WaitForChild("PlayerList"));
local script_Parent = script.Parent;
local InputList = script_Parent.InputList;
local ButtonList = script_Parent.ButtonList;
local SearchMethods = script_Parent.SearchMethods;
local u2 = {};
local u3 = {};
local u4 = {
    name = "",
    userId = ""
};
local u5 = "PlayerName";

function UpdateSearchMethod(p6: string)
    -- upvalues: InputList (copy), SearchMethods (copy), u5 (ref)
    InputList.Search.Text = ("Search %s..."):format(p6);
    SearchMethods[u5].Outline.Parent = SearchMethods[p6];
    u5 = p6;
end;

local v7 = {
    PlayerName = function() -- Line: 37, Name: PlayerName
        UpdateSearchMethod("PlayerName");
    end,

    UserID = function() -- Line: 41, Name: UserID
        UpdateSearchMethod("UserID");
    end
};

function FireEvent(p8)
    -- upvalues: u4 (ref), script_Parent (copy), Vip (copy)
    if #u4.name <= 0 then
        return;
    end;

    Vip:FireServer("ModerateUser", {
        Action = p8,
        Reason = script_Parent.Reason.Text,
        Player = u4
    });
    UpdatePlayerSearch();
end;

local v9 = {
    Kick = function() -- Line: 60, Name: Kick
        FireEvent("kick");
    end,

    Ban = function() -- Line: 61, Name: Ban
        FireEvent("ban");
    end,

    Unban = function() -- Line: 62, Name: Unban
        FireEvent("unban");
    end
};

function UpdatePlayerSearch()
    -- upvalues: u4 (ref), ButtonList (copy), BanList (copy)
    local name = u4.name;
    ButtonList.Kick.TextLabel.Text = ("Kick %s"):format(name);
    ButtonList.Unban.TextLabel.Text = ("Unban %s"):format(name);
    ButtonList.Ban.TextLabel.Text = ("Ban %s"):format(name);
    local v10 = BanList:FindFirstChild(u4.userId);
    ButtonList.Unban.Visible = v10;
end;

function SelectPlayer(p11: userdata)
    -- upvalues: u4 (ref)
    local Character = p11.Character;

    if not (Character and Character:FindFirstChildOfClass("Humanoid")) then
        return;
    end;

    u4 = {
        name = p11.Name,
        userId = p11.UserId
    };
    UpdatePlayerSearch();
end;

function CreateFakePlayer(p12: string, p13: string)
    -- upvalues: u4 (ref)
    u4 = {
        name = p12,
        userId = p13
    };
end;

function SearchPlayer()
    -- upvalues: InputList (copy), u5 (ref), u3 (copy), Players (copy), u2 (copy)
    local Text = InputList.Search.Text;

    if u5 == "PlayerName" then
        if #Text < 3 then
            warn("Name cannot be less than 3 characters");

            return;
        end;

        local v14;

        if u3[Text] then
            v14 = u3[Text];
        else
            v14 = Players:GetUserIdFromNameAsync(Text);

            if not v14 then
                warn("No valid username.");

                return;
            end;
        end;

        CreateFakePlayer(Text, v14);
    else
        if not tonumber(Text) then
            warn("Not a valid input.");

            return;
        end;

        local v15;

        if u2[Text] then
            v15 = u3[Text];
        else
            v15 = Players:GetNameFromUserIdAsync(Text);

            if not v15 then
                warn("No valid user ID.");

                return;
            end;
        end;

        CreateFakePlayer(v15, Text);
    end;

    UpdatePlayerSearch();
end;

SearchMethods.PlayerName.MouseButton1Click:Connect(v7.PlayerName);
SearchMethods.UserID.MouseButton1Click:Connect(v7.UserID);
ButtonList.Kick.MouseButton1Click:Connect(v9.Kick);
ButtonList.Ban.MouseButton1Click:Connect(v9.Ban);
ButtonList.Unban.MouseButton1Click:Connect(v9.Unban);
InputList.Search.ReturnPressedFromOnScreenKeyboard:Connect(SearchPlayer);
InputList.Search.FocusLost:Connect(function(p16: boolean) -- Line: 130
    if p16 then
        SearchPlayer();
    end;
end);
v1.functions.SelectPlayer = SelectPlayer;
SelectPlayer(Players.LocalPlayer);