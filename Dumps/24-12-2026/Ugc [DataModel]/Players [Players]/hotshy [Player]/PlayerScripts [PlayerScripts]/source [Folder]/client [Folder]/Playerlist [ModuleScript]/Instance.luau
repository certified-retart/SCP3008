-- Decompiled with Potassium's decompiler.

local u1 = {};
game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
game:GetService("LocalizationService");
local MarketplaceService = game:GetService("MarketplaceService");
local Size48x48 = Enum.ThumbnailSize.Size48x48;
local HeadShot = Enum.ThumbnailType.HeadShot;
local Players = game:GetService("Players");
local LocalPlayer = game.Players.LocalPlayer;
local ServiceModule = require(script.Parent.ServiceModule);
local Rank = require(ServiceModule.ReplicatedStorage.Modules.Rank);
local Playerlist = ServiceModule.PlayerGui.Playerlist.Playerlist;
local u2 = {};
local u3 = {};

function GuiEnter(p4)
    -- upvalues: ServiceModule (copy)
    local Slider = p4.Icons.PlayerName.Slider;
    ServiceModule:Tween(p4.Avatar, {
        ImageTransparency = 0.75
    }, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    ServiceModule:Tween(Slider, {
        AnchorPoint = Vector2.new(0, 1)
    }, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    ServiceModule:Tween(Slider.Username, {
        Visible = true,
        TextTransparency = 0,
        TextStrokeTransparency = 0.75
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    ServiceModule:Tween(Slider.DisplayName, {
        Visible = false,
        TextTransparency = 1,
        TextStrokeTransparency = 1
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
end;

function GuiLeave(p5)
    -- upvalues: ServiceModule (copy)
    local Slider = p5.Icons.PlayerName.Slider;
    ServiceModule:Tween(p5.Avatar, {
        ImageTransparency = 0.5
    }, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    ServiceModule:Tween(Slider, {
        AnchorPoint = Vector2.new(0, 0)
    }, 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    ServiceModule:Tween(Slider.DisplayName, {
        Visible = true,
        TextTransparency = 0,
        TextStrokeTransparency = 0.75
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    ServiceModule:Tween(Slider.Username, {
        Visible = false,
        TextTransparency = 1,
        TextStrokeTransparency = 1
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
end;

function resizePlayerlist()
    -- upvalues: Players (copy), Playerlist (copy)
    local v6 = #Players:GetPlayers();
    local v7 = v6 * 2 + v6 * 24;
    Playerlist.Size = UDim2.fromOffset(190, (math.min(v7, 260)));
    Playerlist.CanvasSize = UDim2.fromOffset(190, v7);
end;

function addPlayerToPlayerlist(u8)
    -- upvalues: LocalPlayer (copy), ServiceModule (copy), Rank (copy), u2 (copy), Players (copy), HeadShot (copy), Size48x48 (copy), MarketplaceService (copy), u3 (copy), Playerlist (copy)
    local UserId = u8.UserId;
    local Name = u8.Name;
    local DisplayName = u8.DisplayName;
    local MembershipType = u8.MembershipType;
    local u9 = script.PlayerTemplate:Clone();
    u9.Name = u8.Name;
    local Icons = u9.Icons;
    Icons.PlayerName.Slider.Username.Text = string.format("@%s", Name);
    Icons.PlayerName.Slider.DisplayName.Text = DisplayName;

    if u8 == LocalPlayer then
        u9.BackgroundColor3 = Color3.fromRGB(33, 73, 103);
    end;

    if MembershipType == Enum.MembershipType.Premium then
        Icons.Premium.Visible = true;
    end;

    if u8:GetAttribute("Undercover") ~= true then
        if UserId == 22718068 or UserId == 1786366691 then
            Icons.Owner.Visible = true;
        end;

        if UserId == ServiceModule.ServerSettings:GetAttribute("ServerOwner") then
            Icons.VIPOwner.Visible = true;
        end;

        if Rank:GetGroupRank(u8) >= 150 then
            Icons.Moderator.Visible = true;
        end;
    end;

    if u2[UserId] then
        u9.Avatar.Image = u2[UserId];
    else
        local coroutine_create_ret = coroutine.create(function() -- Line: 100
            -- upvalues: Players (ref), UserId (copy), HeadShot (ref), Size48x48 (ref), u9 (copy), u2 (ref)
            local UserThumbnailAsync, _ = Players:GetUserThumbnailAsync(UserId, HeadShot, Size48x48);

            if not UserThumbnailAsync then
                u9.Avatar.Visible = false;

                return;
            end;

            u9.Avatar.Image = UserThumbnailAsync;
            u2[UserId] = UserThumbnailAsync;
        end);
        coroutine.resume(coroutine_create_ret);
    end;

    local coroutine_create_ret = coroutine.create(function() -- Line: 115
        -- upvalues: LocalPlayer (ref), UserId (copy), Icons (copy), MarketplaceService (ref), u8 (copy)
        pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref), UserId (ref), Icons (ref)
            if LocalPlayer:IsFriendsWith(UserId) then
                Icons.Friend.Visible = true;
            end;
        end);
        local success, result = pcall(function() -- Line: 122
            -- upvalues: MarketplaceService (ref), u8 (ref)
            return MarketplaceService:PlayerOwnsAsset(u8, 24112667);
        end);

        if success then
            Icons.Chicken.Visible = result;
        end;
    end);
    coroutine.resume(coroutine_create_ret);
    u3[Name] = {};
    u3[Name].MouseEnter = u9.MouseEnter:Connect(function() -- Line: 134
        -- upvalues: u9 (copy)
        GuiEnter(u9);
    end);
    u3[Name].MouseLeave = u9.MouseLeave:Connect(function() -- Line: 137
        -- upvalues: u9 (copy)
        GuiLeave(u9);
    end);
    u9.Parent = Playerlist;
end;

function removePlayerFromPlayerlist(p10)
    -- upvalues: u3 (copy)
    local v11 = u3[p10.Name];

    if v11 then
        for _, v in pairs(v11) do
            v:Disconnect();
        end;
    end;

    p10:Destroy();
end;

u1.PlayerlistVisible = true;

function u1.ShowPlayerlist() -- Line: 159
    -- upvalues: ServiceModule (copy), Playerlist (copy)
    ServiceModule:Tween(Playerlist, {
        Visible = true,
        Position = UDim2.new(1, -4, 0, 40)
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
end;

function u1.HidePlayerlist() -- Line: 163
    -- upvalues: ServiceModule (copy), Playerlist (copy)
    ServiceModule:Tween(Playerlist, {
        Visible = false,
        Position = UDim2.new(1, 208, 0, 40)
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
end;

function u1.HideTags(p12: table, p13: userdata) -- Line: 167
    -- upvalues: Playerlist (copy)
    local _ = p13.UserId;
    local Icons = Playerlist:WaitForChild(p13.Name).Icons;
    Icons.Owner.Visible = false;
    Icons.VIPOwner.Visible = false;
    Icons.Moderator.Visible = false;
end;

function u1.ShowTags(p14: table, p15: userdata) -- Line: 175
    -- upvalues: Playerlist (copy), ServiceModule (copy), Rank (copy)
    local UserId = p15.UserId;
    local Icons = Playerlist:WaitForChild(p15.Name).Icons;

    if UserId == 22718068 or UserId == 1786366691 then
        Icons.Owner.Visible = true;
    end;

    if UserId == ServiceModule.ServerSettings:GetAttribute("ServerOwner") then
        Icons.VIPOwner.Visible = true;
    end;

    if Rank:GetGroupRank(p15) >= 150 then
        Icons.Moderator.Visible = true;
    end;
end;

function u1.TogglePlayerlist() -- Line: 194
    -- upvalues: u1 (copy)
    u1.PlayerlistVisible = not u1.PlayerlistVisible;

    if u1.PlayerlistVisible == true then
        u1.ShowPlayerlist();

        return;
    end;

    u1.HidePlayerlist();
end;

function addPlayer(p16)
    -- upvalues: Playerlist (copy), LocalPlayer (copy)
    if not Playerlist:FindFirstChild(p16.Name) and p16 ~= LocalPlayer then
        addPlayerToPlayerlist(p16);
        resizePlayerlist();
    end;
end;

function removePlayer(p17)
    -- upvalues: Playerlist (copy)
    if Playerlist:FindFirstChild(p17.Name) then
        removePlayerFromPlayerlist(Playerlist:FindFirstChild(p17.Name));
        resizePlayerlist();
    end;
end;

function refreshPlayerlist()
    -- upvalues: Playerlist (copy), Players (copy)
    for _, v in next, Playerlist:GetChildren() do
        if v:IsA("Frame") then
            v:Destroy();
        end;
    end;

    task.wait(0.2);

    for _, v in next, Players:GetPlayers() do
        addPlayer(v);
    end;

    resizePlayerlist();
end;

refreshPlayerlist();
addPlayerToPlayerlist(LocalPlayer);
Players.PlayerAdded:Connect(addPlayer);
Players.PlayerRemoving:Connect(removePlayer);

if game:GetService("UserInputService").TouchEnabled then
    u1.HidePlayerlist();
end;

return u1;