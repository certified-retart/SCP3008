-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent.ServiceModule);
local workspace_CurrentCamera = workspace.CurrentCamera;
local LocalPlayer = ServiceModule.LocalPlayer;
local _ = ServiceModule.PlayerGui;
local _ = ServiceModule.MainGui.PickupGui;
local bg_cursor = ServiceModule.PlayerGui.Crosshair.bg_cursor;
local u1 = {
    DefaultTransparency = 0.65
};
local _ = workspace.GameObjects.Physical;
local CollectionService = game:GetService("CollectionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Item = require(ReplicatedStorage.Modules.Item);
local u2 = nil;
local u3 = nil;
local u4 = 8;
local CFrame_identity = CFrame.identity;
local CFrame_identity2 = CFrame.identity;

function u1.SetHoldingModel(p5, p6) -- Line: 24
    -- upvalues: u2 (ref)
    u2 = p6;
end;

function u1.GetHoldingModel(p7) -- Line: 28
    -- upvalues: u2 (ref)
    return u2;
end;

function u1.SetLastCFrame(p8, p9) -- Line: 32
    -- upvalues: CFrame_identity (ref)
    CFrame_identity = p9;
end;

function u1.GetLastCFrame(p10) -- Line: 36
    -- upvalues: CFrame_identity (ref)
    return CFrame_identity;
end;

function u1.SetReplicatedModel(p11, p12) -- Line: 40
    -- upvalues: u3 (ref)
    u3 = p12;
end;

function u1.GetReplicatedModel(p13) -- Line: 44
    -- upvalues: u3 (ref)
    return u3;
end;

function u1.SetScrollDistance(p14, p15) -- Line: 48
    -- upvalues: u4 (ref)
    u4 = p15;
end;

function u1.GetScrollDistance(p16) -- Line: 52
    -- upvalues: u4 (ref)
    return u4;
end;

function u1.SetTargetCFrame(p17, p18) -- Line: 56
    -- upvalues: CFrame_identity2 (ref)
    CFrame_identity2 = p18;
end;

function u1.GetTargetCFrame(p19) -- Line: 60
    -- upvalues: CFrame_identity2 (ref)
    return CFrame_identity2;
end;

u1.Parameters = RaycastParams.new();
u1.Parameters.FilterType = Enum.RaycastFilterType.Exclude;
u1.Parameters.FilterDescendantsInstances = { workspace_CurrentCamera, ServiceModule.Character };
u1.ItemCollision = OverlapParams.new();
u1.ItemCollision.FilterType = Enum.RaycastFilterType.Exclude;
u1.ItemCollision.FilterDescendantsInstances = { workspace_CurrentCamera };
u1.CannotDrop = "Can\'t drop item.";
u1.RotationGizmoSizes = {
    X = Vector3.new(0.275, 2.462, 2.416),
    Y = Vector3.new(2.492, 0.284, 2.539),
    Z = Vector3.new(2.45, 2.497, 0.279),
    Arrow = Vector3.new(0.51, 0.082, 1.041)
};
u1.BoundColors = {
    Available = Color3.new(0, 1, 0),
    SnapClose = Color3.new(1, 1, 0),
    Unavailable = Color3.new(1, 0, 0)
};

function u1.GetItemModule(p20: table, p21: userdata) -- Line: 90
    -- upvalues: Item (copy)
    local v22 = Item.get(p21);

    if v22 then
        return v22;
    end;
end;

function u1.IsHolding(p23) -- Line: 97
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("IsHolding");
end;

function u1.IsModelFree(p24, p25) -- Line: 101
    if p25:GetAttribute("Busy") ~= true then
        return true;
    end;
end;

function u1.ReturnModel(p26, p27) -- Line: 107
    -- upvalues: CollectionService (copy)
    while p27 and p27 ~= workspace do
        if p27:IsA("Model") and (CollectionService:HasTag(p27, "Item") and (p27.PrimaryPart and p27:GetAttribute("Busy") == false)) then
            return p27;
        end;

        p27 = p27.Parent;
    end;
end;

function u1.GetModelAtCrosshair(p28) -- Line: 119
    -- upvalues: workspace_CurrentCamera (copy), bg_cursor (copy), u1 (copy)
    local v29 = workspace_CurrentCamera:ScreenPointToRay(bg_cursor.AbsolutePosition.X, bg_cursor.AbsolutePosition.Y);
    local v30 = workspace:Raycast(v29.Origin, v29.Direction * 10, u1.Parameters);

    if not v30 then
        return;
    end;

    local v31 = u1:ReturnModel(v30.Instance);

    if v31 then
        return {
            Model = v31,
            DisplayName = v31:GetAttribute("DisplayName") or v31.Name,
            PrimaryPart = v31.PrimaryPart,
            ScreenPoint = workspace_CurrentCamera:WorldToViewportPoint(v31:GetBoundingBox().Position)
        };
    end;
end;

function u1.GetHumanoidAtCrosshair(p32) -- Line: 136
    -- upvalues: workspace_CurrentCamera (copy), bg_cursor (copy), u1 (copy)
    local v33 = workspace_CurrentCamera:ScreenPointToRay(bg_cursor.AbsolutePosition.X, bg_cursor.AbsolutePosition.Y);
    local v34 = workspace:Raycast(v33.Origin, v33.Direction * 10, u1.Parameters);

    if not v34 then
        return;
    end;

    local v35 = v34.Instance.Parent:FindFirstChildOfClass("Humanoid");

    if v35 then
        return {
            Humanoid = v35
        };
    end;
end;

function u1.HoldingTool(p36) -- Line: 150
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer.Character:FindFirstChildOfClass("Tool");
end;

function u1.CanPickUp(p37) -- Line: 154
    -- upvalues: u1 (copy), LocalPlayer (copy)
    local v38 = not u1:HoldingTool();

    if v38 then
        if u1:IsHolding() == false then
            v38 = LocalPlayer:GetAttribute("CanPickUp") == true;
        else
            v38 = false;
        end;
    end;

    return v38;
end;

function u1.CanInteract(p39) -- Line: 159
    -- upvalues: u1 (copy), LocalPlayer (copy)
    local v40;

    if u1:IsHolding() == false then
        v40 = LocalPlayer:GetAttribute("CanInteract") == true;
    else
        v40 = false;
    end;

    return v40;
end;

function u1.RoundCFrame(p41: table, p42) -- Line: 167
    local table_pack_ret = table.pack(p42:GetComponents());

    for i, v in pairs(table_pack_ret) do
        table_pack_ret[i] = string.format("%.02f", v);
    end;

    return CFrame.new(table.unpack(table_pack_ret));
end;

function u1.NearPreviousPosition(p43) -- Line: 175
    -- upvalues: ServiceModule (copy), u3 (ref), CFrame_identity2 (ref), u1 (copy), CFrame_identity (ref)
    if ServiceModule.SettingFolder:GetAttribute("ReturnItemOnDrop") == false then
        return false;
    end;

    if not u3 then
        return false;
    end;

    local Position = CFrame_identity2.Position;
    local v44 = u1:RoundCFrame(CFrame_identity2 - CFrame_identity2.Position);

    return (Position - CFrame_identity.Position).Magnitude < ServiceModule.SettingFolder:GetAttribute("ReturnSensitivity") and v44 == u1:RoundCFrame(CFrame_identity - CFrame_identity.Position);
end;

function u1.GetTouchingParts(p45: table, p46: userdata) -- Line: 188
    -- upvalues: u1 (copy), workspace_CurrentCamera (copy), u2 (ref)
    u1.ItemCollision.FilterDescendantsInstances = { workspace_CurrentCamera, u2 };
    local Descendants = p46:GetDescendants();
    local v47 = {};

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            table.insert(v47, v);
        end;
    end;

    local v48 = {};
    local v49 = false;

    for _, v in pairs(v47) do
        local PartsInPart = workspace:GetPartsInPart(v, u1.ItemCollision);

        if #PartsInPart > 0 then
            v49 = true;

            for _, v2 in pairs(PartsInPart) do
                if not table.find(v48, v2) then
                    table.insert(v48, v2);
                end;
            end;
        end;
    end;

    return v49, v48;
end;

function u1.TouchingHumanoid(p50, p51) -- Line: 216
    -- upvalues: u1 (copy)
    local TouchingParts, v52 = u1:GetTouchingParts(p51);

    if not TouchingParts then
        return false;
    end;

    for _, v in pairs(v52) do
        if v.Parent:FindFirstChildOfClass("Humanoid") then
            return true;
        end;
    end;
end;

LocalPlayer.CharacterAdded:Connect(function(p53) -- Line: 232
    -- upvalues: u1 (copy), workspace_CurrentCamera (copy)
    u1.Parameters.FilterDescendantsInstances = { workspace_CurrentCamera, p53 };
end);

return u1;