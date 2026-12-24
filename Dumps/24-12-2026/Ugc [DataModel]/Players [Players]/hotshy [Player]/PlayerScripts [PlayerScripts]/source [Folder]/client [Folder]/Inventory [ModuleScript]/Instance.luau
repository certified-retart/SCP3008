-- Decompiled with Potassium's decompiler.

local Item = require(game:GetService("ReplicatedStorage"):WaitForChild("Modules").Item);
local ServiceModule = require(script.Parent:WaitForChild("ServiceModule"));
local MobileService = require(script.Parent.MobileService);
local EmoteMenu = require(script.Parent.InputControl.EmoteMenu);
local Backpack = ServiceModule.LocalPlayer:WaitForChild("Backpack");
local Inventory = ServiceModule.TopBar.Menus.Inventory;
local Inventory2 = ServiceModule.MainGui.Menus.Inventory;
local MoreButtons = Inventory2.MoreButtons;
local UpperLine = Inventory2.UpperLine;
local Storage = UpperLine:WaitForChild("Storage");
local ItemStats = Inventory2.ItemStats;
local Surround = Inventory2.Surround;
local EmptyGui = Surround.EmptyGui;
local Content = Surround.Content;
local UDim2_fromOffset_ret = UDim2.fromOffset(320, 66);
local u1 = {
    Health = Vector2.zero,
    Energy = Vector2.xAxis * 18,
    Hunger = Vector2.xAxis * 18 * 2
};
local Communication = require(script.Parent.Communication);
local ToolSystem = require(script.Parent.ToolSystem);
local Building = require(script.Parent.Building);
local u2 = 0;
local u3 = {};
local u4 = {
    SelectedItem = nil,
    SelectedTool = nil
};

function u4.EquipTool(p5: table, p6: userdata) -- Line: 38
    -- upvalues: ServiceModule (copy), u4 (copy), ToolSystem (copy)
    ServiceModule.Humanoid:EquipTool(p6);
    u4.SelectedTool = p6;
    local v7 = ToolSystem.SelectionFunctions[p6.Name];

    if not v7 then
        return;
    end;

    if v7.Selected then
        v7.Selected(true);
    end;
end;

function u4.UnequipTools(p8) -- Line: 49
    -- upvalues: ServiceModule (copy), ToolSystem (copy)
    ServiceModule.Humanoid:UnequipTools();
    ToolSystem:ClearViewmodel();
end;

function u4.GetTool(p9: table, p10: string) -- Line: 54
    -- upvalues: ServiceModule (copy), Backpack (ref)
    local v11 = ServiceModule.Character:FindFirstChild(p10) or Backpack:FindFirstChild(p10);

    if v11 then
        if v11:IsA("Tool") then
            return v11;
        end;

        return nil;
    end;
end;

function u4.GetToolCount(p12) -- Line: 60
    -- upvalues: Backpack (ref), ServiceModule (copy)
    return 0 + #Backpack:GetChildren() + (ServiceModule.Character:FindFirstChildOfClass("Tool") and 1 or 0);
end;

function u4.HoldingTool(p13: table, p14: string) -- Line: 67
    -- upvalues: ServiceModule (copy)
    local v15 = ServiceModule.Character:FindFirstChildOfClass("Tool");

    if not v15 then
        return false;
    end;

    if v15.Name == p14 then
        return v15;
    end;
end;

function u4.HasItem(p16: table, p17: userdata) -- Line: 75
    -- upvalues: ServiceModule (copy), Backpack (ref)
    local Name = p17.Name;
    local v18 = ServiceModule.Character:FindFirstChildOfClass("Tool");

    if v18 and v18.Name == Name then
        return v18;
    end;

    if Backpack:FindFirstChild(Name) then
    end;
end;

function u4.GetItemCount(p19: table, p20: string) -- Line: 91
    -- upvalues: Backpack (ref), ServiceModule (copy)
    local v21 = 0;

    for _, child in pairs(Backpack:GetChildren()) do
        if child:IsA("Tool") and child.Name == p20 then
            v21 = v21 + 1;
        end;
    end;

    local v22 = ServiceModule.Character:FindFirstChildOfClass("Tool");

    if v22 and v22.Name == p20 then
        v21 = v21 + 1;
    end;

    return v21;
end;

