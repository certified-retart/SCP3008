-- Decompiled with Potassium's decompiler.

local ModParents = require(script.Parent.Parent.ModParents);
local ItemModels = game:GetService("ReplicatedStorage").ServerSettings.ItemModels;
require(ModParents.PopupGuis.ColorGui);
require(ModParents.PopupGuis.ConfirmationGui);
local ToolgunMenu = ModParents.ToolgunMenu;
local Camera = Instance.new("Camera");
Camera.FieldOfView = 33;
local u1 = {
    StoredItemModel = nil,
    StoredItemName = nil,
    Frame = ToolgunMenu.ControlPanel.Menus:FindFirstChild(script.Name)
};
local StoredItem = u1.Frame.StoredItem;
Camera.Parent = StoredItem;
StoredItem.CurrentCamera = Camera;

if u1.Frame then
    function GetItemModel(p2: string)
        -- upvalues: ItemModels (copy)
        return ItemModels:FindFirstChild(p2, true);
    end;

    function ToggleGui(p3: boolean)
        -- upvalues: StoredItem (copy)
        StoredItem.ItemName.Visible = not p3;
        StoredItem.Clear.Visible = not p3;
        StoredItem.NonStored.Visible = p3;
    end;

    function StoreItem(p4: userdata)
        -- upvalues: u1 (copy), Camera (copy), StoredItem (copy)
        if p4.Name == u1.StoredItemName then
            return;
        end;

        ClearStored();
        local v5 = p4:Clone();
        local BoundingBox, v6 = v5:GetBoundingBox();
        local v7 = BoundingBox.Position + Vector3.new(-v6.Magnitude, v6.Magnitude / 1.5, -v6.Magnitude * 1.05);
        Camera.CFrame = CFrame.lookAt(v7, BoundingBox.Position);
        ToggleGui(false);
        u1.StoredItemName = v5.Name;
        u1.StoredItemModel = v5;
        v5.Parent = StoredItem;
        StoredItem.ItemName.Text = v5.Name;
    end;

    function ClearStored()
        -- upvalues: u1 (copy), StoredItem (copy)
        ToggleGui(true);
        u1.StoredItemName = nil;
        u1.StoredItemModel = nil;
        local v8 = StoredItem:FindFirstChildOfClass("Model");

        if not v8 then
            return;
        end;

        v8:Destroy();
    end;

    u1.InputFunctions = {
        [Enum.UserInputType.MouseButton1] = function() -- Line: 57
            -- upvalues: ModParents (copy), u1 (copy)
            local MouseRaycast = ModParents:GetMouseRaycast();

            if not MouseRaycast then
                return;
            end;

            ModParents.Communication:CreateScreenMessage(string.format("%s duplicated.", ModParents:GetDisplay(u1.StoredItemModel)), Color3.new(1, 1, 1), 0.2);
            ModParents:FireEvent("Duplicate", {
                Position = MouseRaycast.Position
            });
        end,

        [Enum.UserInputType.MouseButton2] = function() -- Line: 62
            -- upvalues: ModParents (copy)
            local Model = ModParents:GetModel();

            if not Model then
                return;
            end;

            ModParents.Communication:CreateScreenMessage(string.format("%s stored.", ModParents:GetDisplay(Model)), Color3.new(1, 1, 1), 0.2);
            ModParents:FireEvent("Duplicate_StoreModel", {
                ClientModel = Model
            });
            StoreItem(Model);
        end
    };

    return u1;
end;

warn("Module does not exist for page");