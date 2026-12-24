-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local UserInputService = game:GetService("UserInputService");
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
PlayerGui:WaitForChild("MainGui"):WaitForChild("PickupGui");
local Keybinds = require(script.Parent.GuiNavigation).Gui.Menus.Keybinds;
local PcKeybinds = PlayerGui:WaitForChild("PlayerInfo"):WaitForChild("PcKeybinds");
local Keybinds2 = require(script:FindFirstAncestor("GUI").Keybinds);

for i, v in pairs(PcKeybinds:GetAttributes()) do
    PcKeybinds.OriginalKeybinds:SetAttribute(i, v);
end;

function DisplaySaved()
    script.Parent.Saved.TextTransparency = 0;
end;

function UpdateSave()
end;

function countKeys(p1)
    local v2 = 0;

    for _, _ in pairs(p1) do
        v2 = v2 + 1;
    end;

    return v2;
end;

function GetOriginalKeybind(p3)
    -- upvalues: PcKeybinds (copy)
    return PcKeybinds.OriginalKeybinds:GetAttribute(p3);
end;

function ApplyAttributeToGui(p4, p5, p6)
    -- upvalues: PcKeybinds (copy)
    if p6 == "Unknown" then
        p6 = PcKeybinds:GetAttribute(p5);
    end;

    PcKeybinds:SetAttribute(p5, p6);
    p4:ReleaseFocus();
    p4.Text = p6;
end;

local v7 = 0;
local u8 = false;
local u9 = false;
local u10 = nil;

for i, v in pairs(PcKeybinds:GetAttributes()) do
    local u11 = script.ControlBit:Clone();
    u11.Name = i;
    u11.Control.Text = i;
    u11.Input.Text = v;
    u11.Parent = Keybinds.Content;
    v7 = v7 + 1;
    u11.Input.Focused:Connect(function() -- Line: 79
        -- upvalues: u8 (ref), u9 (ref), u10 (ref), i (copy), UserInputService (copy), u11 (copy)
        if not (u8 or u9) then
            u9 = true;
            u8 = true;
            u10 = i;
            wait();
            u8 = false;
            local v12 = UserInputService.InputBegan:Wait();
            ApplyAttributeToGui(u11.Input, i, v12.KeyCode.Name);
            u10 = nil;
            UpdateSave();
            wait(0.3);
            u9 = false;
        end;
    end);
    u11.Reset.Activated:Connect(function() -- Line: 97
        -- upvalues: u9 (ref), u11 (copy), i (copy)
        if not u9 then
            u9 = true;
            ApplyAttributeToGui(u11.Input, i, GetOriginalKeybind(i));
            UpdateSave();
            wait(0.3);
            u9 = false;
        end;
    end);
end;

Keybinds.Content.CanvasSize = UDim2.fromOffset(0, v7 * 28);

function LoadKeybinds(p13)
    -- upvalues: Keybinds (copy), Keybinds2 (copy)
    for i, v in pairs(p13) do
        if Keybinds.Content:FindFirstChild(i) then
            ApplyAttributeToGui(Keybinds.Content[i].Input, i, v);
        end;
    end;

    Keybinds2.UpdateKeybindGuis();
end;

function RandomizeKeybinds()
    -- upvalues: Keybinds2 (copy), PcKeybinds (copy), Keybinds (copy)
    local SetOfKeys = Keybinds2.GetSetOfKeys();

    for i, _ in pairs(PcKeybinds:GetAttributes()) do
        if Keybinds.Content:FindFirstChild(i) then
            local math_random_ret = math.random(#SetOfKeys);
            ApplyAttributeToGui(Keybinds.Content[i].Input, i, SetOfKeys[math_random_ret].Name);
            table.remove(SetOfKeys, math_random_ret);
        end;
    end;
end;

Keybinds.ResetAll.Activated:Connect(function() -- Line: 136
    -- upvalues: u9 (ref), PcKeybinds (copy), Keybinds (copy)
    task.wait();

    if not u9 then
        u9 = true;

        for i, v in pairs(PcKeybinds.OriginalKeybinds:GetAttributes()) do
            if Keybinds.Content:FindFirstChild(i) then
                ApplyAttributeToGui(Keybinds.Content[i].Input, i, v);
            end;
        end;

        UpdateSave();
        wait(0.3);
        u9 = false;
    end;
end);
Keybinds.Randomize.Activated:Connect(RandomizeKeybinds);
PcKeybinds.AttributeChanged:Connect(Keybinds2.UpdateKeybindGuis);

return {};