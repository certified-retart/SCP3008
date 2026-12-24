-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent.Parent.Parent.ServiceModule);
local RunService = game:GetService("RunService");
local PlayerStats = ServiceModule.MainGui:WaitForChild("PlayerStats");
local Random_new_ret = Random.new();

return {
    CreateMarker = function(p1: table, p2: userdata, p3: any, p4) -- Line: 8, Name: CreateMarker
        -- upvalues: ServiceModule (copy)
        local v5 = script.ChangeDisclaimer:Clone();
        v5.TextColor3 = p4;
        v5.Text = string.format("%+i", p3);
        v5.Position = UDim2.fromScale(0.8, 0.5);
        local math_random_ret = math.random(-50, -20);
        local math_random_ret2 = math.random(-5, 55);
        local math_random_ret3 = math.random(-5, 30);
        v5.Parent = p2;
        ServiceModule:Tween(v5, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }, 2.5, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut);
        ServiceModule:Tween(v5, {
            Position = UDim2.new(0.8, math_random_ret2, 0.5, math_random_ret),
            Rotation = math_random_ret3
        }, 2.5, Enum.EasingStyle.Circular, Enum.EasingDirection.Out);
        ServiceModule:AdvTween(v5, {
            TextColor3 = Color3.new(1, 1, 1)
        }, 0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 25, true, 0);
        game:GetService("Debris"):AddItem(v5, 2.5);
        game:GetService("Debris"):AddItem(v5, 2.5);
    end,

    SpawnHealParticle = function(p6, p7) -- Line: 32, Name: SpawnHealParticle
        -- upvalues: Random_new_ret (copy), PlayerStats (copy), ServiceModule (copy)
        local math_ceil_ret = math.ceil(p7);
        local math_min_ret = math.min(math_ceil_ret, 20);
        local coroutine_create_ret = coroutine.create(function() -- Line: 34
            -- upvalues: math_min_ret (copy), Random_new_ret (ref), PlayerStats (ref), ServiceModule (ref)
            for i = 1, math_min_ret do
                local coroutine_create_ret = coroutine.create(function() -- Line: 36
                    -- upvalues: Random_new_ret (ref), PlayerStats (ref), ServiceModule (ref)
                    local v8 = Random_new_ret:NextNumber(-70, -40);
                    local v9 = Random_new_ret:NextNumber();
                    local v10 = Random_new_ret:NextNumber(1, 2.5);
                    local v11 = Random_new_ret:NextNumber(1, 1.2);
                    local v12 = Random_new_ret:NextNumber(0.7, 0.9);
                    local v13 = script.HealLabel:Clone();
                    local Scale = v13.Scale;
                    v13.Position = UDim2.new(v9, 0, 0, 0);
                    v13.Parent = PlayerStats.Health;
                    ServiceModule:Tween(Scale, {
                        Scale = v11
                    }, v10 / 5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, true);
                    v13:TweenPosition(UDim2.new(v9, 0, 0, v8), Enum.EasingDirection.In, Enum.EasingStyle.Sine, v10, true);
                    task.wait(v10 / 5);
                    ServiceModule:Tween(Scale, {
                        Scale = v12
                    }, v10 / 5 * 4, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                    ServiceModule:Tween(v13, {
                        TextTransparency = 1,
                        TextStrokeTransparency = 1
                    }, v10 / 5 * 4, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                end);
                coroutine.resume(coroutine_create_ret);
                task.wait(Random_new_ret:NextNumber() / 8);
                local _ = i;
            end;
        end);
        coroutine.resume(coroutine_create_ret);
    end,

    SpawnBloodParticle = function(p14, p15) -- Line: 69, Name: SpawnBloodParticle
        -- upvalues: Random_new_ret (copy), PlayerStats (copy), RunService (copy)
        local math_ceil_ret = math.ceil(p15);
        local math_min_ret = math.min(math_ceil_ret, 50);
        local coroutine_create_ret = coroutine.create(function() -- Line: 71
            -- upvalues: math_min_ret (copy), Random_new_ret (ref), PlayerStats (ref), RunService (ref)
            for i = 1, math_min_ret do
                local coroutine_create_ret = coroutine.create(function() -- Line: 73
                    -- upvalues: Random_new_ret (ref), PlayerStats (ref), RunService (ref)
                    local v16 = Random_new_ret:NextNumber(3, 8);
                    local v17 = Random_new_ret:NextNumber(-2, 2);
                    local v18 = Random_new_ret:NextNumber(-15, 15);
                    local v19 = Random_new_ret:NextNumber(0, 0.6);
                    local v20 = Random_new_ret:NextNumber();
                    local v21 = Random_new_ret:NextNumber(6, 22);
                    local v22 = Random_new_ret:NextNumber(-3, 3);
                    local v23 = Random_new_ret:NextNumber(-3, 3);
                    local UDim2_fromOffset_ret = UDim2.fromOffset(v21 - v22, v21 - v23);
                    local v24 = script.BloodCube:Clone();
                    v24.ImageTransparency = v19;
                    v24.Position = UDim2.new(v20, 0, 0, 0);
                    v24.Size = UDim2_fromOffset_ret;
                    v24.Parent = PlayerStats.Health;

                    repeat
                        local v25 = RunService.Heartbeat:Wait() * 60;
                        v24.Position = v24.Position + UDim2.new(0, v17 * v25, 0, -v16 * v25);
                        v24.Rotation = v24.Rotation + v18;
                        v16 = v16 - 0.4;
                    until v16 < -70;

                    v24:Destroy();
                end);
                coroutine.resume(coroutine_create_ret);
                RunService.Heartbeat:Wait();
                local _ = i;
            end;
        end);
        coroutine.resume(coroutine_create_ret);
    end
};