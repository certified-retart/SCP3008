-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local ServiceModule = require(script_Parent.ServiceModule);
local PlayerInfoDetection = require(script_Parent.PlayerInfoDetection);
local WaypointsMenu = require(script_Parent.GUI.GuiMenus.Extras.WaypointsMenu);
local Date = require(game:GetService("ReplicatedStorage").Modules.Date);
local Remotes, u1 = ServiceModule:GetRemotes();
local Cursor = require(script_Parent.Cursor);
game:GetService("Lighting");
local DeathScreen = ServiceModule.PlayerGui.DeathScreen;
local Frame = DeathScreen.Frame;
local u2 = false;
local u3 = {};
local script_DeathMessages = require(script.DeathMessages);
local u4 = nil;
local u5 = nil;
local u6 = nil;
u3.DeathValues = {
    Reset = 1,
    FallDamage = 2,
    Employee = 3
};
u3.DeathReason = u3.DeathValues.Reset;
u3.FallDistance = 0;

function u3.SetFallDistance(p7, p8) -- Line: 32
    -- upvalues: u3 (copy)
    u3.FallDistance = p8 or 0;
end;

function u3.SetDeathReason(p9, p10) -- Line: 36
    -- upvalues: u3 (copy)
    local v11 = p10 or "Reset";

    if u3.DeathValues[v11] then
        u3.DeathReason = u3.DeathValues[v11];

        return;
    end;

    warn(string.format("%s is not an existing death reason", v11));
end;

