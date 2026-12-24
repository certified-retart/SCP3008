-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local u2 = {
    storedNumbers = {
        min = 0,
        max = 1,
        value = 0,
        percent = 0
    }
};

function lerp(p3, p4, p5)
    return p3 * (1 - p5) + p4 * p5;
end;

function u2.round(p6, p7) -- Line: 16
    return string.format(string.format("%%.%if", p7), p6);
end;

local u8 = {
    name = "Slider Menu",
    min = 0,
    max = 1,
    precision = 1
};

function u2.create(p9: any, p10: number) -- Line: 39
    -- upvalues: u8 (copy), u1 (copy), u2 (copy), Master (copy)
    local u11 = p9 or u8;
    local v12 = p10 or 0;

    if not u1:IsBusy() then
        local u13 = false;
        local u14 = false;
        local u15 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v16 = u15:FindFirstChildOfClass("Frame");
        local Content = v16:WaitForChild("Content");
        u15.Parent = u1.ExtraGui;
        u15.Enabled = true;
        v16.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v16, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u17 = {};
        local u18 = {};

        function u17.Continue(p19: boolean) -- Line: 60
            -- upvalues: u13 (ref), u15 (copy), u14 (ref)
            if not u13 then
                u15:SetAttribute("Continue", true);
                u13 = true;

                if p19 then
                    u14 = true;
                end;
            end;
        end;

        function u17.UpdateNumber(p20: number?) -- Line: 71
            -- upvalues: Content (copy), u2 (ref), u11 (ref)
            local v21 = p20 or 0;
            Content.Slider.Min.Text = u2.storedNumbers.min;
            Content.Slider.Max.Text = u2.storedNumbers.max;
            u2.storedNumbers.percent = u2.storedNumbers.value / (u11.max + math.abs(u11.min));
            Content.InputBox.Text = u2.storedNumbers.value;
            Content.InputBox.Percent.Text = string.format("%s%%", u2.round(u2.storedNumbers.percent * 100, 1));
            Content.Slider.Fill:TweenSize(UDim2.fromScale(u2.storedNumbers.percent, 1), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, v21, true);
            Content.Slider.SliderIcon:TweenPosition(UDim2.new(u2.storedNumbers.percent, 0, 0, 4), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, v21, true);
        end;

        u17.UpdateNumber();

        if u11 then
            v16.Title.Text = u11.name or "Slider Menu";
            u2.storedNumbers.min = u11.min;
            u2.storedNumbers.max = u11.max;
            u2.storedNumbers.value = u2.round(v12, u11.precision);
            u2.storedNumbers.percent = u2.storedNumbers.value / (u11.max + math.abs(u11.min));
            u17.UpdateNumber();
        end;

        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 97
            -- upvalues: u17 (copy)
            u17.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u17.Continue);
        Content.OK.MouseButton1Click:Connect(u17.Continue);
        u18.FocusLost = Content.InputBox.FocusLost:Connect(function(p22) -- Line: 101
            -- upvalues: Content (copy), u2 (ref), u17 (copy)
            local v23 = tonumber(Content.InputBox.Text) or u2.storedNumbers.min;

            if v23 then
                u2.storedNumbers.value = math.clamp(v23, u2.storedNumbers.min, u2.storedNumbers.max);
                u17.UpdateNumber(0.75);
            end;
        end);
        u18.SliderDown = Content.Slider.SliderButton.MouseButton1Down:Connect(function() -- Line: 112
            -- upvalues: u1 (ref), u18 (copy), u13 (ref), Content (copy), u2 (ref), u11 (ref), u17 (copy)
            u1:SetHoldDown(true);
            u18.SliderDownHeartbeat = u1.RunService.Heartbeat:Connect(function() -- Line: 115
                -- upvalues: u1 (ref), u13 (ref), u18 (ref), Content (ref), u2 (ref), u11 (ref), u17 (ref)
                if u1:GetHoldDown() == false or u13 == true then
                    u18.SliderDownHeartbeat:Disconnect();

                    return;
                end;

                local AbsoluteSize = Content.Slider.AbsoluteSize;
                local v24 = math.clamp(u1.Mouse.X - Content.Slider.AbsolutePosition.X, 0, AbsoluteSize.X) / AbsoluteSize.X;
                local v25 = lerp(u2.storedNumbers.min, u2.storedNumbers.max, v24);
                u2.storedNumbers.value = u2.round(v25, u11.precision);
                u17.UpdateNumber(0.05);
            end);
        end);
        u15:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v16, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v16:GetDescendants() do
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

        for _, v in pairs(u18) do
            v:Disconnect();
        end;

        for _, _ in pairs(u17) do

        end;

        local v26 = not u14 and {
            Value = u2.storedNumbers.value,
            Percent = u2.storedNumbers.percent
        };
        u15:Destroy();

        return v26;
    end;
end;

return u2;