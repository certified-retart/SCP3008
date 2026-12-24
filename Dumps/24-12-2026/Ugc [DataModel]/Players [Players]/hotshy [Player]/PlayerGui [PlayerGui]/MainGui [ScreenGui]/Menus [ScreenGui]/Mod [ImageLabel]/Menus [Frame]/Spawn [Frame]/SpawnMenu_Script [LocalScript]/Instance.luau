-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local Item = require(game:GetService("ReplicatedStorage").Modules.Item);
local PopupGuis = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PopupGuis");
local u1 = {
    Enum.Material.Brick,
    Enum.Material.Cobblestone,
    Enum.Material.Concrete,
    Enum.Material.CorrodedMetal,
    Enum.Material.DiamondPlate,
    Enum.Material.Fabric,
    Enum.Material.Foil,
    Enum.Material.ForceField,
    Enum.Material.Glass,
    Enum.Material.Granite,
    Enum.Material.Grass,
    Enum.Material.Ice,
    Enum.Material.Marble,
    Enum.Material.Metal,
    Enum.Material.Neon,
    Enum.Material.Pebble,
    Enum.Material.Sand,
    Enum.Material.Slate,
    Enum.Material.SmoothPlastic,
    Enum.Material.Wood,
    Enum.Material.WoodPlanks
};
local u2 = {
    Master = require(PopupGuis.Master),
    ColorGui = require(PopupGuis.ColorGui),
    MaterialGui = require(PopupGuis.MaterialGui),
    SliderGui = require(PopupGuis.SliderGui),
    TextGui = require(PopupGuis.TextGui)
};

local function Tween(p3, p4, p5, p6, p7) -- Line: 38
    local TweenInfo_new_ret = TweenInfo.new(p5 or 1, p6 or Enum.EasingStyle.Linear, p7 or Enum.EasingDirection.InOut, 0, false, 0);
    game:GetService("TweenService"):Create(p3, TweenInfo_new_ret, p4):Play();
end;

function lerp(p8, p9, p10)
    return p8 * (1 - p10) + p9 * p10;
end;

local Vector2_new_ret = Vector2.new();
local CFrame_new_ret = CFrame.new();
local ItemModels = game:GetService("ReplicatedStorage"):WaitForChild("ServerSettings"):WaitForChild("ItemModels");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local script_Parent = script.Parent;
local SearchBar = script_Parent:WaitForChild("SearchBar");
local AnchoredButton = script_Parent:WaitForChild("AnchoredButton");
local CollisionButton = script_Parent:WaitForChild("CollisionButton");
local SizeButton = script_Parent:WaitForChild("SizeButton");
local Categories = script_Parent:WaitForChild("Categories");
local DynamicMenu = script_Parent:WaitForChild("DynamicMenu");
local View = DynamicMenu.View;
local ContentCategory = script_Parent:WaitForChild("ContentCategory");
local Shuffle = DynamicMenu.Properties:WaitForChild("Shuffle");
Shuffle.Visible = false;
local Camera = Instance.new("Camera");
Camera.CFrame = CFrame.new(-4, 4, -4);
Camera.FieldOfView = 30;
View.CurrentCamera = Camera;
Camera.Parent = View;
local Default = ContentCategory.Default;
local u11 = nil;
local u12 = true;
local u13 = true;
local u14 = 1;
local u15 = 30;
local u16 = 30;
local u17 = 0;
local u18 = 0;
local u19 = nil;

function UpdateSearch()
    -- upvalues: Default (ref), Vector2_new_ret (copy), SearchBar (copy)
    Default.CanvasPosition = Vector2_new_ret;

    for _, child in pairs(Default:GetChildren()) do
        if not child:IsA("UILayout") then
            local v20 = #SearchBar.Text > 0 and SearchBar.Text:lower() or child:GetAttribute("SearchTerms"):lower();
            child.Visible = child:GetAttribute("SearchTerms"):lower():find(v20, 1, true);
        end;
    end;