function u4.ShowStats(p23: table, p24: boolean, p25: string) -- Line: 111
    -- upvalues: ItemStats (copy), UpperLine (copy), MoreButtons (copy), u4 (copy), Item (copy)
    ItemStats.Visible = p24;
    UpperLine.ItemName.Visible = p24;
    MoreButtons.Visible = p24;

    if not p24 then
        return;
    end;

    UpperLine.ItemName.Text = string.format("- \"%s\"", p25);
    MoreButtons.DropAll.Visible = u4:GetItemCount(p25) > 1;
    local v26 = Item.get(p25);

    if not v26 then
        ItemStats.Visible = false;

        return;
    end;

    local RegenStats = v26.Properties.RegenStats;
    MoreButtons.Consume.Visible = RegenStats ~= nil;

    if RegenStats then
        for _, child in ipairs(ItemStats:GetChildren()) do
            if not child:IsA("UILayout") then
                local v27 = RegenStats[child.Name];
                child.Visible = v27 ~= nil;
                child.Text = ((v27 or 0) < 0 and "<font color=\"#C84444\">%+i %s</font>" or "%+i %s"):format(v27 or 0, child.Name:lower());
            end;
        end;

        return;
    end;

    ItemStats.Visible = false;
end;

function u4.DeselectGui(p28) -- Line: 138
    -- upvalues: u4 (copy), Content (copy)
    if not u4.SelectedItem then
        return;
    end;

    local v29 = Content:FindFirstChild(u4.SelectedItem);

    if not v29 then
        return;
    end;

    v29.Border.ImageColor3 = Color3.fromRGB(44, 44, 44);
end;

function u4.SelectGui(p30: table, p31: string) -- Line: 145
    -- upvalues: u4 (copy), Content (copy)
    u4:DeselectGui();
    u4.SelectedItem = p31;
    local v32 = Content:FindFirstChild(u4.SelectedItem);

    if not v32 then
        return;
    end;

    v32.Border.ImageColor3 = Color3.fromRGB(200, 200, 200);
end;

