-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local v2 = {};

function lerp(p3, p4, p5)
    return p3 * (1 - p5) + p4 * p5;
end;

function v2.create(p6) -- Line: 11
    -- upvalues: u1 (copy), Master (copy)
    if not u1:IsBusy() then
        local u7 = false;
        local u8 = false;
        local u9 = false;
        local u10 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v11 = u10:FindFirstChildOfClass("Frame");
        local Content = v11:WaitForChild("Content");
        local Tools = Content.Tools;
        u10.Parent = u1.ExtraGui;
        u10.Enabled = true;
        v11.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v11, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u12 = {};
        local v13 = {};

        function u12.Continue(p14: boolean) -- Line: 33
            -- upvalues: u8 (ref), u10 (copy), u9 (ref)
            if not u8 then
                u10:SetAttribute("Continue", true);
                u8 = true;

                if p14 then
                    u9 = true;
                end;
            end;
        end;

        function u12.PasswordUpdated() -- Line: 44
            -- upvalues: Tools (copy), u7 (ref)
            local Text = Tools.Password.StringInput.TextBox.Text;
            local v15 = #Text > 0;
            Tools.Password.StringInput.TextBox.TextTransparency = v15 and not u7 and 1 or 0;

            if v15 then
                v15 = not u7;
            end;

            Tools.Password.StringInput.DisplayPassword.Visible = v15;
            Tools.Password.StringInput.DisplayPassword.Text = string.rep("•", #Text);
        end;

        function u12.TogglePassword() -- Line: 54
            -- upvalues: u7 (ref), Tools (copy), u12 (copy)
            u7 = not u7;
            Tools.Password.StringInput.PassVisible.ImageRectOffset = u7 and Vector2.zero or Vector2.new(72, 0);
            u12.PasswordUpdated();
        end;

        v13.PasswordUpdated = Tools.Password.StringInput.TextBox:GetPropertyChangedSignal("Text"):Connect(u12.PasswordUpdated);
        v13.PasswordLost = Tools.Password.StringInput.TextBox.FocusLost:Connect(u12.PasswordUpdated);
        v13.ToggleVisible = Tools.Password.StringInput.PassVisible.Activated:Connect(u12.TogglePassword);

        if p6 then
            v11.Title.Text = p6.title;
        end;

        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 69
            -- upvalues: u12 (copy)
            u12.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u12.Continue);
        Content.OK.MouseButton1Click:Connect(u12.Continue);
        u10:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v11, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v11:GetDescendants() do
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

        local v16 = not u9 and {
            Name = Tools.NameBox.StringInput.TextBox.Text,
            Password = Tools.Password.StringInput.TextBox.Text
        };
        u10:Destroy();

        return v16;
    end;
end;

return v2;