function u3.ResetGui() -- Line: 45
    -- upvalues: u4 (ref), u5 (ref), u6 (ref), DeathScreen (copy), ServiceModule (copy), u2 (ref), Frame (copy)
    if u4 then
        u4:Disconnect();
        u4 = nil;
    end;

    if u5 then
        u5:Disconnect();
        u5 = nil;
    end;

    if u6 then
        u6:Disconnect();
        u6 = nil;
    end;

    if DeathScreen:FindFirstChild("BG") then
        DeathScreen.BG:Destroy();
    end;

    local u12 = script.BG:Clone();
    u12.Parent = DeathScreen;
    u12.RoundStats.Avatar.Image = ("rbxthumb://type=AvatarHeadShot&id=%i&w=100&h=100"):format(ServiceModule.LocalPlayer.UserId);
    ServiceModule.SoundService.Master.Soundtrack.LoadingScreen.DeathScreen.Volume = 1;
    u4 = u12.RoundStats.ResetButton.Activated:Connect(function() -- Line: 60
        -- upvalues: u2 (ref), ServiceModule (ref), Frame (ref), DeathScreen (ref)
        if u2 == true then
            return;
        end;

        u2 = true;
        task.spawn(function() -- Line: 64
            -- upvalues: ServiceModule (ref), Frame (ref), DeathScreen (ref)
            ServiceModule:Tween(Frame, {
                Visible = true,
                BackgroundTransparency = 0
            }, 0.3);
            ServiceModule:Tween(DeathScreen.DeathMusic, {
                Playing = false,
                Volume = 0
            }, 0.7);
            task.wait(1.2);
            ServiceModule:Tween(Frame, {
                Visible = false,
                BackgroundTransparency = 1
            }, 0.6);
        end);
        task.wait(0.3);
        ServiceModule.ReplicatedStorage.Remotes.Communication:FireServer("Respawn", {});
        task.delay(5, function() -- Line: 72
            -- upvalues: ServiceModule (ref), u2 (ref)
            if ServiceModule.Humanoid.Health <= 0 then
                u2 = false;
            end;
        end);
    end);
    u5 = u12.RoundStats.AvatarHover.MouseEnter:Connect(function() -- Line: 77
        -- upvalues: ServiceModule (ref), u12 (copy)
        ServiceModule:Tween(u12.RoundStats.RockAvatar, {
            Visible = true,
            ImageTransparency = 0
        }, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    end);
    u6 = u12.RoundStats.AvatarHover.MouseLeave:Connect(function() -- Line: 81
        -- upvalues: ServiceModule (ref), u12 (copy)
        ServiceModule:Tween(u12.RoundStats.RockAvatar, {
            Visible = false,
            ImageTransparency = 1
        }, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    end);
end;

function u3.PlayAnimation() -- Line: 88
    -- upvalues: WaypointsMenu (copy), ServiceModule (copy), PlayerInfoDetection (copy), DeathScreen (copy), Date (copy), u3 (copy), script_DeathMessages (copy), Cursor (copy)
    if WaypointsMenu.death_waypoint == true and (WaypointsMenu.create_death == true and ServiceModule.RootPart) then
        WaypointsMenu:CreateWaypoint({
            Name = "Last Death",
            Icon = "Skull",
            HidingDistance = false,
            HidingName = false,
            Color = Color3.fromRGB(233, 246, 255),
            Offset = Vector2.xAxis * 36
        });
    end;

    local Info = PlayerInfoDetection:GetInfo();
    local HighestValue = PlayerInfoDetection:GetHighestValue(Info.ItemData);
    local v13 = os.clock() - Info.AliveTime;
    DeathScreen.BG.RoundStats.NightsSurvived.Text = string.format("You survived %i night%s.", Info.NightsSurvived, Info.NightsSurvived == 1 and "" or "s");
    DeathScreen.BG.RoundStats.Info.HighestAltitude.Text = string.format("Highest altitude: %i studs", (math.ceil(Info.Altitude - 5.5)));
    DeathScreen.BG.RoundStats.Info.Distance.Text = string.format("Distance walked: %i studs", Info.Distance);
    DeathScreen.BG.RoundStats.Info.TimeAlive.Text = string.format("Time alive: %s", Date.GetTimeInWordFormat(v13));
    DeathScreen.BG.RoundStats.Info.FoodEaten.Text = string.format("Food eaten: %s", Info.FoodEaten);
    DeathScreen.BG.RoundStats.Info.FavoriteItem.Text = string.format("Favorite item: %s", HighestValue or "None");
    local BestFriend = Info.BestFriend;
    DeathScreen.BG.RoundStats.Info.BestFriend.Text = string.format("Best friend: %s", BestFriend == ServiceModule.LocalPlayer.Name and "Nobody but yourself :(" or BestFriend);
    DeathScreen.DeathMusic.Volume = 0.5;
    DeathScreen.DeathMusic:Play();
    task.wait();
    DeathScreen.DeathSound:Play();
    ServiceModule.SoundService.Master.Soundtrack.LoadingScreen.DeathScreen.Volume = 0;
    DeathScreen.BG.Visible = true;
    ServiceModule:Tween(DeathScreen.BG, {
        BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    }, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    task.wait(0.75);
    local Attribute = ServiceModule.LocalPlayer:GetAttribute("TimesDied");
    ServiceModule:Tween(DeathScreen.BG.Border, {
        ImageTransparency = 0
    }, 0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In);
    local v14 = u3.DeathReason == u3.DeathValues.FallDamage;
    DeathScreen.BG.RoundStats.Info._DeathReason.Visible = v14;

    if v14 then
        DeathScreen.BG.RoundStats.Info._DeathReason.Text = string.format("You fell %i studs to your death.\n%s", u3.FallDistance, script_DeathMessages.FallDamage[math.random(#script_DeathMessages.FallDamage)]);
    end;

    task.wait(1.25);
    DeathScreen.BG.Border.CountFrame.ActualCount.Text = Attribute - 1;
    DeathScreen.BG.Border.TextFrame.DeathText:TweenPosition(UDim2.fromScale(0.5, 0.9), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 1, true);
    DeathScreen.BG.Border.CountFrame.ActualCount:TweenPosition(UDim2.fromScale(0.5, 0.1), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 1, true);
    task.wait(1.25);
    DeathScreen.BG.Border.UIScale.Scale = 1.25;
    DeathScreen.BG.Border.CountFrame.ActualCount.Text = Attribute;
    DeathScreen.BG.Border.CountFrame.ActualCount.TextColor3 = Color3.new(0.8, 0.3, 0.3);
    ServiceModule:Tween(DeathScreen.BG.Border.UIScale, {
        Scale = 1
    }, 4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    ServiceModule:Tween(DeathScreen.BG.Border.CountFrame.ActualCount, {
        TextColor3 = Color3.new(1, 1, 1)
    }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    Cursor.UnlockCursor();
    task.wait(1.5);
    ServiceModule:Tween(DeathScreen.BG.Cover2, {
        Visible = true,
        BackgroundTransparency = 0
    }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    ServiceModule:Tween(DeathScreen.BG.Cover, {
        Visible = true,
        BackgroundTransparency = 0
    }, 1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    task.wait(1.8);
    DeathScreen.BG.RoundStats.Visible = true;
    DeathScreen.BG.RoundStats:TweenPosition(UDim2.fromScale(0.5, 0.5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 2, true);
    ServiceModule:Tween(DeathScreen.BG.Cover2, {
        Visible = false,
        BackgroundTransparency = 1
    }, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
end;

local u15 = ServiceModule.Humanoid.Died:Connect(u3.PlayAnimation);
u3.ResetGui();
ServiceModule.LocalPlayer.CharacterAdded:Connect(function(p16) -- Line: 168
    -- upvalues: u15 (ref), u3 (copy), u2 (ref), Remotes (ref), u1 (ref), ServiceModule (copy)
    if u15 then
        u15:Disconnect();
        u15 = nil;
    end;

    u3:SetDeathReason();
    u3:SetFallDistance();
    u2 = false;
    local Remotes2, v17 = ServiceModule:GetRemotes();
    Remotes = Remotes2;
    u1 = v17;
    u15 = p16:WaitForChild("Humanoid").Died:Connect(u3.PlayAnimation);
    u3.ResetGui();
end);

return u3;