end;

function ClickAnchored()
    -- upvalues: u13 (ref), AnchoredButton (copy)
    u13 = not u13;
    AnchoredButton.ImageRectOffset = u13 and Vector2.new(50, 0) or Vector2.zero;
end;

function ClickCollision()
    -- upvalues: u12 (ref), CollisionButton (copy)
    u12 = not u12;
    CollisionButton.ImageRectOffset = u12 and Vector2.new(50, 0) or Vector2.zero;
end;

function InputSize()
    -- upvalues: SizeButton (copy), u14 (ref)
    local v21 = tonumber(SizeButton.Amount.Text);

    if v21 then
        u14 = math.max(0.05, v21);

        return;
    end;

    u14 = 1;
    SizeButton.Amount.Text = 1;
end;

View.Rotate.MouseButton1Down:Connect(function() -- Line: 123
    -- upvalues: u17 (ref)
    u17 = 2;
end);
View.Rotate.MouseButton2Down:Connect(function() -- Line: 127
    -- upvalues: u17 (ref)
    u17 = -2;
end);
View.MouseWheelForward:Connect(function() -- Line: 131
    -- upvalues: u15 (ref)
    u15 = u15 - 2;
end);
View.MouseWheelBackward:Connect(function() -- Line: 135
    -- upvalues: u15 (ref)
    u15 = u15 + 2;
end);

function ReleaseInput()
    -- upvalues: u17 (ref)
    u17 = 0;
end;

View.Rotate.MouseButton1Up:Connect(ReleaseInput);
View.Rotate.MouseButton2Up:Connect(ReleaseInput);

function FormatCustomName()
    -- upvalues: u11 (ref), View (copy)
    if not u11 then
        return "";
    end;

    local Text = View.CustomName.Text;

    if #Text <= 0 then
        Text = u11.Name;
    end;

    return Text;
end;

function TurnDynamicToJson()
    -- upvalues: u11 (ref), u2 (copy), HttpService (copy)
    local v22 = u11;

    if not v22 then
        return;
    end;

    local v23 = {
        Item = v22.Name,
        DisplayName = FormatCustomName(),
        Properties = {}
    };

    for i, v in pairs(v22:GetAttributes()) do
        local Properties = v23.Properties;
        local v24 = {
            Color = v:ToHex()
        };
        local v25 = {
            BaseMaterial = v22[i].Material.Name
        };
        local v26;

        if #v22[i].MaterialVariant > 0 then
            v26 = v22[i].MaterialVariant;
        else
            v26 = nil;
        end;

        v25.MaterialVariant = v26;
        v24.Material = v25;
        v24.Transparency = v22[i].Transparency;
        Properties[i] = v24;
    end;

    u2.TextGui.create({
        title = "JSON Export",
        readonly = true
    }, HttpService:JSONEncode(v23));
end;

function TurnJsonToDynamic()
    -- upvalues: u2 (copy), HttpService (copy), ContentCategory (copy)
    local u27 = u2.TextGui.create({
        title = "JSON Import",
        readonly = false
    });

    if not u27 then
        return;
    end;

    local success, result = pcall(function() -- Line: 183
        -- upvalues: HttpService (ref), u27 (copy)
        return HttpService:JSONDecode(u27.Text);
    end);

    if success == false then
        warn("JSON failed to decode.");

        return;
    end;

    if not (result.DisplayName and (result.Item and result.Properties)) then
        warn("Failed to collect all variables.");

        return;
    end;

    local v28 = ContentCategory.Dynamic:FindFirstChild(result.Item);

    if v28 then
        SelectDynamicItem(v28, result);

        return;
    end;

    warn("Could not find item.");
end;

