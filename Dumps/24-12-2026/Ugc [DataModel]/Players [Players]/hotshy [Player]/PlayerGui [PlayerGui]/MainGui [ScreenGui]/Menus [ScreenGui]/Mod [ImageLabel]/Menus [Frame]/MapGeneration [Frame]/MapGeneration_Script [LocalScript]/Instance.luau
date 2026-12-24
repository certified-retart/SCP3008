-- Decompiled with Potassium's decompiler.

local script_Services = require(script.Services);
require(script.MapSettings);
require(script.SignEditor);
local u1 = "MapSettings";

function SelectMenu(p2)
    -- upvalues: script_Services (copy), u1 (ref)
    script_Services.tabs[u1].ImageTransparency = 0.6;
    script_Services.menus[u1].Visible = false;
    script_Services.tabs[p2].ImageTransparency = 0;
    script_Services.menus[p2].Visible = true;
    u1 = p2;
end;

for _, child in pairs(script_Services.tabs:GetChildren()) do
    if child:IsA("ImageButton") then
        child.MouseButton1Click:Connect(function() -- Line: 20
            -- upvalues: child (copy)
            SelectMenu(child.Name);
        end);
    end;
end;