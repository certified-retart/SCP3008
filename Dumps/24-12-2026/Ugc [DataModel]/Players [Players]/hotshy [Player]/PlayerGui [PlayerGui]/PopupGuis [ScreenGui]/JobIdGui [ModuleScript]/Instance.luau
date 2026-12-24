-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local v2 = {};
local TeleportService = game:GetService("TeleportService");

function v2.create() -- Line: 6
    -- upvalues: u1 (copy), TeleportService (copy), Master (copy)
    if not u1:IsBusy() then
        local u3 = false;
        local u4 = false;
        local u5 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v6 = u5:FindFirstChildOfClass("Frame");
        local Content = v6:WaitForChild("Content");
        local Tools = Content.Tools;
        u5.Parent = u1.ExtraGui;
        u5.Enabled = true;
        v6.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v6, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u7 = {};
        local v8 = {};

        function u7.Continue(p9: boolean) -- Line: 28
            -- upvalues: u3 (ref), u5 (copy), u4 (ref)
            if not u3 then
                u5:SetAttribute("Continue", true);
                u3 = true;

                if p9 then
                    u4 = true;
                end;
            end;
        end;

        function u7.PressJoin() -- Line: 39
            -- upvalues: Tools (copy), TeleportService (ref)
            local Text = Tools.NameBox.StringInput.TextBox.Text;

            if #Text ~= 36 then
                return;
            end;

            TeleportService:TeleportToPlaceInstance(game.PlaceId, Text, game.Players.LocalPlayer);
        end;

        v8.Join = Tools.JoinButton.Activated:Connect(u7.PressJoin);
        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 47
            -- upvalues: u7 (copy)
            u7.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u7.Continue);
        Content.OK.MouseButton1Click:Connect(u7.Continue);
        u5:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v6, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v6:GetDescendants() do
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

        for _, v in pairs(v8) do
            v:Disconnect();
        end;

        for _, _ in pairs(u7) do

        end;

        local v10 = not u4 and {
            Name = Tools.NameBox.StringInput.TextBox.Text,
            Password = Tools.Password.StringInput.TextBox.Text
        };
        u5:Destroy();

        return v10;
    end;
end;

return v2;