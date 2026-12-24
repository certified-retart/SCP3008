-- Decompiled with Potassium's decompiler.

local u1 = {};
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local HapticService = game:GetService("HapticService");
local ServiceModule = require(script.Parent.ServiceModule);
local Camera = require(script.Parent.Camera);
local Hurt = ServiceModule.PlayerGui:WaitForChild("Hurt");
local GuiCache = Hurt:WaitForChild("GuiCache");
local HitSaturation = game:GetService("Lighting").HitSaturation;

function u1.SetVibration(p2: table, u3: any, u4: number, u5: number, u6: number, u7: number) -- Line: 13
    -- upvalues: HapticService (copy), UserInputService (copy), TweenService (copy)
    if not (HapticService:IsMotorSupported(Enum.UserInputType.Gamepad1, u3) and UserInputService:GetLastInputType().Name:find("Gamepad")) then
        return;
    end;

    task.defer(function() -- Line: 15
        -- upvalues: TweenService (ref), u5 (copy), u4 (copy), u7 (copy), HapticService (ref), u3 (copy), u6 (copy)
        local NumberValue = Instance.new("NumberValue");
        local v8 = TweenService:Create(NumberValue, TweenInfo.new(u5), {
            Value = u4
        });
        local v9 = TweenService:Create(NumberValue, TweenInfo.new(u7), {
            Value = 0
        });
        local v11 = NumberValue.Changed:Connect(function(p10) -- Line: 21
            -- upvalues: HapticService (ref), u3 (ref)
            HapticService:SetMotor(Enum.UserInputType.Gamepad1, u3, p10);
        end);
        v8:Play();
        v8.Completed:Wait();
        task.wait(u6);
        v9:Play();
        v9.Completed:Wait();
        HapticService:SetMotor(Enum.UserInputType.Gamepad1, u3, 0);
        v11:Disconnect();
        NumberValue:Destroy();
    end);
end;

function u1.FallDamageShock(p12: table, p13: string, u14: number) -- Line: 39
    -- upvalues: Hurt (copy), GuiCache (copy), ServiceModule (copy), u1 (copy)
    if u14 ~= nil then
        if p13 then
            Hurt.FallSounds[p13]:Play();
        end;

        coroutine.wrap(function() -- Line: 44
            -- upvalues: Hurt (ref), GuiCache (ref), ServiceModule (ref), u14 (copy), u1 (ref)
            local v15 = Hurt.FallDamageEffects:Clone();
            local v16 = tick();
            v15.Name = "cache_" .. math.floor(v16);
            v15.Enabled = true;
            v15.Parent = GuiCache;
            v15.black.ImageTransparency = 0.1;
            v15.red.ImageTransparency = 0.6;
            v15.white.ImageTransparency = 0.04;
            ServiceModule:Tween(v15.black, {
                ImageTransparency = 1
            }, u14, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            ServiceModule:Tween(v15.red, {
                ImageTransparency = 1
            }, u14 * 1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            ServiceModule:Tween(v15.white, {
                ImageTransparency = 1
            }, u14 * 1.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            u1:SetVibration(Enum.VibrationMotor.Large, 1, 0.1, u14 / 2, 0.6);
            task.wait(u14 * 1.5);
            v15:Destroy();
        end)();
    end;
end;

function u1.HitShock(p17) -- Line: 68
    -- upvalues: Hurt (copy), GuiCache (copy), ServiceModule (copy), HitSaturation (copy), u1 (copy), Camera (copy)
    coroutine.wrap(function() -- Line: 69
        -- upvalues: Hurt (ref), GuiCache (ref), ServiceModule (ref), HitSaturation (ref), u1 (ref), Camera (ref)
        local v18 = Hurt.EmployeeDamageEffects:Clone();
        local v19 = tick();
        v18.Name = "cache_" .. math.floor(v19);
        v18.Enabled = true;
        v18.Parent = GuiCache;
        local math_random_ret = math.random();
        v18.Square.Visible = true;
        v18.Square.ImageTransparency = 0;
        v18.Square.Position = UDim2.fromScale(math_random_ret, 0.5);
        ServiceModule:Tween(v18.Square, {
            Visible = false,
            ImageTransparency = 1
        }, 0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        v18.BlackCircle.Visible = true;
        v18.BlackCircle.ImageTransparency = 0;
        v18.BlackCircle.Position = UDim2.fromScale(math_random_ret, 0.5);
        ServiceModule:Tween(v18.BlackCircle, {
            Visible = false,
            ImageTransparency = 1
        }, 4.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        HitSaturation.Saturation = -1.8;
        ServiceModule:Tween(HitSaturation, {
            Saturation = 0
        }, 1.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        u1:SetVibration(Enum.VibrationMotor.Large, 1, 0.1, 0, 0.7);
        local v20 = math.random(-80, 80) / 100;
        local math_rad_ret = math.rad(v20);
        Camera:ImpulseCameraRotation((Vector3.new(-0.0017453292519943296, math_rad_ret, 0.20943951023931956)));
        task.wait(5);
        v18:Destroy();
    end)();
end;

local u21 = false;

function u1.StomachGrowl(p22) -- Line: 103
    -- upvalues: u21 (ref), Hurt (copy), GuiCache (copy), u1 (copy)
    task.defer(function() -- Line: 104
        -- upvalues: u21 (ref), Hurt (ref), GuiCache (ref), u1 (ref)
        if u21 == true then
            return;
        end;

        u21 = true;
        local u23 = Hurt.GrowlEffect:Clone();
        local v24 = tick();
        u23.Name = "cache_" .. math.floor(v24);
        u23.Enabled = true;
        u23.Parent = GuiCache;
        local v25 = math.random(80, 110) / 100;
        local v26 = script.Growl:Clone();
        v26.PlaybackSpeed = v25;
        v26.Parent = u23;
        local v27 = game:GetService("TweenService"):Create(u23.Vignette, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true, 0), {
            BackgroundTransparency = 0.1,
            Visible = true,
            Size = UDim2.fromScale(1, 1)
        });
        u1:SetVibration(Enum.VibrationMotor.Small, 0.5, 1.5, 0, 1.5);
        v26:Play();
        v27:Play();
        v27.Completed:Once(function() -- Line: 131
            -- upvalues: u21 (ref), u23 (copy)
            u21 = false;
            u23:Destroy();
        end);
    end);
end;

return u1;