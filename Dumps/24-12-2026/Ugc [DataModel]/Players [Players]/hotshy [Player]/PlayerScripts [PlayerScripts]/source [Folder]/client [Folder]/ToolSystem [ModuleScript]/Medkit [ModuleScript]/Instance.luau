-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local Radial = require(game:GetService("ReplicatedStorage").Modules:WaitForChild("Radial"));
local TweenService = game:GetService("TweenService");
local script_HealValue = script.HealValue;
local Medkit = ServiceModule.PlayerGui.Crosshair.Main.Medkit;
local u1 = Radial.new("{\"version\":1,\"size\":67,\"count\":225,\"columns\":15,\"rows\":15,\"images\":[\"rbxassetid://10292660494\"]}", Medkit);
local u2 = TweenService:Create(script_HealValue, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 0), {
    Value = 1
});
local u3 = nil;

function OnFinish(p4)
    -- upvalues: u2 (copy), u3 (ref), Medkit (copy), script_HealValue (copy), ServiceModule (copy)
    if p4 ~= Enum.PlaybackState.Completed then
        return;
    end;

    u2:Cancel();
    u3:Disconnect();
    u3 = nil;
    Medkit.Visible = false;
    script_HealValue.Value = 0;
    local Remotes, _ = ServiceModule:GetRemotes();
    local v5, _ = Remotes:InvokeServer("Inventory_Consume", {
        Tool = "Medkit"
    });

    if not v5 then
        ServiceModule:CreateChatMessage("The server was unable to heal.");
    end;
end;

function HealValueChanged()
    -- upvalues: script_HealValue (copy), ServiceModule (copy), Medkit (copy), u1 (copy)
    local Value = script_HealValue.Value;
    local v6 = ServiceModule:lerp(0, 113, Value) / 360;
    local v7 = math.sin(Value * 30) / 2 + 0.5;
    Medkit.ImageColor3 = Color3.fromHSV(v6, v7 * 0.7411764705882353, 0.807843137254902);
    u1:UpdateLabel(Value);
end;

local v8 = {
    Start = function() -- Line: 41
        -- upvalues: ServiceModule (copy), u3 (ref), Medkit (copy), u2 (copy)
        if ServiceModule.Humanoid.Health > 99 then
            return;
        end;

        if not u3 then
            Medkit.Visible = true;
            u2:Play();
            u3 = u2.Completed:Connect(OnFinish);
        end;
    end,

    End = function() -- Line: 50
        -- upvalues: u3 (ref), u2 (copy), Medkit (copy), script_HealValue (copy)
        if u3 then
            u2:Cancel();
            u3:Disconnect();
            u3 = nil;
            Medkit.Visible = false;
            script_HealValue.Value = 0;
        end;
    end
};
script_HealValue.Changed:Connect(HealValueChanged);

return v8;