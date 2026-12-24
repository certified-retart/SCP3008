-- Decompiled with Potassium's decompiler.

local MarketplaceService = game:GetService("MarketplaceService");
local RunService = game:GetService("RunService");
local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local u2 = {};
local script_Dictionary = require(script.Dictionary);

function u2.toMS(p3) -- Line: 11
    return string.format("%i:%02i", p3 / 60 % 60, p3 % 60);
end;

function u2.getThumbnail(p4) -- Line: 15
    return ("https://www.roblox.com/asset-thumbnail/image?assetId=ID&width=420&height=420&format=png"):gsub("ID", p4);
end;

function u2.getAssetInfo(u5) -- Line: 19
    -- upvalues: MarketplaceService (copy), u2 (copy)
    local success, result = pcall(function() -- Line: 20
        -- upvalues: MarketplaceService (ref), u5 (copy)
        return MarketplaceService:GetProductInfo(u5);
    end);

    if success then
        result.Thumbnail = u2.getThumbnail(u5);

        return result;
    end;
end;

function u2.create(p6) -- Line: 37
    -- upvalues: u1 (copy), script_Dictionary (copy), u2 (copy), RunService (copy), Master (copy)
    local v7 = p6 or {};

    if not u1:IsBusy() then
        local u8 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v9 = u8:FindFirstChildOfClass("Frame");
        local Content = v9:WaitForChild("Content");
        local AssetContent = Content:WaitForChild("AssetContent");
        local Thumbnail = AssetContent:WaitForChild("Thumbnail");
        u8.Parent = u1.ExtraGui;
        u8.Enabled = true;
        v9.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v9, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        v7.filtertype = v7.filtertype or Enum.RaycastFilterType.Exclude;
        v7.filter = v7.filter or {};
        v7.errormessage = v7.errormessage or "This is not compatible";
        local filtertype = v7.filtertype;
        local v10 = {};
        local u11 = true;
        local u12 = {};
        local u13 = {};
        local u14 = {};
        local u15 = false;
        local u16 = false;
        local v17 = {};

        for _, v in pairs(v7.filter) do
            v10[v] = script_Dictionary.number[v];
        end;

        local u18;

        if filtertype == Enum.RaycastFilterType.Exclude then
            u18 = {};

            for i, v in pairs(script_Dictionary.string) do
                u18[v] = i;
            end;

            for i, _ in pairs(v10) do
                u18[i] = nil;
            end;
        else
            u18 = v10;
        end;

        local u19 = nil;
        Content.AssetContent.Warning.Text = v7.errormessage;

        function u12.Continue(p20: boolean) -- Line: 101
            -- upvalues: u15 (ref), u16 (ref), u11 (ref), u8 (copy)
            if not u15 then
                if p20 then
                    u16 = true;
                elseif u11 == true then
                    return;
                end;

                u8:SetAttribute("Continue", true);
                u15 = true;
            end;
        end;

        function u12.ShowAssetInfo(p21: number) -- Line: 113
            -- upvalues: u19 (ref), u2 (ref), AssetContent (copy), Content (copy), Thumbnail (copy), script_Dictionary (ref), u13 (copy), u14 (copy), RunService (ref), u18 (ref), u11 (ref)
            local v22 = tonumber(p21);
            u19 = nil;
            local AssetInfo = u2.getAssetInfo(v22);

            if not AssetInfo then
                return;
            end;

            u19 = AssetInfo;
            local v23 = AssetContent.AudioElement:FindFirstChildOfClass("Sound");

            if v23 then
                v23:Destroy();
            end;

            AssetContent.Visible = false;
            Content.PreAssetMessage.Visible = true;
            Content.PreAssetMessage.Title.Text = "Loading asset...";
            Thumbnail.Image = AssetInfo.Thumbnail;
            Thumbnail.Title.Text = AssetInfo.Name;
            Thumbnail.Author.Text = string.format("by <b>%s</b>", AssetInfo.Creator.Name);
            Thumbnail.Description.Text = AssetInfo.Description;
            Thumbnail.Type.Text = script_Dictionary.number[AssetInfo.AssetTypeId] or "Null";
            local v24 = AssetInfo.AssetTypeId == script_Dictionary.string.Audio;

            if v24 then
                AssetContent.AudioElement.LengthBar.Size = UDim2.fromScale(0, 1);
                AssetContent.AudioElement.Play.ImageRectOffset = Vector2.new();
                AssetContent.AudioElement.StartLength.Text = "0:00";
                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://" .. v22;
                Sound.Name = "TemporarySound";
                Sound.Parent = AssetContent.AudioElement;
                local u25 = false;

                function u13.SoundHeartbeat() -- Line: 145
                    -- upvalues: Sound (copy), AssetContent (ref), u2 (ref)
                    AssetContent.AudioElement.LengthBar.Size = UDim2.fromScale(Sound.TimePosition / Sound.TimeLength, 1);
                    AssetContent.AudioElement.StartLength.Text = u2.toMS((math.round(Sound.TimePosition)));
                    AssetContent.AudioElement.EndLength.Text = u2.toMS((math.round(Sound.TimeLength)));
                end;

                function u13.ConnectHeart() -- Line: 152
                    -- upvalues: u25 (ref), u14 (ref), RunService (ref), u13 (ref)
                    if u25 then
                        return;
                    end;

                    u25 = true;
                    u14.Heartbeat = RunService.Stepped:Connect(u13.SoundHeartbeat);
                end;

                function u13.DisconnectHeart() -- Line: 158
                    -- upvalues: u25 (ref), u14 (ref)
                    if not u25 then
                        return;
                    end;

                    u25 = false;
                    u14.Heartbeat:Disconnect();
                end;

                Sound.Played:Connect(u13.ConnectHeart);
                Sound.Resumed:Connect(u13.ConnectHeart);
                Sound.Paused:Connect(u13.DisconnectHeart);
                Sound.Stopped:Connect(u13.DisconnectHeart);
                Sound.Ended:Connect(u13.DisconnectHeart);
                u14.restart = AssetContent.AudioElement.Restart.Activated:Connect(function() -- Line: 172
                    -- upvalues: Sound (copy), AssetContent (ref)
                    if Sound.IsPlaying then
                        Sound:Play();
                        AssetContent.AudioElement.Play.ImageRectOffset = Vector2.new(24);

                        return;
                    end;

                    Sound:Stop();
                    Sound.TimePosition = 0;
                    AssetContent.AudioElement.LengthBar.Size = UDim2.fromScale(0, 1);
                    AssetContent.AudioElement.Play.ImageRectOffset = Vector2.new();
                    AssetContent.AudioElement.StartLength.Text = "0:00";
                end);
                u14.toggle = AssetContent.AudioElement.Play.Activated:Connect(function() -- Line: 185
                    -- upvalues: Sound (copy), AssetContent (ref)
                    if Sound.IsPlaying then
                        Sound:Pause();
                        AssetContent.AudioElement.Play.ImageRectOffset = Vector2.new();

                        return;
                    end;

                    Sound:Resume();
                    AssetContent.AudioElement.Play.ImageRectOffset = Vector2.new(24);
                end);
                u14.soundEnd = Sound.Ended:Connect(function() -- Line: 195
                    -- upvalues: AssetContent (ref)
                    AssetContent.AudioElement.Play.ImageRectOffset = Vector2.new(48);
                    AssetContent.AudioElement.LengthBar.Size = UDim2.fromScale(1, 1);
                end);
                AssetContent.AudioElement.EndLength.Text = u2.toMS((math.round(Sound.TimeLength)));
            else
                for _, v in pairs(u14) do
                    v:Disconnect();
                end;

                for _, _ in pairs(u13) do

                end;
            end;

            AssetContent.AudioElement.Visible = v24;
            local v26 = u18[AssetInfo.AssetTypeId] == nil;
            AssetContent.Warning.Visible = v26;
            u11 = v26;
            Content.PreAssetMessage.Visible = false;
            AssetContent.Visible = true;
        end;

        function u12.AssetInput(p27) -- Line: 222
            -- upvalues: Content (copy), u12 (copy)
            local v28 = Content.IdInput.TextBox.Text:match("%d+");

            if not tonumber(v28) then
                return;
            end;

            u12.ShowAssetInfo(v28);
        end;

        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 228
            -- upvalues: u12 (copy)
            u12.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u12.Continue);
        Content.OK.MouseButton1Click:Connect(u12.Continue);
        Content.IdInput.TextBox.FocusLost:Connect(u12.AssetInput);
        Content.IdInput.TextBox.ReturnPressedFromOnScreenKeyboard:Connect(u12.AssetInput);
        u8:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v9, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v9:GetDescendants() do
            if v:IsA("GuiBase") then
                u1:Tween(v, {
                    BackgroundTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            end;

            if v:IsA("ImageButton") or v:IsA("ImageLabel") then
                u1:Tween(v, {
                    ImageTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            end;

            if v:IsA("TextBox") or (v:IsA("TextButton") or v:IsA("TextLabel")) then
                u1:Tween(v, {
                    TextTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
                u1:Tween(v, {
                    TextStrokeTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            end;
        end;

        task.wait(0.15);

        for _, v in pairs(v17) do
            v:Disconnect();
        end;

        for _, v in pairs(u14) do
            v:Disconnect();
        end;

        for _, _ in pairs(u12) do

        end;

        for _, _ in pairs(u13) do

        end;

        u8:Destroy();

        return not u16 and u19;
    end;
end;

return u2;