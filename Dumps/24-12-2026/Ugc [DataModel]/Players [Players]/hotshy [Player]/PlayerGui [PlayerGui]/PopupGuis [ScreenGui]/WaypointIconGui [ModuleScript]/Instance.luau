-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local script_WaypointIcons = require(script.WaypointIcons);
local u2 = {};
local u3 = "Diamond";
u2.storedButton = "Diamond";

function u2.create(p4, p5: string) -- Line: 8
    -- upvalues: u1 (copy), script_WaypointIcons (copy), u3 (ref), u2 (copy), Master (copy)
    local v6 = p4 or Color3.new(1, 1, 1);

    if not u1:IsBusy() then
        local u7 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v8 = u7:FindFirstChildOfClass("Frame");
        local Content = v8:WaitForChild("Content");
        local u9 = false;
        local u10 = false;

        for i, v in pairs(script_WaypointIcons.Icons) do
            local v11 = script.PresetButton:Clone();
            v11.Name = i;
            v11.WaypointImage.ImageColor3 = v6;
            v11.WaypointImage.Image = script_WaypointIcons.SheetId;
            v11.WaypointImage.Outline.Image = script_WaypointIcons.SheetId;
            v11.WaypointImage.ImageRectOffset = v;
            v11.WaypointImage.Outline.ImageRectOffset = v;
            v11.Parent = Content.Buttons;
        end;

        u7.Parent = u1.ExtraGui;
        u7.Enabled = true;
        v8.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v8, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u12 = {};
        local v13 = {};

        function u12.Continue(p14: boolean) -- Line: 45
            -- upvalues: u9 (ref), u7 (copy), u10 (ref)
            if not u9 then
                u7:SetAttribute("Continue", true);
                u9 = true;

                if p14 then
                    u10 = true;
                end;
            end;
        end;

        function u12.UpdateButton(p15: boolean) -- Line: 56
            -- upvalues: Content (copy), u3 (ref), u2 (ref)
            Content.Buttons[u3].BackgroundColor3 = Color3.new();
            Content.Buttons[u2.storedButton].BackgroundColor3 = Color3.new(0.4, 0.4, 0.4);
            u3 = u2.storedButton;
        end;

        u12.UpdateButton();

        if p5 then
            u2.storedButton = p5;
            u12.UpdateButton();
        end;

        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 68
            -- upvalues: u12 (copy)
            u12.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u12.Continue);
        Content.OK.MouseButton1Click:Connect(u12.Continue);

        for _, child in ipairs(Content.Buttons:GetChildren()) do
            if child:IsA("TextButton") then
                v13[child.Name .. "mousebutton1click"] = child.Activated:Connect(function() -- Line: 77
                    -- upvalues: u2 (ref), child (copy), u12 (copy)
                    u2.storedButton = child.Name;
                    u12.UpdateButton();
                end);
            end;
        end;

        u7:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v8, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v8:GetDescendants() do
            if v:IsA("GuiBase") then
                u1:Tween(v, {
                    BackgroundTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            end;

            if v:IsA("ImageButton") or v:IsA("ImageLabel") then
                u1:Tween(v, {
                    ImageTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            end;

            if v:IsA("TextBox") or (v:IsA("TextButton") or v:IsA("TextLabel")) then
                u1:Tween(v, {
                    TextTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
                u1:Tween(v, {
                    TextStrokeTransparency = 1
                }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            end;
        end;

        task.wait(0.15);

        for _, v in pairs(v13) do
            v:Disconnect();
        end;

        for _, _ in pairs(u12) do

        end;

        local v16 = not u10 and {
            Button = u2.storedButton,
            Offset = script_WaypointIcons.Icons[u2.storedButton]
        };
        u7:Destroy();

        return v16;
    end;
end;

return u2;