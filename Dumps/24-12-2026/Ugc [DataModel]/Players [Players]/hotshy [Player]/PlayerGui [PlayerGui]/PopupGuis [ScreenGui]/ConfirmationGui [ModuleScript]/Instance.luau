-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);

return {
    create = function(p2: string) -- Line: 5, Name: create
        -- upvalues: u1 (copy), Master (copy)
        if not u1:IsBusy() then
            local u3 = false;
            local u4 = false;
            local u5 = script:FindFirstChildOfClass("ScreenGui"):Clone();
            local v6 = u5:FindFirstChildOfClass("Frame");
            local Content = v6:WaitForChild("Content");
            u5.Parent = u1.ExtraGui;
            u5.Enabled = true;
            v6.Position = UDim2.new(0.5, 0, 0.5, 40);
            u1:Tween(v6, {
                Position = UDim2.new(0.5, 0, 0.5, 0)
            }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            local u8 = {
                Continue = function(p7: boolean) -- Line: 26, Name: Continue
                    -- upvalues: u3 (ref), u5 (copy), u4 (ref)
                    if not u3 then
                        u5:SetAttribute("Continue", true);
                        u3 = true;

                        if p7 then
                            u4 = true;
                        end;
                    end;
                end
            };
            Content.Message.Text = p2 or "Are you sure you\'d like to proceed?";
            Content.Cancel.MouseButton1Click:Connect(function() -- Line: 39
                -- upvalues: u8 (copy)
                u8.Continue(true);
            end);
            Master:GetAttributeChangedSignal("EnterToggle"):Connect(u8.Continue);
            Content.OK.MouseButton1Click:Connect(u8.Continue);
            u5:GetAttributeChangedSignal("Continue"):Wait();
            u1:Tween(v6, {
                Visible = false,
                BackgroundTransparency = 1,
                Position = UDim2.new(0.5, 0, 0.5, -35)
            }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            local v9 = {};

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

            for _, v in pairs(v9) do
                v:Disconnect();
            end;

            for _, _ in pairs(u8) do

            end;

            u5:Destroy();

            return not u4 and {
                Accepted = true
            };
        end;
    end
};