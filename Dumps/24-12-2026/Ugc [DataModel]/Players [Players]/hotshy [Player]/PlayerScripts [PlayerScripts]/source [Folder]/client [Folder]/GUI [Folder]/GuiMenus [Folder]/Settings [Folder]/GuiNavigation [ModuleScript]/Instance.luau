-- Decompiled with Potassium's decompiler.

game:GetService("GuiService");
require(script:FindFirstAncestor("client").Communication);
local u1 = {
    Gui = game:GetService("Players").LocalPlayer.PlayerGui:WaitForChild("MainGui").Menus.Settings
};
u1.Sections = u1.Gui.Sections;
u1.Menus = u1.Gui.Menus;
u1.SettingSections = u1.Gui.Menus.Settings.Sections;
u1.SettingMenus = u1.Gui.Menus.Settings.List;
u1.SelectedColor = Color3.fromRGB(99, 99, 99);
u1.DeselectedColor = Color3.fromRGB(52, 52, 52);
u1.OpenedMenu = "Settings";
u1.OpenedSettings = "Video";

function u1.OpenSettings(p2: table, p3: string) -- Line: 19
    -- upvalues: u1 (copy)
    if u1.OpenedSettings ~= "" then
        u1.SettingMenus[u1.OpenedSettings].Visible = false;
        u1.SettingSections[u1.OpenedSettings].BackgroundColor3 = u1.DeselectedColor;
    end;

    u1.OpenedSettings = p3;
    u1.SettingMenus[p3].Visible = true;
    u1.SettingSections[u1.OpenedSettings].BackgroundColor3 = u1.SelectedColor;
end;

function u1.OpenMenu(p4: table, p5: string) -- Line: 31
    -- upvalues: u1 (copy)
    if u1.OpenedMenu ~= "" then
        u1.Menus[u1.OpenedMenu].Visible = false;
        u1.Sections[u1.OpenedMenu].BackgroundColor3 = u1.DeselectedColor;
    end;

    u1.OpenedMenu = p5;
    u1.Menus[p5].Visible = true;
    u1.Sections[u1.OpenedMenu].BackgroundColor3 = u1.SelectedColor;
end;

for _, child in pairs(u1.Sections:GetChildren()) do
    if child:IsA("GuiButton") then
        child.Activated:Connect(function() -- Line: 45
            -- upvalues: u1 (copy), child (copy)
            u1:OpenMenu(child.Name);
        end);
    end;
end;

for _, child in pairs(u1.SettingSections:GetChildren()) do
    if child:IsA("GuiButton") then
        child.Activated:Connect(function() -- Line: 52
            -- upvalues: u1 (copy), child (copy)
            u1:OpenSettings(child.Name);
        end);
    end;
end;

return u1;