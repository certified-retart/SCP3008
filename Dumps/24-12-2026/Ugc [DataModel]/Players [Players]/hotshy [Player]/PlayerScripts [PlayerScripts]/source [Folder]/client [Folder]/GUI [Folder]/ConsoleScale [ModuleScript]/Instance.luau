-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local v2 = {
    ConsoleScale = 1.5,

    IsOnConsole = function(p1) -- Line: 6, Name: IsOnConsole
        -- upvalues: GuiService (copy)
        return GuiService:IsTenFootInterface();
    end
};

if v2:IsOnConsole() then
    for _, descendant in ServiceModule.PlayerGui:GetDescendants() do
        if descendant.Name == "ConsoleScale" then
            descendant.Scale = v2.ConsoleScale;
        end;
    end;
end;

return v2;