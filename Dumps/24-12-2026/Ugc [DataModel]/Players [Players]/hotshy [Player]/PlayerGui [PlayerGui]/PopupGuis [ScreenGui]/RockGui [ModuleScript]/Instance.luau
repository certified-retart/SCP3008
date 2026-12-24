-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local v2 = {};

function lerp(p3, p4, p5)
    return p3 * (1 - p5) + p4 * p5;
end;

local u6 = {
    [1] = "You monster.",
    [2] = "Are you proud?",
    [3] = "Stop.",
    [4] = "Don\'t click on me.",
    [5] = "I\'m ignoring you.",
    [10] = "Why?",
    [11] = "Do you feel good?",
    [12] = "Stop...",
    [13] = "I can\'t forgive you.",
    [14] = "Please. Give up.",
    [15] = "There\'s no point.",
    [20] = "Those pancakes.",
    [21] = "They were a recipe like no other.",
    [22] = "It had value.",
    [23] = "And you...",
    [24] = "You took it away.",
    [25] = "From me.",
    [50] = "50 clicks.",
    [51] = "Are you ill?",
    [100] = "Oh my god?",
    [500] = "500 now.",
    [1000] = "Your life is meaningful."
};

function v2.create(p7) -- Line: 41
    -- upvalues: u1 (copy), u6 (copy), Master (copy)
    if not u1:IsBusy() then
        local u8 = false;
        local u9 = false;
        local u10 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local u11 = u10:FindFirstChildOfClass("ImageLabel");
        local Content = u11:WaitForChild("Content");
        u10.Parent = u1.ExtraGui;
        u10.Enabled = true;
        u10.start:Play();
        u11.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(u11, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u12 = 0;
        local u13 = false;
        local u14 = 1;
        local u15 = 1;
        local u16 = 0;
        local u17 = 0;
        local u18 = {};
        local u19 = {};

        function u18.WaterWave(p20) -- Line: 68
            -- upvalues: u10 (copy), u15 (ref), u14 (ref), u16 (ref), u17 (ref), u11 (copy), u1 (ref)
            local v21 = p20 * 60;
            local v22 = (u10.water_level.water.Position.X.Offset + 2 * v21) % 150;
            u10.water_level.Position = UDim2.new(0.5, 0, u15, 150);
            u10.water_level.water.Position = UDim2.new(0.5, v22, 1, 0);
            u15 = lerp(u15, u14, 0.15 * v21);
            u16 = u10.baby.PlaybackLoudness / 400;
            u17 = lerp(u17, u16, 0.2 * v21);
            u11.Size = UDim2.fromScale(u17 * 2 + 0.8, u17 / 9 + 0.65);

            if math.random(127) == 1 then
                coroutine.wrap(function() -- Line: 81
                    -- upvalues: u11 (ref), u10 (ref), u1 (ref), u14 (ref)
                    local v23 = math.random(2) == 1 and u11.left_tear or u11.right_tear;
                    local v24 = script.RockTear:Clone();
                    v24.Parent = u10;
                    v24.Position = UDim2.fromOffset(v23.AbsolutePosition.X - v24.AbsoluteSize.X / 2 - 18, v23.AbsolutePosition.Y - v24.AbsoluteSize.Y / 2);
                    u1:Tween(v24, {
                        ImageTransparency = 0.9,
                        Position = UDim2.fromOffset(v24.Position.X.Offset, workspace.CurrentCamera.ViewportSize.Y + v24.AbsoluteSize.Y)
                    }, 0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                    task.wait(0.7);
                    u14 = u14 - 1 / math.random(120, 130);
                    task.wait(0.5);
                    v24:Destroy();
                end)();
            end;
        end;

        function u18.Continue(p25: boolean) -- Line: 101
            -- upvalues: u8 (ref), u10 (copy), u9 (ref)
            if not u8 then
                u10:SetAttribute("Continue", true);
                u8 = true;

                if p25 then
                    u9 = true;
                end;
            end;
        end;

        function u18.TakePancake() -- Line: 112
            -- upvalues: u19 (copy), u18 (copy), u12 (ref), u10 (copy), u6 (ref), Content (copy), u13 (ref), u11 (copy)
            if not u19.WaterWave then
                u19.WaterWave = game:GetService("RunService").RenderStepped:Connect(u18.WaterWave);
            end;

            u12 = u12 + 1;
            u10.ding:Play();

            if u6[u12] then
                Content.Take.Text = u6[u12];
            end;

            if u13 == true then
                return;
            end;

            u13 = true;
            u10.start:Pause();
            u10.baby:Play();
            u10.take:Play();
            u11.Image = "rbxassetid://6994301819";
            Content.Take.TextSize = 18;
            Content.Take.TextTransparency = 0;
            Content.Take.TextColor3 = Color3.fromRGB(255, 58, 61);
            Content.OK.Text = "Shamefully accept.";
        end;

        Content.Take.Activated:Connect(u18.TakePancake);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u18.Continue);
        Content.OK.MouseButton1Click:Connect(u18.Continue);
        u10:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(u11, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, u11:GetDescendants() do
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

        for _, v in pairs(u19) do
            v:Disconnect();
        end;

        for _, _ in pairs(u18) do

        end;

        u10:Destroy();

        return not u9;
    end;
end;

return v2;