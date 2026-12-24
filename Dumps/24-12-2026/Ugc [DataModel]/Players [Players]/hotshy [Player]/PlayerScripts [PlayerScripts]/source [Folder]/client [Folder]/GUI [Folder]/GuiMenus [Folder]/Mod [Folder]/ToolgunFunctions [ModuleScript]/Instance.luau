-- Decompiled with Potassium's decompiler.

local _ = Enum.UserInputType;
require(script:FindFirstAncestor("client").ServiceModule);
local Communication = require(script:FindFirstAncestor("client").Communication);
local v1 = {};
local LocalPlayer = game:GetService("Players").LocalPlayer;
LocalPlayer:WaitForChild("Permissions");

function v1.SendJob(p2: table, p3: string, p4: any, p5: table) -- Line: 13
    -- upvalues: Communication (copy), LocalPlayer (copy)
    if p3 == nil then
        Communication:CreateScreenMessage("No tool selected.", Color3.new(1, 1, 1), 0.3);

        return;
    end;

    if typeof(p5) ~= "table" then
        LocalPlayer:Kick("Invalid info");

        return;
    end;

    local v6 = script.Parent.Modules:FindFirstChild(p3);

    if not v6 then
        return;
    end;

    local v7 = require(v6);

    if not v7.InputFunctions[p4] then
        return;
    end;

    v7.InputFunctions[p4](p5);
end;

return v1;