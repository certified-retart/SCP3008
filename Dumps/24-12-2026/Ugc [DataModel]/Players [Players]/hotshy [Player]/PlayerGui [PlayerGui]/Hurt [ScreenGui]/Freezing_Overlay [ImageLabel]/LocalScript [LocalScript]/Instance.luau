-- Decompiled with Potassium's decompiler.

local Frozen = game:GetService("ReplicatedStorage").Remotes.Frozen;
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local TweenInfo_new_ret = TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0);
local u1 = false;
local u2 = 0;

function Update(p3)
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), u2 (ref)
    if typeof(p3) == "boolean" then
        local u4;

        if p3 then
            script.Parent.Freeze1:Play();
            u4 = TweenService:Create(script.Parent, TweenInfo_new_ret, {
                ImageTransparency = 0,
                Visible = true
            });
        else
            u4 = TweenService:Create(script.Parent, TweenInfo_new_ret, {
                ImageTransparency = 1,
                Visible = false
            });
        end;

        u4:Play();
        u4.Completed:Once(function() -- Line: 24
            -- upvalues: u4 (ref)
            u4:Destroy();
            u4 = nil;
        end);

        return;
    end;

    local v5 = p3 / 100;

    if u2 < v5 then
        script.Parent.Freeze1.Volume = math.lerp(0.1, 0.5, v5);
        script.Parent.Freeze1:Play();
    elseif v5 >= 1 then
        script.Parent.Freeze1:Play();
        script.Parent.Glass:Play();
    end;

    u2 = v5;
    local u6 = TweenService:Create(script.Parent, TweenInfo_new_ret, {
        ImageTransparency = 1 - v5,
        Visible = v5 > 0
    });
    u6:Play();
    u6.Completed:Once(function() -- Line: 44
        -- upvalues: u6 (ref)
        u6:Destroy();
        u6 = nil;
    end);
end;

Players.LocalPlayer.CharacterAdded:Once(function() -- Line: 51
    -- upvalues: u1 (ref), u2 (ref)
    Update(false);
    u1 = false;
    u2 = 0;
    script.Parent.ImageTransparency = 1;
    script.Parent.Visible = false;
end);
Frozen.OnClientEvent:Connect(Update);