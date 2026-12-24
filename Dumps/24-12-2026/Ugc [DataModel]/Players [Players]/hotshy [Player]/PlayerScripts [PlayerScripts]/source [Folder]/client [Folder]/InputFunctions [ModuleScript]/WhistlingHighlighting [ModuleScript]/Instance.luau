-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client"):FindFirstChild("ServiceModule"));
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local TweenInfo_new_ret = TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0);
local TweenInfo_new_ret2 = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 0);
local TweenInfo_new_ret3 = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0);
local TweenInfo_new_ret4 = TweenInfo.new(5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0);
local TweenInfo_new_ret5 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
local TweenInfo_new_ret6 = TweenInfo.new(5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false, 0);
local u16 = {
    Colors = {
        Enemy = Color3.fromRGB(255, 103, 105),
        Player = Color3.fromRGB(110, 132, 255)
    },

    CreatePlayerGui = function(p1: table, u2: table) -- Line: 22, Name: CreatePlayerGui
        -- upvalues: ServiceModule (copy), TweenService (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), RunService (copy), TweenInfo_new_ret4 (copy)
        local math_clamp_ret = math.clamp((ServiceModule.Camera.CFrame.Position - u2.Position).Magnitude / 500, 0.2, 0.8);
        local NameColor = ServiceModule:GetNameColor(u2.Player.Name);
        local u3 = script.WhistleAlert:Clone();
        u3.Name = ("%i_WhistleIcon"):format(u2.Player.UserId);
        u3.Icon.ImageTransparency = 1;
        u3.PlayerName.TextTransparency = 1;
        u3.PlayerName.UIStroke.Transparency = 1;
        u3.Icon.ImageColor3 = NameColor;
        u3.PlayerName.TextColor3 = NameColor;
        u3.PlayerName.Text = u2.Player.DisplayName;
        u3.Parent = ServiceModule.MainGui.WhistleViewport;
        task.defer(function() -- Line: 45
            -- upvalues: TweenService (ref), u3 (copy), TweenInfo_new_ret3 (ref), math_clamp_ret (copy), ServiceModule (ref), u2 (copy), NameColor (copy), TweenInfo_new_ret (ref), TweenInfo_new_ret2 (ref), RunService (ref), TweenInfo_new_ret4 (ref)
            local v4 = TweenService:Create(u3.Icon, TweenInfo_new_ret3, {
                ImageTransparency = math_clamp_ret
            });
            local v5 = TweenService:Create(u3.PlayerName, TweenInfo_new_ret3, {
                TextTransparency = math_clamp_ret
            });
            local v6 = TweenService:Create(u3.PlayerName.UIStroke, TweenInfo_new_ret3, {
                Transparency = 1 - math_clamp_ret / 3
            });
            v4:Play();
            v5:Play();
            v6:Play();
            local u7 = false;
            task.spawn(function() -- Line: 55
                -- upvalues: ServiceModule (ref), u2 (ref), NameColor (ref), TweenService (ref), TweenInfo_new_ret (ref), TweenInfo_new_ret2 (ref)
                local u8 = ServiceModule.ServerSettings.StorageFolder.EchoLocationPart:Clone();
                u8.CFrame = CFrame.new(u2.Position);
                u8.Name = string.format("%s_EchoLocation", u2.Player.Name);
                u8.Color = NameColor;
                u8.Transparency = 0.55;
                u8.Parent = ServiceModule.Camera;
                local v9 = TweenService:Create(u8, TweenInfo_new_ret, {
                    Size = Vector3.new(1024, 1024, 1024)
                });
                local v10 = TweenService:Create(u8, TweenInfo_new_ret2, {
                    Transparency = 1
                });
                v9:Play();
                v10:Play();
                v9.Completed:Once(function() -- Line: 70
                    -- upvalues: u8 (copy)
                    u8:Destroy();
                end);
            end);
            task.defer(function() -- Line: 76
                -- upvalues: RunService (ref), u7 (ref), ServiceModule (ref), u2 (ref), u3 (ref)
                while true do
                    RunService.RenderStepped:Wait();

                    if u7 == true then
                        break;
                    end;

                    local v11, v12 = ServiceModule.Camera:WorldToViewportPoint(u2.Position);
                    u3.Position = UDim2.fromOffset(v11.X, v11.Y);
                    u3.Visible = v12;

                    if u7 == true then
                        break;
                    end;
                end;
            end);
            task.wait(8);
            local v13 = TweenService:Create(u3.Icon, TweenInfo_new_ret4, {
                ImageTransparency = 1
            });
            local v14 = TweenService:Create(u3.PlayerName, TweenInfo_new_ret4, {
                TextTransparency = 1
            });
            local v15 = TweenService:Create(u3.PlayerName.UIStroke, TweenInfo_new_ret4, {
                Transparency = 1
            });
            v13:Play();
            v14:Play();
            v15:Play();
            v13.Completed:Once(function() -- Line: 93
                -- upvalues: u7 (ref), u3 (ref)
                u7 = true;
                u3:Destroy();
            end);
        end);
    end
};

function u16.ShowHighlightsDistance(p17: table, p18: table) -- Line: 101
    -- upvalues: ServiceModule (copy), u16 (copy), TweenService (copy), TweenInfo_new_ret5 (copy), TweenInfo_new_ret6 (copy)
    for _, v in p18 do
        local v19 = v:FindFirstChildOfClass("Humanoid");

        if v19 and v19.RootPart then
            local u20 = v19.Name == "Enemy" and "Enemy" or "Player";
            local _ = (v19.RootPart.Position - ServiceModule.Camera.CFrame.Position).Magnitude;
            local math_clamp_ret = math.clamp((ServiceModule.Camera.CFrame.Position - v19.RootPart.Position).Magnitude / 500, 0.7, 0.93);
            task.spawn(function() -- Line: 115
                -- upvalues: v (copy), u16 (ref), u20 (copy), ServiceModule (ref), TweenService (ref), TweenInfo_new_ret5 (ref), math_clamp_ret (copy), TweenInfo_new_ret6 (ref)
                local Highlight = Instance.new("Highlight");
                Highlight.OutlineTransparency = 1;
                Highlight.FillTransparency = 1;
                Highlight.Name = ("%s_WhistleHighlight"):format(v.Name);
                Highlight.FillColor = u16.Colors[u20];
                Highlight.Adornee = v;
                Highlight.Parent = ServiceModule.MainGui.WhistleViewport;
                TweenService:Create(Highlight, TweenInfo_new_ret5, {
                    FillTransparency = math_clamp_ret
                }):Play();
                task.wait(6);
                local v21 = TweenService:Create(Highlight, TweenInfo_new_ret6, {
                    FillTransparency = 1,
                    Enabled = false
                });
                v21:Play();
                v21.Completed:Once(function() -- Line: 130
                    -- upvalues: Highlight (copy)
                    Highlight:Destroy();
                end);
            end);
        end;
    end;
end;

return u16;