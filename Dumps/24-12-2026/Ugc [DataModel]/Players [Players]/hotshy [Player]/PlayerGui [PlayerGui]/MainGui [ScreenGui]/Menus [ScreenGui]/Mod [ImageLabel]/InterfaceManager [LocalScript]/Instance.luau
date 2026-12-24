-- Decompiled with Potassium's decompiler.

local u1 = {};
local Permissions = game:GetService("Players").LocalPlayer:WaitForChild("Permissions");
local script_Parent = script.Parent;
local Menus = script_Parent:WaitForChild("Menus");
local StartMenu = script_Parent:WaitForChild("StartMenu");
local Buttons = StartMenu:WaitForChild("Buttons");
local Tooltip = StartMenu:WaitForChild("Tooltip");
local u2 = nil;
local u3 = {
    Employee = "The \"Employee Menu\" allows you to spawn any type and amount of employees. You can also delete them.",
    Kick = "The \"Kick Menu\" is simply to kick members from your server. You can choose to permanently keep them out or not.",
    Spawn = "The \"Spawn Menu\" is a menu for spawning in items! This includes various references to items and dynamic items, that lets you customize and color the items to whatever you wish.",
    Teleport = "The \"Teleport Menu\" is specifically for teleporting! You can bring players to you, or teleport to them. You can also offset their position.",
    Log = "The \"Log Menu\" logs all actions committed to the server through VIP commands.",
    Music = "The \"Music Menu\" allows you to change the volume and music that plays throughout the server.",
    PlayerSettings = "The \"Player Settings\" menu is for changing the properties of users. You can change player\'s health/energy, and toggle certain permissions - such as picking up objects or interacting.",
    Time = "The \"Time Menu\" is for changing the properties of cycle states. You can toggle if time progresses, and instantly change between day/night. You can also change specific night/days properties.",
    MapGeneration = "The \"Map Generation\" menu focuses on map generation. You can customize the properties of the map and generate your own map.",
    Rank = "The \"Rank Menu\" is specifically designed to change the ranks of other users. You can specify which menus they\'re allowed to access. You can only change the ranks of those below you.",
    Game = "The \"Game Menu\" allows you to change information that applies to the server, and information that applies to all players.",
    Broadcast = "The \"Broadcast Menu\" allows VIP server owners to share a personalized message throughout their server.",
    Debug = "A little tiny debug menu for uglyburger0 :)"
};

function ReturnHome()
    -- upvalues: Menus (copy), u2 (ref), StartMenu (copy)
    Menus.MenuName.Visible = false;
    Menus.BackButton.Visible = false;
    u2.Visible = false;
    u2 = nil;
    StartMenu.Visible = true;
end;

function SelectMenu(p4)
    -- upvalues: Menus (copy), u2 (ref), StartMenu (copy)
    local v5 = Menus:FindFirstChild(p4) or nil;

    if not v5 then
        warn("Page doesn\'t exist!");

        return;
    end;

    if u2 then
        u2.Visible = not p4;
    end;

    Menus.MenuName.Visible = true;
    Menus.BackButton.Visible = true;
    Menus.MenuName.Text = string.format("%s Menu", p4);
    StartMenu.Visible = false;
    v5.Visible = true;
    u2 = v5;
end;

function PermissionChanged(p6)
    -- upvalues: Permissions (copy), Buttons (copy), u2 (ref)
    local Attribute = Permissions:GetAttribute(p6);
    local v7 = Buttons:FindFirstChild(p6);

    if not p6 then
        warn("Mod menu not found!");

        return;
    end;

    if u2 and p6 == u2.Name then
        ReturnHome();
    end;

    v7.Visible = Attribute;
end;

function InitializePermissions()
    -- upvalues: Buttons (copy), Menus (copy), u1 (copy), u3 (copy), Tooltip (copy), Permissions (copy)
    for _, child in ipairs(Buttons:GetChildren()) do
        if not child:IsA("UILayout") then
            if not Menus:FindFirstChild(child.Name) then
                child.BackgroundTransparency = 0.8;
                child.TextTransparency = 0.86;
            end;

            u1.button = {};
            u1.button.Click = child.Activated:Connect(function() -- Line: 86
                -- upvalues: child (copy)
                SelectMenu(child.Name);
            end);
            u1.button.Hover = child.MouseEnter:Connect(function() -- Line: 89
                -- upvalues: u3 (ref), child (copy), Tooltip (ref)
                if u3[child.Name] then
                    Tooltip.info.Text = u3[child.Name];
                    Tooltip.title.Text = string.format("%s Menu", child.Name);

                    return;
                end;

                Tooltip.title.Text = "";
                Tooltip.info.Text = "";
            end);
        end;
    end;

    for i, _ in pairs(Permissions:GetAttributes()) do
        PermissionChanged(i);
    end;
end;

InitializePermissions();
Permissions.AttributeChanged:Connect(PermissionChanged);
Menus.BackButton.Activated:Connect(ReturnHome);