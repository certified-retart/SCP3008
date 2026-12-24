-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client"):FindFirstChild("ServiceModule"));
local TweenService = game:GetService("TweenService");
local HurtGui = ServiceModule.HurtGui;
local GuiCache = HurtGui.GuiCache;
local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0);

return {
    Effect = function(p1) -- Line: 11, Name: Effect
        -- upvalues: HurtGui (copy), GuiCache (copy), TweenService (copy), TweenInfo_new_ret (copy)
        script.Shove:Play();
        script.ShoveMisc:Play();
        task.spawn(function() -- Line: 15
            -- upvalues: HurtGui (ref), GuiCache (ref), TweenService (ref), TweenInfo_new_ret (ref)
            local u2 = HurtGui.ShoveEffects:Clone();
            local v3 = tick();
            u2.Name = "cache_" .. math.floor(v3);
            u2.Enabled = true;
            u2.Parent = GuiCache;
            u2.ShoveLines.Visible = true;
            u2.ShoveLines.ImageTransparency = 0.3;
            u2.ShoveLines.Size = UDim2.fromScale(1, 1);
            u2.Vignette.Visible = true;
            u2.Vignette.ImageTransparency = 0;
            u2.Vignette.Size = UDim2.fromScale(1, 1);
            local u4 = TweenService:Create(u2.ShoveLines, TweenInfo_new_ret, {
                Visible = false,
                ImageTransparency = 1,
                Size = UDim2.fromScale(2, 2)
            });
            local u5 = TweenService:Create(u2.Vignette, TweenInfo_new_ret, {
                Visible = false,
                ImageTransparency = 1,
                Size = UDim2.fromScale(1.5, 1.5)
            });
            u4:Play();
            u5:Play();
            u4.Completed:Once(function() -- Line: 34
                -- upvalues: u4 (copy), u5 (copy), u2 (copy)
                u4:Destroy();
                u5:Destroy();
                u2:Destroy();
            end);
        end);
    end
};