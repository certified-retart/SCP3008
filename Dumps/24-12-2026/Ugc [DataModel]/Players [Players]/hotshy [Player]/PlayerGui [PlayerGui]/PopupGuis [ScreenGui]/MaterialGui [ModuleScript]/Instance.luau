-- Decompiled with Potassium's decompiler.

local Master = script.Parent:WaitForChild("Master");
local u1 = require(Master);
local u2 = {
    storedMaterial = Enum.Material.Plastic,
    storedMaterialVariant = nil
};
local u3 = {
    Enum.Material.Plastic,
    Enum.Material.Wood,
    Enum.Material.Slate,
    Enum.Material.Concrete,
    Enum.Material.CorrodedMetal,
    Enum.Material.DiamondPlate,
    Enum.Material.Foil,
    Enum.Material.Grass,
    Enum.Material.Ice,
    Enum.Material.Marble,
    Enum.Material.Granite,
    Enum.Material.Brick,
    Enum.Material.Pebble,
    Enum.Material.Sand,
    Enum.Material.Fabric,
    Enum.Material.SmoothPlastic,
    Enum.Material.Metal,
    Enum.Material.WoodPlanks,
    Enum.Material.Cobblestone,
    Enum.Material.Rock,
    Enum.Material.Glacier,
    Enum.Material.Snow,
    Enum.Material.Sandstone,
    Enum.Material.Mud,
    Enum.Material.Basalt,
    Enum.Material.Ground,
    Enum.Material.CrackedLava,
    Enum.Material.Neon,
    Enum.Material.Glass,
    Enum.Material.Asphalt,
    Enum.Material.LeafyGrass,
    Enum.Material.Salt,
    Enum.Material.Limestone,
    Enum.Material.Pavement,
    Enum.Material.ForceField
};
local Children = game:GetService("MaterialService"):WaitForChild("Folder"):GetChildren();

function SpaceWord(p4: string)
    return p4:gsub("(%l)(%u)", "%1 %2");
end;

function u2.create(p5) -- Line: 14
    -- upvalues: u1 (copy), u3 (copy), u2 (copy), Children (copy), Master (copy)
    if not u1:IsBusy() then
        local u6 = false;
        local u7 = false;
        local u8 = script:FindFirstChildOfClass("ScreenGui"):Clone();
        local v9 = u8:FindFirstChildOfClass("Frame");
        local Content = v9:WaitForChild("Content");
        u8.Parent = u1.ExtraGui;
        u8.Enabled = true;
        v9.Position = UDim2.new(0.5, 0, 0.5, 40);
        u1:Tween(v9, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        local u10 = {};
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3.new(1, 1, 1);
        UIStroke.Transparency = 0.5;

        function u10.Continue(p11: boolean) -- Line: 39
            -- upvalues: u6 (ref), u8 (copy), u7 (ref)
            if not u6 then
                u8:SetAttribute("Continue", true);
                u6 = true;

                if p11 then
                    u7 = true;
                end;
            end;
        end;

        local v12 = {};

        for _, v in u3 do
            local v13 = script.Material:Clone();
            local Camera = Instance.new("Camera");
            Camera.FieldOfView = 20;
            Camera.CFrame = CFrame.identity;
            v13.Name = v.Name;
            v13.Viewport.Preview.Material = v;
            v13.Viewport.Preview.CFrame = CFrame.new(0, 0, -15);
            v13.Viewport.CurrentCamera = Camera;
            v13.ItemName.Text = SpaceWord(v.Name);
            Camera.Parent = v13;
            v13.Visible = true;
            v13.Parent = Content.Materials.Materials;
            v12[v.Name .. "input"] = v13.Activated:Connect(function() -- Line: 64
                -- upvalues: u2 (ref), v (copy), u10 (copy)
                u2.storedMaterial = v;
                u2.storedMaterialVariant = nil;
                u10.UpdateMaterial();
            end);
        end;

        for _, v in Children do
            local v14 = script.Material:Clone();
            local Camera = Instance.new("Camera");
            Camera.FieldOfView = 20;
            Camera.CFrame = CFrame.identity;
            v14.Name = v.Name;
            v14.Viewport.Preview.Material = Enum.Material[v:GetAttribute("BaseMaterial")];
            v14.Viewport.Preview.MaterialVariant = v.Name;
            v14.Viewport.Preview.CFrame = CFrame.new(0, 0, -15);
            v14.Viewport.CurrentCamera = Camera;
            v14.ItemName.Text = SpaceWord(v.Name);
            Camera.Parent = v14;
            v14.Visible = true;
            v14.Parent = Content.Materials.MaterialVariants;
            v12[v.Name .. "input_materialvariant"] = v14.Activated:Connect(function() -- Line: 86
                -- upvalues: u2 (ref), v (copy), u10 (copy)
                u2.storedMaterial = Enum.Material[v:GetAttribute("BaseMaterial")];
                u2.storedMaterialVariant = v.Name;
                u10.UpdateMaterial();
            end);
        end;

        function u10.UpdateMaterial(p15: boolean) -- Line: 93
            -- upvalues: u2 (ref), Content (copy), UIStroke (copy)
            local v16 = u2.storedMaterialVariant or u2.storedMaterial.Name;
            Content.Title.Text = string.format("Selected: <b>%s</b>", SpaceWord(v16));
            UIStroke.Parent = Content.Materials:FindFirstChild(v16, true);
        end;

        u10.UpdateMaterial();

        if p5 then
            u2.storedMaterial = p5;
            u10.UpdateMaterial();
        end;

        Content.Cancel.MouseButton1Click:Connect(function() -- Line: 105
            -- upvalues: u10 (copy)
            u10.Continue(true);
        end);
        Master:GetAttributeChangedSignal("EnterToggle"):Connect(u10.Continue);
        Content.OK.MouseButton1Click:Connect(u10.Continue);
        u8:GetAttributeChangedSignal("Continue"):Wait();
        u1:Tween(v9, {
            Visible = false,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, -35)
        }, u1.fadetime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, v in next, v9:GetDescendants() do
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

        for _, v in pairs(v12) do
            v:Disconnect();
        end;

        for _, _ in pairs(u10) do

        end;

        local v17 = not u7 and {
            Material = u2.storedMaterial,
            MaterialVariant = u2.storedMaterialVariant
        };
        u8:Destroy();

        return v17;
    end;
end;

return u2;