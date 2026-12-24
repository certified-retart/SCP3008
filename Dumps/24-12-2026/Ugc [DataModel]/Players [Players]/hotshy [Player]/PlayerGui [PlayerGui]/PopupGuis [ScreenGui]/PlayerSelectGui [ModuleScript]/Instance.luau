-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local Players = game:GetService("Players");
local u1 = require(Master);
local u2 = {
    storedPlayers = {}
};

function u2.create(p3: table) -- Line: 7
    -- upvalues: u1 (copy), Players (copy), u2 (copy), Master (copy)
    if not u1:IsBusy() then
        local u4 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v5 = u4:FindFirstChildOfClass("Frame");
        local Content = v5:WaitForChild("Content");
        local u6 = false;
        local u7 = false;

        for _, v in pairs(Players:GetPlayers()) do
            local v8 = script.Player:Clone();
            v8.Name = v.Name;
            v8.Text = ("%s (@%s)"):format(v.DisplayName, v.Name);
            v8.Parent = Content.PlayerList;
        end;

        u4.Parent = u1.ExtraGui;
        u4.Enabled = true;
        v5.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v5, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u12 = {
            Continue = function(p9: boolean) -- Line: 36, Name: Continue
                -- upvalues: u6 (ref), u4 (copy), u7 (ref)
                if not u6 then
                    u4:SetAttribute("Continue", true);
                    u6 = true;

                    if p9 then
                        u7 = true;
                    end;
                end;
            end,

            SearchPlayer = function() -- Line: 47, Name: SearchPlayer
                -- upvalues: Content (copy)
                local v10 = Content.PlayerList["!Search"].Text:lower();

                for _, child in ipairs(Content.PlayerList:GetChildren()) do
                    if child:IsA("GuiObject") and child.Name ~= "!Search" then
                        child.Visible = child.Name:lower():find(v10, 1, true) ~= nil;
                    end;
                end;
            end,

            UpdatePlayers = function() -- Line: 55, Name: UpdatePlayers
                -- upvalues: Content (copy), u2 (ref)
                Content.SelectedPlayers.Text = string.format("<font transparency = \".5\">Players Selected (%i):</font> %s", #u2.storedPlayers, table.concat(u2.storedPlayers, "<font transparency = \".5\">,</font> "));

                for _, child in pairs(Content.PlayerList:GetChildren()) do
                    local table_find_ret = table.find(u2.storedPlayers, child.Name);

                    if child:IsA("TextButton") then
                        local v11;

                        if table_find_ret then
                            v11 = Color3.new(0.25, 0.25, 0.25);
                        else
                            v11 = Color3.new();
                        end;

                        child.BackgroundColor3 = v11;
                    end;
                end;
            end
        };
        u12.UpdatePlayers();
        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 65
            -- upvalues: u12 (copy)
            u12.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u12.Continue);
        Content.OK.MouseButton1Click:Connect(u12.Continue);
        local v13 = {};

        for _, child in ipairs(Content.PlayerList:GetChildren()) do
            if child:IsA("TextButton") then
                v13[child.Name] = child.Activated:Connect(function() -- Line: 74
                    -- upvalues: u2 (ref), child (copy), u12 (copy)
                    local table_find_ret = table.find(u2.storedPlayers, child.Name);

                    if table_find_ret then
                        table.remove(u2.storedPlayers, table_find_ret);
                    else
                        table.insert(u2.storedPlayers, child.Name);
                    end;

                    u12.UpdatePlayers();
                end);
            end;
        end;

        v13.Search = Content.PlayerList["!Search"]:GetPropertyChangedSignal("Text"):Connect(u12.SearchPlayer);
        u4:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v5, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v5:GetDescendants() do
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

        for _, v in pairs(v13) do
            v:Disconnect();
        end;

        for _, _ in pairs(u12) do

        end;

        local v14 = not u7 and {
            SelectedPlayers = u2.storedPlayers
        };
        u4:Destroy();

        return v14;
    end;
end;

return u2;