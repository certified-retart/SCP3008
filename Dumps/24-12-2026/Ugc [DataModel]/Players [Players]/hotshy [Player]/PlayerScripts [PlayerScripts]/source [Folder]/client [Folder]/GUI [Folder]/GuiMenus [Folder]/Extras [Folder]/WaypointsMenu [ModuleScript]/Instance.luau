-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage").Remotes.Vip;
local Waypoints = require(script.Parent.GuiNavigation).Gui.Menus.Waypoints;
local LocalPlayer = game:GetService("Players").LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local PopupGuis = PlayerGui:WaitForChild("PopupGuis");
local u1 = {
    waypoint_limit = 4,
    create_death = false,
    death_waypoint = false
};
local workspace_CurrentCamera = workspace.CurrentCamera;
local Settings = Waypoints.Settings;
local _ = Waypoints.CreateWaypoint;
local TopBar = Waypoints.WaypointList.TopBar;
local u2 = 0;
local u3 = 0;
local Waypoints2 = PlayerGui:WaitForChild("Waypoints");
local ColorGui = require(PopupGuis.ColorGui);
local WaypointIconGui = require(PopupGuis.WaypointIconGui);
local WaypointIcons = require(PopupGuis.WaypointIconGui.WaypointIcons);
local u4 = false;
local u5 = false;
local MarketplaceService = game:GetService("MarketplaceService");
local success, result = pcall(MarketplaceService.UserOwnsGamePassAsync, MarketplaceService, LocalPlayer.UserId, 6597737);

if success and result then
    u1.waypoint_limit = 8;
end;

local _, result2 = pcall(MarketplaceService.UserOwnsGamePassAsync, MarketplaceService, LocalPlayer.UserId, 17562709);
u1.death_waypoint = result2;
u1.create_death = result2;
Settings.CreateOnDeath.Visible = result2;

local function UpdateWaypointCount() -- Line: 45
    -- upvalues: TopBar (copy), u2 (ref), u1 (copy)
    TopBar.Counter.Text = string.format("%i/%i", u2, u1.waypoint_limit);
end;

function OnRankChange()
    -- upvalues: LocalPlayer (copy), Waypoints (copy)
    local Attribute = LocalPlayer.Permissions:GetAttribute("Teleport");

    for _, child in pairs(Waypoints.WaypointList.Content:GetChildren()) do
        if child:IsA("Frame") then
            child.Properties.Teleport.Visible = Attribute;
        end;
    end;
end;

function OpenWaypointColor()
    -- upvalues: ColorGui (copy), Settings (copy)
    local v6 = ColorGui.create(Settings.WaypointColor.Input.ColorBrick.BackgroundColor3);

    if not v6 then
        return;
    end;

    Settings.WaypointColor.Input.ColorBrick.BackgroundColor3 = v6.Color;
    Settings.WaypointIcon.Input.IconImage.ImageColor3 = v6.Color;
end;

function OpenWaypointColor_RightClick()
    -- upvalues: PlayerGui (copy)
    if math.random(3) == 1 then
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "ScreenGui";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.DisplayOrder = 1000000;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.AnchorPoint = Vector2.one * 0.5;
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Name = "ImageLabel";
        ImageLabel.Image = "rbxassetid://162228040";
        ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Parent = ScreenGui;
        local Sound = Instance.new("Sound");
        Sound.TimePosition = 0.05;
        Sound.Volume = 1;
        Sound.Name = "Sound";
        Sound.SoundId = "rbxassetid://8195739170";
        Sound.Parent = ScreenGui;
        ScreenGui.Parent = PlayerGui;
        Sound:Play();

        for i = 1, 25 do
            task.wait();
            local math_random_ret = math.random(-56, 56);
            local math_random_ret2 = math.random(-56, 56);
            ImageLabel.Size = UDim2.fromScale(1, 1) + UDim2.fromOffset(math_random_ret, math_random_ret2);
            ImageLabel.Position = UDim2.fromScale(0.5, 0.5) + UDim2.fromOffset(math_random_ret, math_random_ret2);
            local _ = i;
        end;

        ScreenGui:Destroy();
    end;

    OpenWaypointColor();
