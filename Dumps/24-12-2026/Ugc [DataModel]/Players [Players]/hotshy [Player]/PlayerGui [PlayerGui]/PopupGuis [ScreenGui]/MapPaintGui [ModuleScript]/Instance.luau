-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local v2 = {};

function lerp(p3, p4, p5)
    return p3 * (1 - p5) + p4 * p5;
end;

function v2.create(p6) -- Line: 18
    -- upvalues: u1 (copy), Master (copy)
    if not u1:IsBusy() then
        local u7 = false;
        local u8 = false;
        local u9 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v10 = u9:FindFirstChildOfClass("ImageLabel");
        local Content = v10:WaitForChild("Content");
        u9.Parent = u1.ExtraGui;
        u9.Enabled = true;
        v10.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v10, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u12 = {
            Continue = function(p11: boolean) -- Line: 38, Name: Continue
                -- upvalues: u7 (ref), u9 (copy), u8 (ref)
                if not u7 then
                    u9:SetAttribute("Continue", true);
                    u7 = true;

                    if p11 then
                        u8 = true;
                    end;
                end;
            end,

            UpdateMap = function() -- Line: 49, Name: UpdateMap
            end
        };
        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 60
            -- upvalues: u12 (copy)
            u12.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u12.Continue);
        Content.OK.MouseButton1Click:Connect(u12.Continue);
        u9:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v10, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local v13 = {};

        for _, v in next, v10:GetDescendants() do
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

        u9:Destroy();

        return not u8 and {};
    end;
end;

return v2;