function u4.AddItemGui(p33: table, u34: userdata) -- Line: 154
    -- upvalues: Content (copy), Item (copy), u1 (copy), ToolSystem (copy), u3 (copy), Building (copy), Communication (copy), u4 (copy), EmoteMenu (copy), ServiceModule (copy)
    local v35 = Content:FindFirstChild(u34.Name);

    if v35 then
        local ItemCount = u4:GetItemCount(u34.Name);
        v35:SetAttribute("Amount", ItemCount);
        v35.Stack.Text = string.format("x%s", ItemCount);
    else
        local u36 = script.Item:Clone();
        u36:SetAttribute("Amount", 1);
        u36.Name = u34.Name;
        local v37 = Item.get(u34.Name);
        local v38 = v37 and v37.Properties.ValuedStat;

        if v38 then
            u36.ItemStatus.Visible = true;
            u36.ItemStatus.ImageRectOffset = u1[v38];
        end;

        local Camera = Instance.new("Camera");
        Camera.FieldOfView = 40;
        Camera.Parent = u36;
        local v39 = ToolSystem:GetItemModel(u34.Name):Clone();
        v39.Name = "Model";
        v39.Parent = u36.Viewport.World;
        local Magnitude = v39:GetExtentsSize().Magnitude;
        local Position = v39:GetPrimaryPartCFrame().Position;
        local v40 = Position + Vector3.new(Magnitude, Magnitude / 1.2, Magnitude);
        Camera.CFrame = CFrame.lookAt(v40, Position);
        u36.Viewport.CurrentCamera = Camera;
        u36.Parent = Content;
        u3[u36] = {
            Click = u36.Button.Activated:Connect(function() -- Line: 191
                -- upvalues: Building (ref), Communication (ref), u4 (ref), u34 (copy), EmoteMenu (ref), u36 (copy)
                if Building:IsHolding() then
                    Communication:CreateScreenMessage("Cannot select an item while holding an object.");

                    return;
                end;

                if u4:HoldingTool(u34.Name) then
                    u4:UnequipTools();
                    u4:DeselectGui();

                    return;
                end;

                local Tool = u4:GetTool(u34.Name);

                if Tool then
                    if EmoteMenu:PlayingEmote() then
                        Communication:CreateScreenMessage("Cannot select an item while emoting.");

                        return;
                    end;

                    u4:SelectGui(u36.Name);
                    u4:EquipTool(Tool);
                end;
            end)
        };

        if ServiceModule.UserInputService.MouseEnabled then
            u3[u36].Move = u36.Button.MouseMoved:Connect(function(p41, p42) -- Line: 220
                -- upvalues: u36 (copy), ServiceModule (ref)
                local v43 = Vector2.new((p41 - u36.Button.AbsolutePosition.X) / u36.Button.AbsoluteSize.X, (p42 - u36.Button.AbsolutePosition.Y - 36) / u36.Button.AbsoluteSize.Y) - Vector2.new(0.5, 0.5);
                local CFrame_Angles_ret = CFrame.Angles(math.rad(v43.Y * 70), math.rad(v43.X * 70), 0);
                ServiceModule:Tween(u36.Viewport.World.Model.PrimaryPart, {
                    CFrame = CFrame.new(0, 0, 0) * CFrame_Angles_ret
                }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
            end);
            u3[u36].Enter = u36.Button.MouseEnter:Connect(function() -- Line: 229
                -- upvalues: u36 (copy)
                u36.Viewport:TweenSize(UDim2.fromScale(1.3, 1.3), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.25, true);
            end);
            u3[u36].Leave = u36.Button.MouseLeave:Connect(function() -- Line: 233
                -- upvalues: u36 (copy), ServiceModule (ref)
                u36.Viewport:TweenSize(UDim2.fromScale(0.95, 0.95), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.25, true);
                ServiceModule:Tween(u36.Viewport.World.Model.PrimaryPart, {
                    CFrame = CFrame.new(0, 0, 0)
                }, 0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
            end);
        end;
    end;
end;

function u4.RemoveItemGui(p44: table, p45: userdata) -- Line: 245
    -- upvalues: u4 (copy), Content (copy), u3 (copy)
    local Tool = u4:GetTool(p45.Name);
    local v46 = Content:FindFirstChild(p45.Name);

    if not Tool then
        if v46 then
            u4:DeselectGui();
            v46:Destroy();

            for _, v in pairs(u3[v46]) do
                v:Disconnect();
            end;
        end;

        return;
    end;

    if not v46 then
        return;
    end;

    local ItemCount = u4:GetItemCount(p45.Name);
    v46:SetAttribute("Amount", ItemCount);
    v46.Stack.Text = string.format("x%s", ItemCount);
end;

function u4.UpdateGui() -- Line: 267
    -- upvalues: u4 (copy), Content (copy), EmptyGui (copy), Storage (copy), ServiceModule (copy), Inventory2 (copy), UDim2_fromOffset_ret (copy)
    local ToolCount = u4:GetToolCount();
    local v47 = #Content:GetChildren() - 1;
    EmptyGui.Visible = ToolCount == 0;
    Content.Visible = ToolCount ~= 0;
    Storage.Text = string.format("%i/%i items", ToolCount, ServiceModule.LocalPlayer:GetAttribute("MaxInventorySpace"));

    if not Inventory2.Parent then
        return;
    end;

    if v47 == 0 then
        Inventory2:TweenSize(UDim2_fromOffset_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true);

        return;
    end;

    if v47 > 8 then
        Inventory2:TweenSize(UDim2.fromOffset(409, 115), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true);

        return;
    end;

    Inventory2:TweenSize(UDim2.fromOffset(math.min(v47 * 44 + (v47 - 1) * 5 + 22, 409), 66), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true);
end;

function u4.UpdateUnreadNotification() -- Line: 288
    -- upvalues: Inventory (copy), u2 (ref)
    Inventory.Notification.Visible = true;
    Inventory.Notification.Number.Text = u2 > 9 and "!" or u2;
end;

function GuiChangedVisible()
    -- upvalues: Inventory2 (copy), u2 (ref), Inventory (copy)
    if Inventory2.Visible then
        u2 = 0;
        Inventory.Notification.Visible = false;
    end;
end;

function u4.ChildAdded(p48: userdata) -- Line: 302
    -- upvalues: u4 (copy), Inventory2 (copy), u2 (ref)
    if p48 == u4.SelectedTool then
        for _, child in pairs(p48:GetChildren()) do
            if child:IsA("BasePart") then
                child.LocalTransparencyModifier = 0;
            end;
        end;

        return;
    end;

    if not Inventory2.Visible then
        u2 = u2 + 1;
        u4.UpdateUnreadNotification();
    end;

    u4:AddItemGui(p48);
    u4.UpdateGui();
end;

function u4.ChildRemoved(p49: userdata) -- Line: 320
    -- upvalues: ServiceModule (copy), u4 (copy)
    if p49.Parent == ServiceModule.Character then
        for _, child in pairs(p49:GetChildren()) do
            if child:IsA("BasePart") then
                child.LocalTransparencyModifier = 1;
            end;
        end;

        return;
    end;

    u4:RemoveItemGui(p49);
    u4.UpdateGui();
end;

function u4.ToolAdded(p50: userdata) -- Line: 337
    -- upvalues: Item (copy), ToolSystem (copy), u4 (copy), MobileService (copy), ServiceModule (copy)
    if not p50:IsA("Tool") then
        return;
    end;

    local ViewmodelOffset = Item.get(p50.Name).Properties.ViewmodelOffset;
    local v51, v52;

    if ViewmodelOffset then
        v51 = ViewmodelOffset.Position or ToolSystem.DefaultPosition;
        v52 = ViewmodelOffset.Rotation or ToolSystem.DefaultRotation;
    else
        v51 = nil;
        v52 = nil;
    end;

    u4:ShowStats(true, p50.Name);
    ToolSystem:SetViewmodel(p50, v51, v52);
    u4.UpdateGui();
    local JumpButton = MobileService:GetJumpButton();

    if JumpButton then
        ServiceModule:Tween(JumpButton.MouseButton1, {
            Visible = true,
            ImageTransparency = 0
        }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end;
end;

function u4.ToolRemoved(p53: userdata) -- Line: 357
    -- upvalues: ServiceModule (copy), u4 (copy), ToolSystem (copy), MobileService (copy)
    if not p53:IsA("Tool") then
        return;
    end;

    if p53.Parent ~= ServiceModule.Backpack then
        u4:RemoveItemGui(p53);
        u4:DeselectGui();
    end;

    u4:ShowStats(false);
    ToolSystem:ClearViewmodel();
    u4.UpdateGui();
    local JumpButton = MobileService:GetJumpButton();

    if JumpButton then
        ServiceModule:Tween(JumpButton.MouseButton1, {
            Visible = false,
            ImageTransparency = 1
        }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        ServiceModule:Tween(JumpButton.MouseButton2, {
            Visible = false,
            ImageTransparency = 1
        }, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end;
end;

function Drop()
    -- upvalues: u4 (copy), ServiceModule (copy)
    if not u4.SelectedTool then
        return;
    end;

    local Remotes, _ = ServiceModule:GetRemotes();

    if not Remotes then
        return;
    end;

    local _, _ = Remotes:InvokeServer("Inventory_Drop", {
        Tool = u4.SelectedTool.Name
    });
end;

function DropAll()
    -- upvalues: u4 (copy), ServiceModule (copy)
    if not u4.SelectedTool then
        return;
    end;

    local Remotes, _ = ServiceModule:GetRemotes();

    if not Remotes then
        return;
    end;

    local _, _ = Remotes:InvokeServer("Inventory_DropAll", {
        Tool = u4.SelectedTool.Name
    });
end;

function COMPLETE_Clear()
    -- upvalues: Content (copy), u3 (copy)
    for _, child in pairs(Content:GetChildren()) do
        if not child:IsA("UILayout") then
            child:Destroy();
        end;
    end;

    for _, v in u3 do
        for _, v2 in v do
            v2:Disconnect();
        end;
    end;
end;

function OnDeath()
    -- upvalues: ToolSystem (copy), u4 (copy)
    ToolSystem:ClearViewmodel();
    task.wait(0.5);
    u4:DeselectGui();
    u4:ShowStats(false);

    if u4.SelectedItem then
        u4.SelectedItem = nil;
        u4.SelectedTool = nil;
    end;

    u4.UpdateGui();
end;

MoreButtons.Consume.MouseButton1Down:Connect(ToolSystem.ConsumeBegan);
MoreButtons.Consume.MouseButton1Up:Connect(ToolSystem.ConsumeEnded);
MoreButtons.Drop.Activated:Connect(Drop);
MoreButtons.DropAll.Activated:Connect(DropAll);
u4.UpdateGui();
Inventory2:GetPropertyChangedSignal("Visible"):Connect(GuiChangedVisible);
ServiceModule.LocalPlayer:GetAttributeChangedSignal("MaxInventorySpace"):Connect(u4.UpdateGui);
u4.GameEvents = {
    BackpackAdded = nil,
    BackpackRemoved = nil,
    ToolAdded = nil,
    ToolRemoved = nil,
    DeathEvent = nil
};

function ReassignFunctions(p54: userdata?)
    -- upvalues: ServiceModule (copy), Backpack (ref), u4 (copy)
    local v55 = p54 or ServiceModule.LocalPlayer.Character;
    Backpack = ServiceModule.LocalPlayer:WaitForChild("Backpack");
    local Humanoid = v55:WaitForChild("Humanoid");
    task.wait(0.5);

    for _, v in u4.GameEvents do
        if v then
            v:Disconnect();
        end;
    end;

    u4.GameEvents.BackpackAdded = Backpack.ChildAdded:Connect(u4.ChildAdded);
    u4.GameEvents.BackpackRemoved = Backpack.ChildRemoved:Connect(u4.ChildRemoved);
    u4.GameEvents.ToolAdded = v55.ChildAdded:Connect(u4.ToolAdded);
    u4.GameEvents.ToolRemoved = v55.ChildRemoved:Connect(u4.ToolRemoved);
    u4.GameEvents.DeathEvent = Humanoid.Died:Connect(OnDeath);
    COMPLETE_Clear();
    u4.UpdateGui();
end;

ServiceModule.LocalPlayer.CharacterAdded:Connect(ReassignFunctions);
ReassignFunctions(ServiceModule.Character);

return u4;