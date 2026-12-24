-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
local UDim2_fromOffset_ret = UDim2.fromOffset(-80, 0);
local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 13
    -- upvalues: u1 (copy), UserInputService (copy)
    local v2 = setmetatable({}, u1);
    v2.JumpButtonAdded = Instance.new("BindableEvent");
    v2.JumpButton = nil;
    v2.Holder = nil;
    v2.Gui = nil;

    if UserInputService.TouchEnabled then
        task.spawn(v2.Watch, v2);
    end;

    return v2;
end;

function u1.GetJumpButton(p3) -- Line: 25
    local Holder = p3.Holder;

    if Holder and Holder.Parent then
        return Holder;
    end;

    return nil;
end;

function u1.Watch(u4) -- Line: 30
    -- upvalues: PlayerGui (copy)
    local function onJumpButton(p5) -- Line: 31
        -- upvalues: u4 (copy)
        if p5.Name ~= "JumpButton" or p5 == u4.JumpButton then
            return;
        end;

        u4:SetupJumpButton(p5);
    end;

    local function onControlFrame(p6) -- Line: 35
        -- upvalues: onJumpButton (copy), u4 (copy)
        if p6.Name ~= "TouchControlFrame" then
            return;
        end;

        p6.ChildAdded:Connect(onJumpButton);
        local JumpButton = p6:FindFirstChild("JumpButton");

        if JumpButton and JumpButton.Name == "JumpButton" then
            if JumpButton == u4.JumpButton then
                return;
            end;

            u4:SetupJumpButton(JumpButton);
        end;
    end;

    PlayerGui.ChildAdded:Connect(function(p7) -- Line: 41, Name: onTouchGui
        -- upvalues: onControlFrame (copy), onJumpButton (copy), u4 (copy)
        if p7.Name ~= "TouchGui" then
            return;
        end;

        p7.ChildAdded:Connect(onControlFrame);
        local TouchControlFrame = p7:FindFirstChild("TouchControlFrame");

        if TouchControlFrame then
            if TouchControlFrame.Name ~= "TouchControlFrame" then
                return;
            end;

            TouchControlFrame.ChildAdded:Connect(onJumpButton);
            local JumpButton = TouchControlFrame:FindFirstChild("JumpButton");

            if JumpButton and JumpButton.Name == "JumpButton" then
                if JumpButton == u4.JumpButton then
                    return;
                end;

                u4:SetupJumpButton(JumpButton);
            end;
        end;
    end);
    local TouchGui = PlayerGui:FindFirstChild("TouchGui");

    if TouchGui then
        if TouchGui.Name ~= "TouchGui" then
            return;
        end;

        TouchGui.ChildAdded:Connect(onControlFrame);
        local TouchControlFrame = TouchGui:FindFirstChild("TouchControlFrame");

        if TouchControlFrame then
            if TouchControlFrame.Name ~= "TouchControlFrame" then
                return;
            end;

            TouchControlFrame.ChildAdded:Connect(onJumpButton);
            local JumpButton = TouchControlFrame:FindFirstChild("JumpButton");

            if JumpButton and JumpButton.Name == "JumpButton" then
                if JumpButton == u4.JumpButton then
                    return;
                end;

                u4:SetupJumpButton(JumpButton);
            end;
        end;
    end;
end;

function u1.SetupJumpButton(p8: table, u9: userdata) -- Line: 52
    -- upvalues: UDim2_fromOffset_ret (copy), PlayerGui (copy)
    local v10 = u9:FindFirstAncestorOfClass("ScreenGui");
    local u11 = false;

    local function keepNudged() -- Line: 56
        -- upvalues: u11 (ref), u9 (copy), UDim2_fromOffset_ret (ref)
        if u11 then
            return;
        end;

        u11 = true;
        local v12 = u9;
        v12.Position = v12.Position + UDim2_fromOffset_ret;
        u11 = false;
    end;

    if not u11 then
        u11 = true;
        u9.Position = u9.Position + UDim2_fromOffset_ret;
        u11 = false;
    end;

    u9:GetPropertyChangedSignal("Position"):Connect(keepNudged);
    local v13 = p8.Gui or Instance.new("ScreenGui");
    v13.Name = "MobileControls";
    v13.ResetOnSpawn = false;
    v13.IgnoreGuiInset = v10.IgnoreGuiInset;
    v13.ScreenInsets = v10.ScreenInsets;
    v13.DisplayOrder = v10.DisplayOrder + 1;
    v13.Parent = PlayerGui;
    p8.Gui = v13;

    if p8.Holder then
        p8.Holder:Destroy();
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Buttons";
    Frame.BackgroundTransparency = 1;

    for _, child in script.GUI:GetChildren() do
        child:Clone().Parent = Frame;
    end;

    Frame.Parent = v13;
    local MobileHold = PlayerGui:WaitForChild("MainGui"):WaitForChild("PickupGui").MobileHold;

    local function follow() -- Line: 85
        -- upvalues: u9 (copy), Frame (copy), MobileHold (copy)
        local AbsolutePosition = u9.AbsolutePosition;
        local AbsoluteSize = u9.AbsoluteSize;
        Frame.Position = UDim2.fromOffset(AbsolutePosition.X, AbsolutePosition.Y);
        Frame.Size = UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y);
        MobileHold.Size = UDim2.fromOffset(0, AbsoluteSize.Y);
    end;

    local AbsolutePosition = u9.AbsolutePosition;
    local AbsoluteSize = u9.AbsoluteSize;
    Frame.Position = UDim2.fromOffset(AbsolutePosition.X, AbsolutePosition.Y);
    Frame.Size = UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y);
    MobileHold.Size = UDim2.fromOffset(0, AbsoluteSize.Y);
    u9:GetPropertyChangedSignal("AbsolutePosition"):Connect(follow);
    u9:GetPropertyChangedSignal("AbsoluteSize"):Connect(follow);
    p8.Holder = Frame;
    p8.JumpButton = u9;
    p8.JumpButtonAdded:Fire();
end;

return u1.new();