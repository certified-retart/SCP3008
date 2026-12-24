-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local u1 = script_Parent:FindFirstAncestor("Mod");
require(game:GetService("Players").LocalPlayer.PlayerScripts:WaitForChild("source").client.ServiceModule);
local u2 = nil;
local u3 = nil;

function LogMenuVisible(p4: userdata)
    -- upvalues: script_Parent (copy), u1 (copy)
    return script_Parent.Visible and u1.Visible;
end;

function LogAdded(p5: userdata)
    -- upvalues: u2 (ref)
    u2 = p5;
end;

function VisibilityChanged()
    -- upvalues: script_Parent (copy), u1 (copy), u3 (ref), u2 (ref)
    if not LogMenuVisible() then
        if script_Parent.Visible == true and u1.Visible == false then
            return;
        end;

        u3 = u2;

        if u2 ~= nil then
            script_Parent.LogScroll.UnreadMarker.Visible = true;
            script_Parent.LogScroll.UnreadMarker.LayoutOrder = u3.LayoutOrder;
        end;
    end;
end;

function UpdateLogFilter()
    -- upvalues: script_Parent (copy)
    local v6 = script_Parent.SearchBar.Text:lower();

    for _, child in pairs(script_Parent.LogScroll:GetChildren()) do
        if child:IsA("Frame") and child.Name ~= "UnreadMarker" then
            local v7 = string.format("%s %s", child.TextLabel.ContentText, child.Amount.Text):lower();
            child.Visible = string.find(v7, tostring(v6), 1, true) or #v6 <= 0;
        end;
    end;
end;

script_Parent.SearchBar.Changed:Connect(UpdateLogFilter);
script_Parent.LogScroll.ChildAdded:Connect(LogAdded);
script_Parent:GetPropertyChangedSignal("Visible"):Connect(VisibilityChanged);
u1:GetPropertyChangedSignal("Visible"):Connect(VisibilityChanged);