function SpawnDynamicItem()
    -- upvalues: u11 (ref), Vip (copy), View (copy), u13 (ref), u12 (ref), u14 (ref)
    local v29 = u11;

    if not v29 then
        return;
    end;

    local v30 = {};

    for i, v in v29:GetAttributes() do
        local v31 = v29:QueryDescendants((`BasePart #{i}`))[1];
        v30[i] = {
            Color = v,
            Material = v31.Material.Name,
            MaterialVariant = v31.MaterialVariant,
            Transparency = v31.Transparency
        };
    end;

    Vip:FireServer("SpawnDynamicItem", {
        Item = v29.Name,
        DisplayName = View.CustomName.Text,
        Anchored = u13,
        Collidable = u12,
        Size = u14,
        Properties = v30
    });
end;

local u32 = {};

function SelectDynamicItem(p33: userdata, p34: table?)
    -- upvalues: u2 (copy), View (copy), DynamicMenu (copy), u32 (copy), u19 (ref), u11 (ref), Shuffle (copy), CFrame_new_ret (copy), Tween (copy), Camera (copy), u1 (copy), RunService (copy), u18 (ref), u17 (ref), u16 (ref), u15 (ref)
    if u2.Master:IsBusy() then
        return;
    end;

    View.Rotate.Visible = true;
    DynamicMenu.Spawn.Visible = true;
    DynamicMenu.Import.Visible = true;
    DynamicMenu.Export.Visible = true;
    local v35 = p33:FindFirstChildOfClass("Camera");
    local v36 = p33:FindFirstChildOfClass("Model");

    if not (v35 and v36) then
        return;
    end;

    View.CustomName.Text = "";

    for _, v in pairs(u32) do
        v:Disconnect();
    end;

    local v37 = View:FindFirstChildOfClass("Model");

    if v37 then
        u19:Disconnect();
        u11 = nil;
        v37:Destroy();
    end;

    for _, child in pairs(DynamicMenu.Properties:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    local u38 = v36:Clone();
    u38.Parent = View;
    Shuffle.Visible = true;

    if p34 then
        View.CustomName.Text = p34.DisplayName;

        for i, v in p34.Properties do
            local Color3_fromHex_ret = Color3.fromHex(v.Color);
            u38:SetAttribute(i, Color3_fromHex_ret);
            local l_next = next;
            local Descendants, v39 = u38:GetDescendants();
            local v40 = v;
            local v41 = i;

            for _, v2 in l_next, Descendants, v39 do
                if v2:IsA("BasePart") and v2.Name == v41 then
                    v2.Color = Color3_fromHex_ret;
                    v2.Material = v40.Material.BaseMaterial;
                    v2.MaterialVariant = v40.Material.MaterialVariant or "";
                    v2.Transparency = v40.Transparency;
                end;
            end;
        end;
    end;

    u38:PivotTo(CFrame_new_ret);
    local BoundingBox, v42 = u38:GetBoundingBox();
    local v43 = BoundingBox.Position + Vector3.new(-v42.Magnitude * 1.5, v42.Magnitude / 1.2, -v42.Magnitude * 1.5);
    Tween(Camera, {
        CFrame = CFrame.lookAt(v43, BoundingBox.Position) * CFrame.new(0, -v42.Y / 7, 0)
    }, 0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

    for i, v in u38:GetAttributes() do
        local u44 = u38:QueryDescendants((`BasePart #{i}`))[1];
        local u45 = script.Property:Clone();
        u45.Parent = DynamicMenu.Properties;
        u45.Name = i;
        u45.TextLabel.Text = i;
        u45.Properties.PartColor.BackgroundColor3 = v;
        u45.Properties.PartTransparency.Gradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.8, u44.Transparency), NumberSequenceKeypoint.new(1, u44.Transparency) });
        u32.Color = u45.Properties.PartColor.MouseButton1Click:Connect(function() -- Line: 297
            -- upvalues: u2 (ref), u38 (copy), i (copy), u45 (copy)
            local v46 = u2.ColorGui.create(u38:GetAttribute(i));

            if not v46 then
                return;
            end;

            u45.Properties.PartColor.BackgroundColor3 = v46.Color;
            u38:SetAttribute(i, v46.Color);

            for _, v2 in u38:QueryDescendants((`BasePart #{i}`)) do
                v2.Color = v46.Color;
            end;
        end);
        u32.Material = u45.Properties.PartMaterial.MouseButton1Click:Connect(function() -- Line: 307
            -- upvalues: u2 (ref), u44 (copy), u38 (copy), i (copy)
            local v47 = u2.MaterialGui.create(u44.Material);

            if not v47 then
                return;
            end;

            for _, v2 in u38:QueryDescendants((`BasePart #{i}`)) do
                v2.Material = v47.Material;
                v2.MaterialVariant = v47.MaterialVariant;
            end;
        end);
        u32.Transparency = u45.Properties.PartTransparency.MouseButton1Click:Connect(function() -- Line: 316
            -- upvalues: u2 (ref), i (copy), u44 (copy), u45 (copy), u38 (copy)
            local v48 = u2.SliderGui.create({
                min = 0,
                max = 1,
                precision = 2,
                locked = true,
                name = string.format("%s Transparency", i)
            }, u44.Transparency);

            if not v48 then
                return;
            end;

            local Percent = v48.Percent;
            u45.Properties.PartTransparency.Gradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.8, Percent), NumberSequenceKeypoint.new(1, Percent) });

            for _, v2 in u38:QueryDescendants((`BasePart #{i}`)) do
                v2.Transparency = Percent;
            end;
        end);
    end;

    u32.Shuffle = Shuffle.MouseButton1Click:Connect(function() -- Line: 339
        -- upvalues: u38 (copy), u1 (ref), DynamicMenu (ref)
        for i, _ in u38:GetAttributes() do
            local Color3_new_ret = Color3.new(math.random(), math.random(), math.random());
            local v49 = u1[math.random(#u1)];
            DynamicMenu.Properties[i].Properties.PartColor.BackgroundColor3 = Color3_new_ret;
            u38:SetAttribute(i, Color3_new_ret);

            for _, v in u38:QueryDescendants((`BasePart #{i}`)) do
                v.Color = Color3_new_ret;
                v.Material = v49;
            end;
        end;
    end);
    u11 = u38;
    u19 = RunService.Heartbeat:Connect(function(p50) -- Line: 357
        -- upvalues: u11 (ref), u18 (ref), u17 (ref), u16 (ref), u15 (ref), Camera (ref)
        local v51 = p50 * 60;

        if u11 then
            u18 = lerp(u18, u17, 0.1 * v51);
            u16 = lerp(u16, u15, 0.25 * v51);
            u11:PivotTo(u11.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(u18) * v51, 0));
            Camera.FieldOfView = u16;
        end;
    end);
end;

DynamicMenu.Export.MouseButton1Click:Connect(TurnDynamicToJson);
DynamicMenu.Import.MouseButton1Click:Connect(TurnJsonToDynamic);
DynamicMenu.Spawn.MouseButton1Click:Connect(SpawnDynamicItem);

function CreateItemViewport(u52, u53)
    -- upvalues: Item (copy), Tween (copy), Vip (copy), u13 (ref), u12 (ref), u14 (ref)
    local v54 = u52:Clone();
    local BoundingBox, u55 = u52:GetBoundingBox();
    local u56 = script.Item:Clone();
    v54.Parent = u56;
    u56.ItemName.Text = u52.Name;
    local v57 = Item.get(u52);

    if v57 then
        local v58 = {};

        if v57.Properties.Inventory == true and v57.Properties.RegenStats == nil then
            table.insert(v58, "INVENTORY");
        end;

        if v57.Properties.RegenStats then
            table.insert(v58, "FOOD");
            table.insert(v58, "REGEN");
            table.insert(v58, "EDIBLE");
        end;

        u56:SetAttribute("SearchTerms", string.format("%s %s", u52.Name, table.concat(v58)));
    else
        u56:SetAttribute("SearchTerms", u52.Name);
    end;

    u56.Name = u52.Name;
    local Camera2 = Instance.new("Camera");
    Camera2.FieldOfView = 33;
    local u59 = BoundingBox.Position + Vector3.new(-u55.Magnitude, u55.Magnitude / 1.5, -u55.Magnitude * 1.05);
    Camera2.CFrame = CFrame.lookAt(u59, BoundingBox.Position);
    Camera2.Parent = u56;
    u56.CurrentCamera = Camera2;
    u56.Button.MouseButton1Click:Connect(function() -- Line: 412
        -- upvalues: u56 (copy), Tween (ref), u53 (copy), Vip (ref), u13 (ref), u12 (ref), u14 (ref), u52 (copy)
        u56.Button.BackgroundTransparency = 0.8;
        Tween(u56.Button, {
            BackgroundTransparency = 1
        }, 0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

        if u53.Name == "Dynamic" then
            SelectDynamicItem(u56);

            return;
        end;

        Vip:FireServer("SpawnItem", {
            Anchored = u13,
            Collidable = u12,
            Size = u14,
            Category = u53.Name,
            ItemName = u52.Name
        });
    end);
    u56.Button.MouseEnter:Connect(function() -- Line: 432
        -- upvalues: Tween (ref), Camera2 (copy), u59 (copy), u55 (copy), BoundingBox (copy), u56 (copy)
        Tween(Camera2, {
            FieldOfView = 35,
            CFrame = CFrame.lookAt(u59 + Vector3.new(0, -u55.Magnitude / 7, 0), BoundingBox.Position)
        }, 0.7, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        Tween(u56, {
            BackgroundColor3 = Color3.new(0.25, 0.25, 0.25)
        }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end);
    u56.Button.MouseLeave:Connect(function() -- Line: 437
        -- upvalues: Tween (ref), Camera2 (copy), u59 (copy), BoundingBox (copy), u56 (copy)
        Tween(Camera2, {
            FieldOfView = 30,
            CFrame = CFrame.lookAt(u59, BoundingBox.Position)
        }, 0.7, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        Tween(u56, {
            BackgroundColor3 = Color3.new(0, 0, 0)
        }, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end);
    u56.Parent = u53;
end;

function SelectMenu(p60)
    -- upvalues: ContentCategory (copy), Default (ref), DynamicMenu (copy), Tween (copy), Categories (copy)
    local v61 = ContentCategory:FindFirstChild(p60.Name);
    Default.Visible = false;
    v61.Visible = true;
    local v62 = v61.Name == "Dynamic";
    DynamicMenu.Visible = v62;
    ContentCategory:TweenSize(UDim2.fromScale(v62 and 0.68 or 1, 1), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.1, true);
    Tween(DynamicMenu, {
        ImageTransparency = v62 and 0.8 or 1
    }, 0.1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    Categories[Default.Name].Outline.Parent = p60;
    Default = v61;
    UpdateSearch();
end;

function InsertAllItems()
    -- upvalues: ItemModels (copy), ContentCategory (copy)
    for _, child in pairs(ItemModels:GetChildren()) do
        local v63 = ContentCategory:FindFirstChild(child.Name);

        if v63 then
            for _, child2 in pairs(child:GetChildren()) do
                CreateItemViewport(child2, v63);
            end;
        end;
    end;
end;

SearchBar:GetPropertyChangedSignal("Text"):Connect(UpdateSearch);
AnchoredButton.MouseButton1Click:Connect(ClickAnchored);
CollisionButton.MouseButton1Click:Connect(ClickCollision);
SizeButton.Amount.ReturnPressedFromOnScreenKeyboard:Connect(InputSize);
SizeButton.Amount.FocusLost:Connect(InputSize);
InsertAllItems();

for _, child in pairs(Categories:GetChildren()) do
    if child:IsA("ImageButton") then
        child.MouseButton1Click:Connect(function() -- Line: 480
            -- upvalues: child (copy)
            SelectMenu(child);
        end);
    end;
end;