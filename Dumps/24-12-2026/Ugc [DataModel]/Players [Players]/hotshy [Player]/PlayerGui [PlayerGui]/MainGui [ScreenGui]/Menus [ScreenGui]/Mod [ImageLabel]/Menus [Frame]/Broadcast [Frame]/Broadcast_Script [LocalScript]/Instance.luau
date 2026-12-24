-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local ColorGui = require(script:FindFirstAncestor("PlayerGui"):WaitForChild("PopupGuis"):WaitForChild("ColorGui"));
local script_Parent = script.Parent;
local BroadcastPreview = script_Parent.BroadcastPreview;
local BroadcastBox = script_Parent.BroadcastBox;
local BroadcastApply = script_Parent.BroadcastApply;
local TextColor = script_Parent.TextColor;
BroadcastPreview.Author.Text = string.format("<b>%s</b> says:", game.Players.LocalPlayer.DisplayName);
TextColor.Input.MouseButton1Click:Connect(function() -- Line: 14
    -- upvalues: ColorGui (copy), TextColor (copy), BroadcastPreview (copy)
    local v1 = ColorGui.create(TextColor.Input.ColorBrick.BackgroundColor3);

    if not v1 then
        return;
    end;

    TextColor.Input.ColorBrick.BackgroundColor3 = v1.Color;
    BroadcastPreview.Message.TextColor3 = v1.Color;
end);

function UpdateText()
    -- upvalues: BroadcastPreview (copy), BroadcastBox (copy)
    BroadcastPreview.Message.Text = BroadcastBox.Text;
end;

BroadcastBox.Changed:Connect(UpdateText);
UpdateText();
local u2 = false;
BroadcastApply.MouseButton1Click:Connect(function() -- Line: 30
    -- upvalues: u2 (ref), Vip (copy), BroadcastBox (copy), TextColor (copy)
    if u2 == false then
        u2 = true;
        Vip:FireServer("Broadcast", {
            Message = BroadcastBox.Text,
            Color = TextColor.Input.ColorBrick.BackgroundColor3
        });
        task.wait(6);
        u2 = false;
    end;
end);