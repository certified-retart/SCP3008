-- Decompiled with Potassium's decompiler.

local Tutorial = require(script.Parent.GuiNavigation).Gui.Menus.Tutorial;
local Next = Tutorial.Next;
local Previous = Tutorial.Previous;
local Pages = Tutorial.Contents.Pages;
local u1 = #Pages:GetChildren();
local u2 = 1;
local u3 = { "Day Cycle", "Building", "Your Inventory", "Employees & Self Defense", "Top UI" };

function UpdatePage(p4: number)
    -- upvalues: Pages (copy), u2 (ref), Tutorial (copy), u3 (copy), Next (copy), u1 (copy), Previous (copy)
    Pages[u2].Visible = false;
    u2 = p4;
    Pages[p4].Visible = true;
    Tutorial.Contents.Title.Text = u3[p4];
    Next.Visible = p4 < u1;
    Previous.Visible = p4 > 1;
end;

function NextPage()
    -- upvalues: u1 (copy), u2 (ref)
    UpdatePage((math.min(u1, u2 + 1)));
end;

function PrevPage()
    -- upvalues: u2 (ref)
    UpdatePage((math.max(1, u2 - 1)));
end;

UpdatePage(u2);
Next.Activated:Connect(NextPage);
Previous.Activated:Connect(PrevPage);