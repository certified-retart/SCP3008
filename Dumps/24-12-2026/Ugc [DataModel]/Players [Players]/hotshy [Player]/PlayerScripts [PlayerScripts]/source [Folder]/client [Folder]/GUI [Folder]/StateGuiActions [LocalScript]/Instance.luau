-- Decompiled with Potassium's decompiler.

local OnState = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("OnState");
local Random_new_ret = Random.new();
local Tween = require(game:GetService("ReplicatedStorage").Modules.Tween);
local Bear5Alert = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Bear5Alert");
local Bear5ColorCorrection = game:GetService("Lighting"):WaitForChild("Bear5ColorCorrection");
local u4 = {
    Bear5Event = function() -- Line: 9
        -- upvalues: Bear5Alert (copy), Random_new_ret (copy), Tween (copy), Bear5ColorCorrection (copy)
        Bear5Alert.BlackBackground.Visible = false;
        Bear5Alert.BlackBackground.ImageTransparency = 1;
        Bear5Alert.BlackBackground.ImageColor3 = Color3.new(1, 1, 1);
        task.wait(Random_new_ret:NextNumber(2, 6));
        Tween:Tween(Bear5Alert.BlackBackground, {
            Visible = true,
            ImageTransparency = 0.95
        }, 1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        Tween:Tween(Bear5ColorCorrection, {
            Saturation = -0.5,
            Contrast = 2,
            Brightness = 0.5,
            TintColor = Color3.fromRGB(125, 121, 255)
        }, 1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        Bear5Alert.Riser:Play();
        task.wait(1.2);
        Bear5ColorCorrection.TintColor = Color3.fromRGB(48, 255, 248);
        Bear5ColorCorrection.Brightness = 1;
        Bear5ColorCorrection.Contrast = 1;
        Bear5ColorCorrection.Saturation = 2;
        Tween:Tween(Bear5ColorCorrection, {
            Saturation = 0,
            Contrast = 0,
            Brightness = 0,
            TintColor = Color3.new(1, 1, 1)
        }, 5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        Bear5Alert.Sound:Play();
        Bear5Alert.warning.Visible = true;
        Bear5Alert.warning.TextTransparency = 0;
        Bear5Alert.warning.UIStroke.Transparency = 0;
        Bear5Alert.BlackBackground.Visible = false;
        Bear5Alert.Background.Visible = true;
        Bear5Alert.Background.UIScale.Scale = 0.9;
        Bear5Alert.Background.ImageTransparency = 0.35;
        Tween:Tween(Bear5Alert.Background, {
            ImageTransparency = 1,
            Visible = false
        }, 4, Enum.EasingStyle.Linear);
        Tween:Tween(Bear5Alert.Background.UIScale, {
            Scale = 3
        }, 4, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
        task.spawn(function() -- Line: 37
            -- upvalues: Random_new_ret (ref), Bear5Alert (ref)
            task.wait(Random_new_ret:NextNumber(1, 3));
            Bear5Alert.Intro:Play();
        end);

        for i = 1, 0, -0.0075 do
            task.wait();
            local v1 = {
                Random_new_ret:NextNumber(-20, 20) * i,
                Random_new_ret:NextNumber(-6, 6) * i,
                Random_new_ret:NextNumber(-20, 20) * i,
                Random_new_ret:NextNumber(-20, 20) * i,
                Random_new_ret:NextNumber(-30, 30) * i,
                Random_new_ret:NextNumber(-20, 20) * i
            };
            Bear5Alert.warning.Rotation = v1[1];
            Bear5Alert.Background.Rotation = v1[2];
            Bear5Alert.warning.Position = UDim2.new(0.5, v1[3], 0.7, v1[4]);
            Bear5Alert.Background.Position = UDim2.new(0.5, v1[5], 0.5, v1[6]);
            local _ = i;
        end;

        task.wait(1);
        Tween:Tween(Bear5Alert.warning.UIStroke, {
            Transparency = 1
        }, 4, Enum.EasingStyle.Linear);
        Tween:Tween(Bear5Alert.warning, {
            TextTransparency = 1,
            Visible = false
        }, 4, Enum.EasingStyle.Linear);
    end,

    Bear5PrimeEvent = function() -- Line: 66
        -- upvalues: Bear5Alert (copy), Random_new_ret (copy), Tween (copy), Bear5ColorCorrection (copy)
        Bear5Alert.Primed.Visible = false;
        Bear5Alert.BlackBackground.Visible = false;
        Bear5Alert.BlackBackground.ImageTransparency = 1;
        Bear5Alert.BlackBackground.ImageColor3 = Color3.new(1, 1, 1);
        task.wait(Random_new_ret:NextNumber(2, 6));
        Tween:Tween(Bear5Alert.BlackBackground, {
            Visible = true,
            ImageTransparency = 0.95
        }, 1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        Tween:Tween(Bear5ColorCorrection, {
            Saturation = -0.5,
            Contrast = 2,
            Brightness = 0.5,
            TintColor = Color3.fromRGB(172, 116, 255)
        }, 1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        Bear5Alert.Riser:Play();
        task.wait(1.2);
        Bear5ColorCorrection.TintColor = Color3.fromRGB(48, 255, 248);
        Bear5ColorCorrection.Brightness = 1;
        Bear5ColorCorrection.Contrast = 1;
        Bear5ColorCorrection.Saturation = 2;
        Bear5Alert.Sound:Play();
        Bear5Alert.warning.Visible = true;
        Bear5Alert.warning.TextTransparency = 0;
        Bear5Alert.warning.UIStroke.Transparency = 0;
        Bear5Alert.BlackBackground.Visible = false;
        Bear5Alert.Background.ImageColor3 = Color3.new(1, 1, 1);
        Bear5Alert.Background.Visible = true;
        Bear5Alert.Background.UIScale.Scale = 0.9;
        Bear5Alert.Background.ImageTransparency = 0.35;

        for i = 1, 0.7, -0.0075 do
            task.wait();
            local v2 = {
                Random_new_ret:NextNumber(-20, 20) * i,
                Random_new_ret:NextNumber(-6, 6) * i,
                Random_new_ret:NextNumber(-20, 20) * i,
                Random_new_ret:NextNumber(-20, 20) * i,
                Random_new_ret:NextNumber(-30, 30) * i,
                Random_new_ret:NextNumber(-20, 20) * i
            };
            Bear5Alert.warning.Rotation = v2[1];
            Bear5Alert.Background.Rotation = v2[2];
            Bear5Alert.warning.Position = UDim2.new(0.5, v2[3], 0.7, v2[4]);
            Bear5Alert.Background.Position = UDim2.new(0.5, v2[5], 0.5, v2[6]);
            local _ = i;
        end;

        Bear5Alert.Sound:Stop();
        Bear5Alert.warning.Visible = false;
        Bear5Alert.Background.Visible = false;
        Bear5Alert.BlackBackground.Visible = false;
        Bear5ColorCorrection.TintColor = Color3.fromRGB(0, 0, 0);
        Bear5ColorCorrection.Brightness = 0;
        Bear5ColorCorrection.Contrast = 0;
        Bear5ColorCorrection.Saturation = 0;
        task.wait(0.65);
        Bear5Alert.PrimeSound:Play();
        Bear5Alert.Background.Position = UDim2.fromScale(0.5, 0.5);
        Bear5Alert.Background.Size = UDim2.fromScale(1, 2);
        Bear5Alert.Background.ImageColor3 = Color3.new(1, 0, 0);
        Bear5Alert.Background.ImageTransparency = 0.4;
        Bear5ColorCorrection.TintColor = Color3.fromRGB(255, 0, 4);
        Bear5Alert.Background.Visible = true;
        Bear5Alert.Primed.Visible = true;
        Bear5Alert.Primed.ImageTransparency = 0;
        Tween:Tween(Bear5ColorCorrection, {
            TintColor = Color3.new(1, 1, 1)
        }, 7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        Tween:Tween(Bear5Alert.Primed, {
            Visible = false,
            ImageTransparency = 1
        }, 7.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        Tween:Tween(Bear5Alert.Background, {
            Visible = false,
            ImageTransparency = 1
        }, 4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        task.spawn(function() -- Line: 137
            -- upvalues: Bear5Alert (ref)
            for i = 0, 80 do
                task.wait(0.1);
                Bear5Alert.Primed.ImageRectOffset = Vector2.new(0, i % 5 * 90);
                local _ = i;
            end;
        end);
        Bear5Alert.PrimeBang:Play();

        for i = 1, 0, -0.0075 do
            task.wait();
            local v3 = {
                Random_new_ret:NextNumber(-45, 45) * i,
                Random_new_ret:NextNumber(-9, 9) * i,
                Random_new_ret:NextNumber(-60, 60) * i,
                Random_new_ret:NextNumber(-50, 50) * i,
                Random_new_ret:NextNumber(-30, 30) * i,
                Random_new_ret:NextNumber(-15, 15) * i
            };
            Bear5Alert.Primed.Rotation = v3[1];
            Bear5Alert.Background.Rotation = v3[2];
            Bear5Alert.Primed.Position = UDim2.new(0.5, v3[3], 0.7, v3[4]);
            Bear5Alert.Background.Position = UDim2.new(0.5, v3[5], 0.5, v3[6]);
            local _ = i;
        end;
    end
};

function onEvent(p5: string, ...)
    -- upvalues: u4 (copy)
    if u4[p5] then
        u4[p5](...);
    end;
end;

OnState.OnClientEvent:Connect(onEvent);