-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local u2 = {
    storedText = ""
};
local u3 = {
    title = "Text Menu",
    readonly = false,
    fontsize = 14
};

function lerp(p4, p5, p6)
    return p4 * (1 - p6) + p5 * p6;
end;

function u2.create(p7: any, p8: string) -- Line: 16
    -- upvalues: u3 (copy), u1 (copy), u2 (copy), Master (copy)
    local v9 = p7 or u3;

    if not u1:IsBusy() then
        local u10 = false;
        local u11 = false;
        local u12 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v13 = u12:FindFirstChildOfClass("Frame");
        local Content = v13:WaitForChild("Content");
        local _ = v9.characterlimit;
        u12.Parent = u1.ExtraGui;
        u12.Enabled = true;
        v13.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v13, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u14 = {};
        local v15 = {};

        function u14.Continue(p16: boolean) -- Line: 38
            -- upvalues: u10 (ref), u12 (copy), u11 (ref)
            if not u10 then
                u12:SetAttribute("Continue", true);
                u10 = true;

                if p16 then
                    u11 = true;
                end;
            end;
        end;

        function u14.UpdateText() -- Line: 49
            -- upvalues: Content (copy), u2 (ref)
            Content.TextLabel.Text = u2.storedText;
        end;

        local characterlimit = v9.characterlimit;

        function u14.ShowCharacterLimit() -- Line: 56
            -- upvalues: Content (copy), characterlimit (copy)
            Content.TextLabel.CharacterLimit.Visible = characterlimit;
        end;

        function u14.TextUpdated() -- Line: 60
            -- upvalues: characterlimit (copy), Content (copy)
            if not characterlimit then
                return;
            end;

            Content.TextLabel.Text = string.sub(Content.TextLabel.Text, 1, characterlimit);
            local v17 = #Content.TextLabel.Text;
            Content.TextLabel.CharacterLimit.Text = string.format("%i/%i character%s", v17, characterlimit, v17 == 1 and "" or "s");
            Content.TextLabel.CharacterLimit.TextColor3 = Color3.fromHSV(0, 0.5714285714285714 * (v17 / characterlimit), 1);
        end;

        v15.TextChanged = Content.TextLabel.Changed:Connect(u14.TextUpdated);
        u14.ShowCharacterLimit();

        if v9 then
            v13.Title.Text = v9.title or "Text Menu";
            Content.TextLabel.MultiLine = v9.multiline ~= false;
            Content.TextLabel.TextSize = v9.fontsize or 14;
            Content.TextLabel.ReadOnly.Visible = v9.readonly;
            Content.TextLabel.TextEditable = not v9.readonly;

            if not v9.readonly or v9.readonly == false then
                Content.TextLabel:CaptureFocus();
            end;

            u2.storedText = p8 or "";
            u14.UpdateText();
        end;

        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 87
            -- upvalues: u14 (copy)
            u14.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u14.Continue);
        Content.OK.MouseButton1Click:Connect(u14.Continue);
        u12:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v13, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v13:GetDescendants() do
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

        for _, v in pairs(v15) do
            v:Disconnect();
        end;

        for _, _ in pairs(u14) do

        end;

        local v18 = not u11 and {
            Text = Content.TextLabel.Text
        };
        u12:Destroy();

        return v18;
    end;
end;

return u2;