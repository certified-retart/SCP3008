-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local u1 = {};
local u2 = {};
game:GetService("Players").LocalPlayer:WaitForChild("Permissions");
local ControlPanel = ServiceModule.MainGui.Menus.Mod.StartMenu.ToolgunMenu.ControlPanel;
local Menus = ControlPanel:WaitForChild("Menus");
local StartMenu = ControlPanel:WaitForChild("StartMenu");
local Buttons = StartMenu:WaitForChild("Buttons");
local Tooltip = StartMenu:WaitForChild("Tooltip");
local u3 = nil;
u1.SelectedMenu = nil;
local u4 = {
    Rope = "This tool allows you to create ropes attached to various objects. You can also adjust the ropes properties.",
    Weld = "This tool allows you to attach objects to each other. You can also turn them into 1 object.",
    Balloon = "This tool allows you to attach balloons to objects. They rise!",
    Teleport = "This tool will teleport you to the position you shoot.",
    Destroy = "This tool will destroy any objects/employees you face them at.",
    Duplicate = "This tool allows you to store (right click) and duplicate (left click) objects.",
    Anchor = "This tool allows you to choose whether you want to unanchor or anchor an object.",
    Force = "This tool allows you to apply a force in any specified direction/power.",
    Paint = "This tool allows you to paint ANY object in the game, with customizable color/material/transparency.",
    Size = "This tool lets you adjust the size of an object by a value of 25-200%."
};

function ReturnHome()
    -- upvalues: Menus (copy), u3 (ref), u1 (copy), StartMenu (copy)
    Menus.MenuName.Visible = false;
    Menus.BackButton.Visible = false;
    u3.Visible = false;
    u3 = nil;
    u1.SelectedMenu = nil;
    StartMenu.Visible = true;
end;

function SelectMenu(p5)
    -- upvalues: Menus (copy), u3 (ref), StartMenu (copy), u1 (copy)
    local v6 = Menus:FindFirstChild(p5) or nil;

    if not v6 then
        warn("Toolgun menu doesn\'t exist!");

        return;
    end;

    if u3 then
        u3.Visible = not p5;
    end;

    Menus.MenuName.Visible = true;
    Menus.BackButton.Visible = true;
    Menus.MenuName.Text = p5;
    StartMenu.Visible = false;
    v6.Visible = true;
    u3 = v6;
    u1.SelectedMenu = v6.Name;
end;

function InitializePermissions()
    -- upvalues: Buttons (copy), Menus (copy), u2 (copy), u4 (copy), Tooltip (copy)
    for _, child in ipairs(Buttons:GetChildren()) do
        if child:IsA("TextButton") then
            if not Menus:FindFirstChild(child.Name) then
                child.BackgroundTransparency = 0.8;
                child.TextTransparency = 0.86;
            end;

            u2.button = {};
            u2.button.Click = child.Activated:Connect(function() -- Line: 70
                -- upvalues: child (copy)
                SelectMenu(child.Name);
            end);
            u2.button.Hover = child.MouseEnter:Connect(function() -- Line: 73
                -- upvalues: u4 (ref), child (copy), Tooltip (ref)
                if u4[child.Name] then
                    Tooltip.info.Text = u4[child.Name];
                    Tooltip.title.Text = string.format("%s Menu", child.Name);

                    return;
                end;

                Tooltip.title.Text = "";
                Tooltip.info.Text = "";
            end);
        end;
    end;
end;

InitializePermissions();
Menus.BackButton.Activated:Connect(ReturnHome);

return u1;