-- Decompiled with Potassium's decompiler.

local u1 = {
    Gui = game:GetService("Players").LocalPlayer.PlayerGui:WaitForChild("MainGui").Menus.Extras
};
u1.Sections = u1.Gui.Sections;
u1.Menus = u1.Gui.Menus;
u1.SelectedColor = Color3.fromRGB(99, 99, 99);
u1.DeselectedColor = Color3.fromRGB(52, 52, 52);
u1.OpenedMenu = "Tutorial";

function u1.OpenMenu(p2: table, p3: string) -- Line: 11
    -- upvalues: u1 (copy)
    if u1.OpenedMenu ~= "" then
        u1.Menus[u1.OpenedMenu].Visible = false;
        u1.Sections[u1.OpenedMenu].ImageTransparency = 0.5;
    end;

    u1.OpenedMenu = p3;
    u1.Menus[p3].Visible = true;
    u1.Sections[u1.OpenedMenu].ImageTransparency = 0;
end;

for _, child in pairs(u1.Sections:GetChildren()) do
    if child:IsA("GuiButton") and child.Name ~= "Mod" then
        child.Activated:Connect(function() -- Line: 25
            -- upvalues: u1 (copy), child (copy)
            u1:OpenMenu(child.Name);
        end);
    end;
end;

return u1;