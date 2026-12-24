-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local u2 = { "R", "G", "B" };
local u3 = { "H", "S", "V" };
local u4 = {
    storedColor = Color3.new(1, 1, 1),
    storedHue = 1
};

function ValidInput(p5: userdata)
    local v6;

    if p5.UserInputType == Enum.UserInputType.MouseButton1 or p5.UserInputType == Enum.UserInputType.Touch then
        v6 = p5.UserInputState == Enum.UserInputState.Begin;
    else
        v6 = false;
    end;

    return v6;
end;

function GetHueAngle(p7: number)
    return -p7 * 360;
end;

function u4.create(p8) -- Line: 19
    -- upvalues: u1 (copy), u4 (copy), Master (copy), u2 (copy), u3 (copy)
    if not u1:IsBusy() then
        local u9 = false;
        local u10 = false;
        local u11 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v12 = u11:FindFirstChildOfClass("Frame");
        local Content = v12:WaitForChild("Content");
        u11.Parent = u1.ExtraGui;
        u11.Enabled = true;
        v12.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v12, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u13 = {};
        local u14 = {};
        local ColorWheel = Content.ColorContent.ColorWheel;
        local ValueSelection = ColorWheel.ValueSelection;
        local RGB = Content.ColorContent.Pages.ContentArea.RGB;
        local HSV = Content.ColorContent.Pages.ContentArea.HSV;
        local u15 = "BrickColors";
        local Name = BrickColor.new(p8 or u4.storedColor).Name;
        local u16 = Content.ColorContent.Pages.ContentArea.BrickColors:FindFirstChild(Name);

        function u13.Continue(p17: boolean) -- Line: 48
            -- upvalues: u9 (ref), u11 (copy), u10 (ref)
            if not u9 then
                u11:SetAttribute("Continue", true);
                u9 = true;

                if p17 then
                    u10 = true;
                end;
            end;
        end;

        function u13.ChangePage(p18: string) -- Line: 59
            -- upvalues: Content (copy), u15 (ref)
            local v19 = Content.ColorContent.Pages.ContentArea[u15];
            local v20 = Content.ColorContent.Pages.ContentArea[p18];
            Content.ColorContent.Pages.Buttons[u15].Outline.Parent = Content.ColorContent.Pages.Buttons[p18];
            v19.Visible = false;
            v20.Visible = true;
            u15 = p18;
        end;

        function u13.UpdateBrickColor() -- Line: 69
            -- upvalues: u4 (ref), Content (copy), u16 (ref)
            local BrickColor_new_ret = BrickColor.new(u4.storedColor);
            local v21 = Content.ColorContent.Pages.ContentArea.BrickColors:FindFirstChild(BrickColor_new_ret.Name);

            if not v21 then
                print(BrickColor_new_ret.Name .. " does not exist");

                return;
            end;

            u16.UIStroke.Color = Color3.new();
            u16.UIStroke.Transparency = 0.5;
            u16.UIStroke.Thickness = 1;
            v21.UIStroke.Color = Color3.new(1, 1, 1);
            v21.UIStroke.Transparency = 0.35;
            v21.UIStroke.Thickness = 2;
            u16 = v21;
        end;

        function u13.UpdateColor(p22: boolean) -- Line: 79
            -- upvalues: u4 (ref), ColorWheel (copy), Content (copy), ValueSelection (copy), RGB (copy), HSV (copy), u13 (copy)
            local storedColor = u4.storedColor;
            local v23, v24, v25 = storedColor:ToHSV();
            local v26 = {
                H = v23,
                S = v24,
                V = v25
            };
            local Color3_fromHSV_ret = Color3.fromHSV(v26.H, 1, 1);
            local Color3_fromHSV_ret2 = Color3.fromHSV(u4.storedHue, 1, 1);
            local v27;

            if v26.V < 0.35 then
                v27 = Color3.new(1, 1, 1);
            else
                v27 = Color3.new();
            end;

            ColorWheel.ValueSelection.Marker.BackgroundColor3 = storedColor;
            ColorWheel.ValueSelection.Marker.UIStroke.Color = v27;
            Content.CurrentColor.BackgroundColor3 = storedColor;
            Content.CurrentColor.UIStroke.Color = v27;
            ColorWheel.HuePivot.Marker.BackgroundColor3 = Color3_fromHSV_ret2;
            ValueSelection.BackgroundColor3 = Color3_fromHSV_ret2;
            Content.Hex.Text = storedColor:ToHex();
            local v28 = {
                R = ColorSequence.new(Color3.new(0, storedColor.G, storedColor.B), Color3.new(1, storedColor.G, storedColor.B)),
                G = ColorSequence.new(Color3.new(storedColor.R, 0, storedColor.B), Color3.new(storedColor.R, 1, storedColor.B)),
                B = ColorSequence.new(Color3.new(storedColor.R, storedColor.G, 0), Color3.new(storedColor.R, storedColor.G, 1))
            };
            local v29 = {
                S = ColorSequence.new(Color3.new(v26.V, v26.V, v26.V), Color3.fromHSV(u4.storedHue, 1, v26.V)),
                V = ColorSequence.new(Color3.new(), Color3.fromHSV(u4.storedHue, 1, v26.V))
            };

            for i, v in v28 do
                RGB[i].ColorValue.Text = math.floor(storedColor[i] * 255);
                RGB[i].Slider.Gradient.Color = v;
                RGB[i].Slider.Marker.Position = UDim2.new(storedColor[i], 0, 1, -3);
            end;

            local v30 = v23 == 360 and 0 or v23;
            HSV.H.ColorValue.Text = math.round(v30 * 360);
            HSV.H.Slider.Marker.Position = UDim2.new(v30, 0, 1, -3);

            for i, v in v29 do
                HSV[i].ColorValue.Text = math.floor(v26[i] * 255);
                HSV[i].Slider.Gradient.Color = v;
                HSV[i].Slider.Marker.Position = UDim2.new(v26[i], 0, 1, -3);
            end;

            u13.UpdateBrickColor();

            if p22 then
                ColorWheel.HuePivot.Marker.BackgroundColor3 = Color3_fromHSV_ret;
                ValueSelection.BackgroundColor3 = Color3_fromHSV_ret;
                ColorWheel.HuePivot.Rotation = GetHueAngle(u4.storedHue);
                ValueSelection.Marker.Position = UDim2.fromScale(v26.S, 1 - v26.V);
            end;
        end;

        u13.UpdateColor(true);

        if p8 then
            local v31, _, _ = p8:ToHSV();
            u4.storedHue = v31;
            u4.storedColor = p8;
            Content.CurrentColor.PreviousColor.BackgroundColor3 = p8;
            u13.UpdateColor(true);
        end;

        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 153
            -- upvalues: u13 (copy)
            u13.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u13.Continue);
        Content.OK.MouseButton1Click:Connect(u13.Continue);

        for _, child in Content.ColorContent.Pages.Buttons:GetChildren() do
            if child:IsA("TextButton") then
                u14[child.Name .. "page"] = child.Activated:Connect(function() -- Line: 162
                    -- upvalues: u13 (copy), child (copy)
                    u13.ChangePage(child.Name);
                end);
            end;
        end;

        for _, child in Content.ColorContent.Pages.ContentArea.BrickColors:GetChildren() do
            if child:IsA("TextButton") then
                u14[child.Name .. "mousebutton1click"] = child.Activated:Connect(function() -- Line: 171
                    -- upvalues: child (copy), u4 (ref), u13 (copy)
                    local v32, v33, v34 = child.BackgroundColor3:ToHSV();
                    u4.storedColor = Color3.fromHSV(v32, v33, v34);
                    u4.storedHue = v32;
                    u13.UpdateColor(true);
                end);
            end;
        end;

        u14.resetcolor = Content.CurrentColor.PreviousColor.Activated:Connect(function() -- Line: 179
            -- upvalues: Content (copy), u4 (ref), u13 (copy)
            local v35, v36, v37 = Content.CurrentColor.PreviousColor.BackgroundColor3:ToHSV();
            u4.storedColor = Color3.fromHSV(v35, v36, v37);
            u4.storedHue = v35;
            u13.UpdateColor(true);
        end);
        u14.hex_focuslost = Content.Hex.FocusLost:Connect(function(p38) -- Line: 187
            -- upvalues: Content (copy), u4 (ref), u13 (copy)
            local success, result = pcall(function() -- Line: 188
                -- upvalues: Content (ref)
                return Color3.fromHex(Content.Hex.Text);
            end);

            if not success then
                return;
            end;

            local v39, _, _ = result:ToHSV();
            u4.storedColor = result;
            u4.storedHue = v39;
            u13.UpdateColor(true);
        end);
        u14.colorwheel_in = ColorWheel.InputBegan:Connect(function(p40: userdata) -- Line: 199
            -- upvalues: u1 (ref), u14 (copy), u9 (ref), ColorWheel (copy), u4 (ref), u13 (copy)
            if not ValidInput(p40) then
                return;
            end;

            u1:SetHoldDown(true);
            u14.colorwheel_heartbeat = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 203
                -- upvalues: u1 (ref), u9 (ref), u14 (ref), ColorWheel (ref), u4 (ref), u13 (ref)
                if u1:GetHoldDown() == false or u9 == true then
                    u14.colorwheel_heartbeat:Disconnect();

                    return;
                end;

                local v41 = Vector2.new(u1.Mouse.X, u1.Mouse.Y) - (ColorWheel.AbsolutePosition + ColorWheel.AbsoluteSize / 2);
                local math_atan2_ret = math.atan2(v41.X, v41.Y);
                local v42 = math.deg(math_atan2_ret) - 180;

                if v42 < 0 then
                    v42 = v42 + 360 or v42;
                end;

                ColorWheel.HuePivot.Rotation = -v42;
                local _, v43, v44 = u4.storedColor:ToHSV();
                local v45 = v42 / 360;
                u4.storedColor = Color3.fromHSV(v45, v43, v44);
                u4.storedHue = v45;
                u13.UpdateColor();
            end);
        end);
        u14.valueselection_in = ValueSelection.InputBegan:Connect(function(p46: userdata) -- Line: 221
            -- upvalues: u1 (ref), u14 (copy), u9 (ref), ValueSelection (copy), u4 (ref), u13 (copy)
            if not ValidInput(p46) then
                return;
            end;

            u1:SetHoldDown(true);
            u14.valueselection_heartbeat = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 225
                -- upvalues: u1 (ref), u9 (ref), u14 (ref), ValueSelection (ref), u4 (ref), u13 (ref)
                if u1:GetHoldDown() == false or u9 == true then
                    u14.valueselection_heartbeat:Disconnect();

                    return;
                end;

                local Y = u1.Mouse.Y;
                local AbsolutePosition = ValueSelection.AbsolutePosition;
                local AbsoluteSize = ValueSelection.AbsoluteSize;
                local math_clamp_ret = math.clamp(u1.Mouse.X - AbsolutePosition.X, 0, AbsoluteSize.X);
                local math_clamp_ret2 = math.clamp(Y - AbsolutePosition.Y, 0, AbsoluteSize.Y);
                ValueSelection.Marker.Position = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
                local v47 = math_clamp_ret / AbsoluteSize.X;
                local v48 = 1 - math_clamp_ret2 / AbsoluteSize.Y;
                local v49, _, _ = u4.storedColor:ToHSV();
                u4.storedColor = Color3.fromHSV(v49, v47, v48);
                u4.storedHue = v49;
                u13.UpdateColor(true);
            end);
        end);

        for _, v in u2 do
            local u50 = RGB[v];
            local Slider = u50.Slider;
            u14[("RGB_%s_focuslost"):format(v)] = u50.ColorValue.FocusLost:Connect(function(p51) -- Line: 252
                -- upvalues: u50 (copy), u4 (ref), v (copy), u13 (copy)
                local v52 = tonumber(u50.ColorValue.Text) or 255;
                local math_clamp_ret = math.clamp(v52, 0, 255);
                local math_round_ret = math.round(math_clamp_ret);
                local storedColor = u4.storedColor;
                u50.ColorValue.Text = math_round_ret;
                local v53;

                if v == "R" then
                    v53 = math_round_ret / 255;
                else
                    v53 = storedColor.R;
                end;

                local v54;

                if v == "G" then
                    v54 = math_round_ret / 255;
                else
                    v54 = storedColor.G;
                end;

                local v55;

                if v == "B" then
                    v55 = math_round_ret / 255;
                else
                    v55 = storedColor.B;
                end;

                u4.storedColor = Color3.new(v53, v54, v55);
                u13.UpdateColor(true);
            end);
            u14[("RGB_%s_in"):format(v)] = Slider.InputBegan:Connect(function(p56: userdata) -- Line: 265
                -- upvalues: u1 (ref), u14 (copy), v (copy), u9 (ref), Slider (copy), u4 (ref), u13 (copy)
                if not ValidInput(p56) then
                    return;
                end;

                u1:SetHoldDown(true);
                u14[("RGB_%s_heartbeat"):format(v)] = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 269
                    -- upvalues: u1 (ref), u9 (ref), u14 (ref), v (ref), Slider (ref), u4 (ref), u13 (ref)
                    if u1:GetHoldDown() == false or u9 == true then
                        u14[("RGB_%s_heartbeat"):format(v)]:Disconnect();

                        return;
                    end;

                    local v57 = math.clamp(u1.Mouse.X - Slider.AbsolutePosition.X, 0, Slider.AbsoluteSize.X) / Slider.AbsoluteSize.X;
                    local v58;

                    if v == "R" then
                        v58 = v57;
                    else
                        v58 = u4.storedColor.R;
                    end;

                    local v59;

                    if v == "G" then
                        v59 = v57;
                    else
                        v59 = u4.storedColor.G;
                    end;

                    if v ~= "B" then
                        v57 = u4.storedColor.B;
                    end;

                    local Color3_new_ret = Color3.new(v58, v59, v57);
                    local v60, _, _ = Color3_new_ret:ToHSV();
                    u4.storedColor = Color3_new_ret;
                    u4.storedHue = v60;
                    u13.UpdateColor(true);
                end);
            end);
        end;

        for _, v in u3 do
            local u61 = HSV[v];
            local Slider = u61.Slider;
            u14[("HSV_%s_focuslost"):format(v)] = u61.ColorValue.FocusLost:Connect(function(p62) -- Line: 297
                -- upvalues: u61 (copy), u4 (ref), v (copy), u13 (copy)
                local v63 = tonumber(u61.ColorValue.Text) or 255;
                local math_clamp_ret = math.clamp(v63, 0, 255);
                local math_round_ret = math.round(math_clamp_ret);
                local v64, v65, v66 = u4.storedColor:ToHSV();
                u61.ColorValue.Text = math_round_ret;

                if v == "H" then
                    v64 = math_round_ret / 360;
                end;

                if v == "S" then
                    v65 = math_round_ret / 255;
                end;

                if v == "V" then
                    v66 = math_round_ret / 255;
                end;

                u4.storedColor = Color3.fromHSV(v64, v65, v66);
                u13.UpdateColor(true);
            end);
            u14[("HSV_%s_in"):format(v)] = Slider.InputBegan:Connect(function(p67: userdata) -- Line: 310
                -- upvalues: u1 (ref), u14 (copy), v (copy), u9 (ref), Slider (copy), u4 (ref), u13 (copy)
                if not ValidInput(p67) then
                    return;
                end;

                u1:SetHoldDown(true);
                u14[("HSV_%s_heartbeat"):format(v)] = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 314
                    -- upvalues: u1 (ref), u9 (ref), u14 (ref), v (ref), Slider (ref), u4 (ref), u13 (ref)
                    if u1:GetHoldDown() == false or u9 == true then
                        u14[("HSV_%s_heartbeat"):format(v)]:Disconnect();

                        return;
                    end;

                    local v68 = math.clamp(u1.Mouse.X - Slider.AbsolutePosition.X, 0, Slider.AbsoluteSize.X) / Slider.AbsoluteSize.X;
                    local v69, v70, v71 = u4.storedColor:ToHSV();
                    local v72;

                    if v == "H" then
                        v72 = v68;
                    else
                        v72 = v69;
                    end;

                    if v == "S" then
                        v70 = v68;
                    end;

                    if v == "V" then
                        v71 = v68;
                    end;

                    local Color3_fromHSV_ret = Color3.fromHSV(v72, v70, v71);

                    if v == "H" then
                        v69 = v68;
                    end;

                    u4.storedHue = v69;
                    u4.storedColor = Color3_fromHSV_ret;
                    u13.UpdateColor(true);
                end);
            end);
        end;

        u11:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v12, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v12:GetDescendants() do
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

        for _, v in pairs(u14) do
            v:Disconnect();
        end;

        for _, _ in pairs(u13) do

        end;

        local v73 = not u10 and {
            Color = Content.CurrentColor.BackgroundColor3
        };
        u11:Destroy();

        return v73;
    end;
end;

return u4;