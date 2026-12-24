-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local StarterGui = game:GetService("StarterGui");
local Cursor = require(script:FindFirstAncestor("client").Cursor);
local _ = ServiceModule.PlayerGui;
local Menus = ServiceModule.MainGui.Menus;
local Menus2 = ServiceModule.MainGui.TopBar.Menus;
local u1 = {
    DeselectColor = Color3.new(1, 1, 1),
    SelectColor = Color3.fromRGB(94, 255, 202),
    OpenedMenu = "",
    LastOpenedMenu = "",
    Modules = {},
    Actions = {
        Open = {}
    }
};

function u1.IsRanked() -- Line: 23
    -- upvalues: ServiceModule (copy), Menus2 (copy), Menus (copy), u1 (copy)
    local v2 = false;

    for _, v in pairs(ServiceModule.LocalPlayer.Permissions:GetAttributes()) do
        if v == true then
            v2 = true;
            break;
        end;
    end;

    Menus2.Mod.Visible = v2;
    Menus.Extras.Sections.Mod.Visible = v2;

    if not v2 and u1.OpenedMenu == "Mod" then
        Menus.Mod.Visible = false;
        u1.OpenMenu(nil);
    end;

    return v2;
end;

u1.IsRanked();

function u1.GetButton(p3: string) -- Line: 43
    -- upvalues: Menus2 (copy)
    return Menus2:FindFirstChild(p3);
end;

function u1.OpenMenu(p4: string) -- Line: 47
    -- upvalues: ServiceModule (copy), u1 (copy), StarterGui (copy), Cursor (copy)
    if p4 == "Mod" and ServiceModule.LocalPlayer:GetAttribute("IngameRank") < 2 then
        return;
    end;

    local v5 = p4 or "";

    if u1.OpenedMenu == v5 then
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true);
        Cursor.LockCursor();
        u1.Modules[v5]:Close();
        u1.OpenedMenu = "";
        u1.GetButton(v5).ImageColor3 = u1.DeselectColor;

        return;
    end;

    if u1.OpenedMenu ~= "" then
        u1.Modules[u1.OpenedMenu]:Close();
        u1.GetButton(u1.OpenedMenu).ImageColor3 = u1.DeselectColor;
    end;

    if v5 ~= "Inventory" then
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
    end;

    Cursor.UnlockCursor();
    u1.Modules[v5]:Open();
    u1.OpenedMenu = v5;
    u1.GetButton(v5).ImageColor3 = u1.SelectColor;
end;

u1.ButtonConnections = {};
u1.CloseConnections = {};

for _, child in ipairs(Menus2:GetChildren()) do
    if child:IsA("ImageButton") and child.Name ~= "Console" then
        u1.ButtonConnections[child.Name] = child.Activated:Connect(function() -- Line: 79
            -- upvalues: u1 (copy), child (copy)
            u1.OpenMenu(child.Name);
        end);

        if Menus[child.Name]:FindFirstChild("Close") then
            u1.CloseConnections[child.Name] = Menus[child.Name].Close.Activated:Connect(function() -- Line: 84
                -- upvalues: u1 (copy), child (copy)
                u1.OpenMenu(child.Name);
            end);
        end;
    end;
end;

for _, child in ipairs(Menus:GetChildren()) do
    local v6 = require(script:FindFirstChild(child.Name));
    u1.Modules[child.Name] = v6;

    u1.Actions.Open[child.Name] = function() -- Line: 95
        -- upvalues: u1 (copy), child (copy)
        u1.OpenMenu(child.Name);
    end;
end;

Menus2.Console.Activated:Connect(function() -- Line: 100
    -- upvalues: StarterGui (copy)
    StarterGui:SetCore("DevConsoleVisible", not StarterGui:GetCore("DevConsoleVisible"));
end);
Menus.Extras.Sections.Mod.Activated:Connect(function() -- Line: 105
    -- upvalues: u1 (copy)
    u1.OpenMenu("Mod");
end);
u1.OpenMenu("Extras");
ServiceModule.LocalPlayer:WaitForChild("Permissions").AttributeChanged:Connect(u1.IsRanked);

return u1;