end;

function OpenWaypointIcon()
    -- upvalues: WaypointIconGui (copy), Settings (copy)
    local v7 = WaypointIconGui.create(Settings.WaypointColor.Input.ColorBrick.BackgroundColor3, Settings.WaypointIcon:GetAttribute("ChosenIcon"));

    if not v7 then
        return;
    end;

    Settings.WaypointIcon:SetAttribute("ChosenIcon", v7.Button);
    Settings.WaypointIcon.Input.IconImage.ImageRectOffset = v7.Offset;
end;

function ToggleHideName()
    -- upvalues: u4 (ref), Settings (copy)
    u4 = not u4;
    Settings.HideName.Input.ImageRectOffset = u4 and Vector2.new(50, 0) or Vector2.zero;
end;

function ToggleHideDistance()
    -- upvalues: u5 (ref), Settings (copy)
    u5 = not u5;
    Settings.HideDistance.Input.ImageRectOffset = u5 and Vector2.new(50, 0) or Vector2.zero;
end;

function ToggleCreateOnDeath()
    -- upvalues: u1 (copy), Settings (copy)
    u1.create_death = not u1.create_death;
    Settings.CreateOnDeath.Input.ImageRectOffset = u1.create_death and Vector2.new(50, 0) or Vector2.zero;
end;

function AddWaypointToList(u8)
    -- upvalues: u3 (ref), LocalPlayer (copy), Vip (copy), u2 (ref), TopBar (copy), u1 (copy), Waypoints (copy)
    local u9 = script.wp_info:Clone();
    u9.LayoutOrder = u3;
    u9.Name = u8.Name;
    u9.WaypointName.Text = u8.Name;
    u9.AttachedWaypoint.Value = u8.Instance;
    u9.Waypoint.ImageRectOffset = u8.Offset;
    u9.Waypoint.Outline.ImageRectOffset = u8.Offset;
    u9.Waypoint.ImageColor3 = u8.Color;
    u9.bgColor.BackgroundColor3 = u8.Color;
    u9.Properties.Teleport.Visible = LocalPlayer.Permissions:GetAttribute("Teleport");
    local Visible = u8.Instance.Visible;
    u9.Properties.Hidden.ImageRectOffset = Visible and Vector2.zero or Vector2.new(72, 0);
    local u10 = {
        Hidden = u9.Properties.Hidden.Activated:Connect(function() -- Line: 176
            -- upvalues: Visible (ref), u9 (copy), u8 (copy)
            Visible = not Visible;
            u9.Properties.Hidden.ImageRectOffset = Visible and Vector2.zero or Vector2.new(72, 0);
            u8.Instance:SetAttribute("Hide", not Visible);
        end),
        Teleport = u9.Properties.Teleport.Activated:Connect(function() -- Line: 183
            -- upvalues: LocalPlayer (ref), Vip (ref), u8 (copy)
            if LocalPlayer.Permissions:GetAttribute("Teleport") == true then
                Vip:FireServer("TeleportToVector3", {
                    Position = u8.Instance:GetAttribute("SetPosition")
                });

                return;
            end;

            LocalPlayer:Kick("Cannot teleport");
        end)
    };
    u10.Delete = u9.Properties.Delete.Activated:Connect(function() -- Line: 190
        -- upvalues: u8 (copy), u10 (copy), u9 (copy), u2 (ref), TopBar (ref), u1 (ref)
        u8.Instance:Destroy();

        for _, v in pairs(u10) do
            v:Disconnect();
        end;

        u9:Destroy();
        u2 = u2 - 1;
        TopBar.Counter.Text = string.format("%i/%i", u2, u1.waypoint_limit);
    end);
    u9.Parent = Waypoints.WaypointList.Content;
    TopBar.Counter.Text = string.format("%i/%i", u2, u1.waypoint_limit);
