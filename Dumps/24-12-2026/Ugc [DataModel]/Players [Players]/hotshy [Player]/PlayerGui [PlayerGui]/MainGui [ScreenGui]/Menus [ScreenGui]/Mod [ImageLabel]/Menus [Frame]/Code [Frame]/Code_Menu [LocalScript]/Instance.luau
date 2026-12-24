-- Decompiled with Potassium's decompiler.

local PopupGuis = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PopupGuis");
local u1 = {};

function buttonClick(p2: userdata)
    -- upvalues: u1 (copy)
    local v3 = require(p2);

    if u1[p2.Name] then
        u1[p2.Name](v3);

        return;
    end;

    v3.create();
end;

for _, child in pairs(PopupGuis:GetChildren()) do
    if child:IsA("ModuleScript") and (child.Name ~= "Master" and child.Name ~= "PlayerList") then
        local v4 = script.TextButton:Clone();
        v4.Name = child.Name;
        v4.Text = child.Name;
        v4.Parent = script.Parent;
        v4.Activated:Connect(function() -- Line: 23
            -- upvalues: child (copy)
            buttonClick(child);
        end);
    end;
end;