end;

function u1.CreateWaypoint(p11, p12) -- Line: 206
    -- upvalues: u2 (ref), u1 (copy), u3 (ref), WaypointIcons (copy), PlayerGui (copy)
    if u2 + 1 > u1.waypoint_limit then
        return;
    end;

    u2 = u2 + 1;
    u3 = u3 + 1;
    local v13 = script.Waypoint:Clone();
    p12.Name = p12.Name:sub(1, 199999);
    p12.Instance = v13;
    v13:SetAttribute("SetPosition", p12.Position or workspace.CurrentCamera.CFrame.Position - Vector3.new(0, 1, 0));
    v13.ImageRectOffset = WaypointIcons.Icons[p12.Icon];
    v13.ImageColor3 = p12.Color;
    v13.Outline.ImageRectOffset = WaypointIcons.Icons[p12.Icon];
    v13.Name = p12.Name;
    v13.WaypointName.Text = p12.Name;
    v13.Distance.Visible = not p12.HidingDistance;
    v13.WaypointName.Visible = not p12.HidingName;
    v13.Parent = PlayerGui.Waypoints;
    AddWaypointToList(p12);
end;

function RegisterWaypoint()
    -- upvalues: Settings (copy), WaypointIcons (copy), u5 (ref), u4 (ref), Waypoints2 (copy), u1 (copy)
    local Attribute = Settings.WaypointIcon:GetAttribute("ChosenIcon");
    local v14 = {
        Name = Settings.WaypointName.Input.TextBox.Text,
        Color = Settings.WaypointColor.Input.ColorBrick.BackgroundColor3,
        Icon = Attribute,
        Offset = WaypointIcons.Icons[Attribute],
        HidingDistance = u5,
        HidingName = u4
    };

    if #v14.Name <= 0 then
        v14.Name = string.format("Waypoint %i", #Waypoints2:GetChildren() + 1);
    end;

    u1:CreateWaypoint(v14);
end;

TopBar.Counter.Text = string.format("%i/%i", u2, u1.waypoint_limit);
game:GetService("RunService").Heartbeat:Connect(function() -- Line: 49, Name: FocusWaypointPos
    -- upvalues: Waypoints2 (copy), workspace_CurrentCamera (copy)
    for _, v in next, Waypoints2:GetChildren() do
        if v:IsA("ImageLabel") then
            local Attribute = v:GetAttribute("SetPosition");
            local v15, v16 = workspace_CurrentCamera:WorldToViewportPoint(Attribute);

            if v:GetAttribute("Hide") then
                v.Visible = false;
            else
                v.Visible = v16;
            end;

            v.Position = UDim2.fromOffset(v15.X, v15.Y);
            local v17 = v15.Z * -10;
            v.ZIndex = v17;
            v.Distance.ZIndex = v17;
            v.WaypointName.ZIndex = v17;
            v.Outline.ZIndex = v17 - 1;

            if workspace_CurrentCamera then
                local math_round_ret = math.round((Attribute - workspace_CurrentCamera.CFrame.Position).Magnitude);
                v.Distance.Text = math_round_ret;
            end;
        end;
    end;
end);
Settings.WaypointColor.Input.Activated:Connect(OpenWaypointColor);
Settings.WaypointColor.Input.MouseButton2Click:Connect(OpenWaypointColor_RightClick);
Settings.WaypointIcon.Input.Activated:Connect(OpenWaypointIcon);
Settings.HideName.Input.Activated:Connect(ToggleHideName);
Settings.HideDistance.Input.Activated:Connect(ToggleHideDistance);

if u1.death_waypoint then
    Settings.CreateOnDeath.Input.Activated:Connect(ToggleCreateOnDeath);
end;

Waypoints.CreateWaypoint.Activated:Connect(RegisterWaypoint);
LocalPlayer.Permissions:GetAttributeChangedSignal("Teleport"):Connect(OnRankChange);

return u1;