-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local Players = game:GetService("Players");
local ServiceModule = require(Players.LocalPlayer.PlayerScripts:WaitForChild("source").client.ServiceModule);
local ConfirmationGui = require(ServiceModule.PlayerGui:WaitForChild("PopupGuis").ConfirmationGui);
local u1 = require(ServiceModule.PlayerGui:WaitForChild("PopupGuis").PlayerList)(script.Parent:WaitForChild("PlayerList"));
local _ = Players.LocalPlayer.Character;
local PositionOffsetMenu = script.Parent.PositionOffsetMenu;
local Preview = PositionOffsetMenu.Preview;
local HumanoidDescriptionFromUserId = game:GetService("Players"):GetHumanoidDescriptionFromUserId(Players.LocalPlayer.UserId);
local u2 = Vector3.new(0, 0, 0);
local u3 = 60;
local Camera = Instance.new("Camera");
Camera.Name = "PreviewCamera";
Camera.FieldOfView = u3;
Camera.Parent = Preview;
Camera.CFrame = CFrame.lookAt(Vector3.new(0, 2, 0), Vector3.new(-0, -0, -5), Vector3.new(0, 1, 0));
local OverlapParams_new_ret = OverlapParams.new();
OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
OverlapParams_new_ret.FilterDescendantsInstances = { workspace.GameObjects.Physical.Map, workspace.GameObjects.Physical.Map.Ceiling, workspace.GameObjects.Physical.Items };
OverlapParams_new_ret.MaxParts = 600;
RaycastParams.new().FilterType = Enum.RaycastFilterType.Exclude;
local u4 = game:GetService("Players"):CreateHumanoidModelFromDescription(HumanoidDescriptionFromUserId, Enum.HumanoidRigType.R6);
u4:WaitForChild("Animate"):Destroy();
u4.Parent = Preview.Environment;
u4.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
u4.HumanoidRootPart.CFrame = CFrame.new();
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { Preview.Environment.Parts };
Preview.CurrentCamera = Camera;
local HumanoidRootPart = u4.HumanoidRootPart;

function GetFormatLocation(p5)
    return ("<font color=\"#f3484b\">%.1f</font><font color=\"#ffffff\">, </font><font color=\"#53c234\">%.1f</font><font color=\"#ffffff\">, </font><font color=\"#36c1f3\">%.1f</font>"):format(p5.X, p5.Y, p5.Z);
end;

function Constraint(p6)
    return math.clamp(p6, -2500, 2500);
end;

function FadeHumanoid(p7: boolean, p8: number?)
    -- upvalues: u4 (copy), ServiceModule (copy)
    if p7 then
        for _, descendant in pairs(u4:GetDescendants()) do
            if descendant.Name ~= "HumanoidRootPart" and descendant:IsA("BasePart") or descendant:IsA("Decal") then
                ServiceModule:Tween(descendant, {
                    Transparency = p8 or 0.5
                }, 0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
            end;
        end;

        return;
    end;

    for _, descendant in pairs(u4:GetDescendants()) do
        if descendant.Name ~= "HumanoidRootPart" and descendant:IsA("BasePart") or descendant:IsA("Decal") then
            ServiceModule:Tween(descendant, {
                Transparency = 0
            }, 0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        end;
    end;
end;

FadeHumanoid(true, 1);

function UpdatePosition()
    -- upvalues: Preview (copy), u2 (ref), PositionOffsetMenu (copy), u3 (ref), ServiceModule (copy), OverlapParams_new_ret (copy), Camera (copy), RaycastParams_new_ret (copy), HumanoidRootPart (copy)
    Preview.Environment.Parts.StartParts:ClearAllChildren();
    Preview.Environment.Parts.EndParts:ClearAllChildren();
    local v9 = tonumber(PositionOffsetMenu.Controls.X.Text) or 0;
    local v10 = tonumber(PositionOffsetMenu.Controls.Y.Text) or 0;
    local v11 = tonumber(PositionOffsetMenu.Controls.Z.Text) or 0;
    u2 = Vector3.new(v9, v10, v11);
    local v12 = u2 + Vector3.new(0, 1.5, 0);
    local v13 = Vector3.new(0, 2, 0);
    local v14 = u3;
    Preview.Location.Visible = true;
    Preview.Location.Text = GetFormatLocation(u2);

    if u2.Magnitude > 2 then
        FadeHumanoid(false);
    elseif u2.Magnitude < 0.5 then
        FadeHumanoid(true, 1);
        v12 = Vector3.new(-0, -0, -5);
    else
        FadeHumanoid(true, 0.9);
        v12 = Vector3.new(-0, -0, -5);
    end;

    local PartBoundsInRadius = workspace:GetPartBoundsInRadius(ServiceModule.RootPart.CFrame.Position, 19, OverlapParams_new_ret);
    local PartBoundsInRadius2 = workspace:GetPartBoundsInRadius((ServiceModule.RootPart.CFrame * CFrame.new(u2)).Position, 38, OverlapParams_new_ret);

    if u2.Magnitude > 1 then
        for _, v in pairs(PartBoundsInRadius) do
            local v15 = v:Clone();
            v15.CFrame = ServiceModule.RootPart.CFrame:ToObjectSpace(v.CFrame);
            v15.Parent = Preview.Environment.Parts.StartParts;
        end;

        for _, v in pairs(PartBoundsInRadius2) do
            if not table.find(PartBoundsInRadius, v) then
                local v16 = v:Clone();
                v16.CFrame = ServiceModule.RootPart.CFrame:ToObjectSpace(v.CFrame);
                v16.Parent = Preview.Environment.Parts.EndParts;
            end;
        end;
    end;

    if Preview.Environment:Raycast(Camera.CFrame.Position, Camera.CFrame.LookVector * (Camera.CFrame.Position - v12).Magnitude, RaycastParams_new_ret) or u2.Magnitude > 60 then
        v13 = v12 + Vector3.new(7, 12, 7);
        u3 = 80;
    end;

    ServiceModule:Tween(HumanoidRootPart, {
        CFrame = CFrame.new(u2)
    }, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    ServiceModule:Tween(Camera, {
        FieldOfView = v14,
        CFrame = CFrame.lookAt(v13, v12, Vector3.new(0, 1, 0))
    }, 1.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
end;

for _, child in pairs(PositionOffsetMenu.Controls:GetChildren()) do
    if child:IsA("TextBox") then
        child.ReturnPressedFromOnScreenKeyboard:Connect(UpdatePosition);
        child.FocusLost:Connect(function(p17) -- Line: 152
            UpdatePosition();
        end);
    end;
end;

function OffsetPlayer()
    -- upvalues: u1 (copy), u2 (ref), Vip (copy)
    if u1.selectedPlayer then
        Vip:FireServer("OffsetPlayer", {
            ToPlayer = u1.selectedPlayer,
            OffsetValues = {
                X = u2.X,
                Y = u2.Y,
                Z = u2.Z
            }
        });
    end;
end;

function Apply(p18)
    -- upvalues: u1 (copy), Vip (copy)
    if u1.selectedPlayer then
        Vip:FireServer("Teleport", {
            Task = p18,
            ToPlayer = u1.selectedPlayer
        });
    end;
end;

function SelectPlayer(p19: userdata)
    -- upvalues: u1 (copy)
    if u1.selectedPlayer then
        u1.listFrame[u1.selectedPlayer.Name].Outline.Enabled = false;
    end;

    u1.functions.Post_SelectPlayer(p19);
    u1.listFrame[u1.selectedPlayer.Name].Outline.Enabled = true;
end;

u1.functions.SelectPlayer = SelectPlayer;
SelectPlayer(Players.LocalPlayer);
script.Parent.Goto.MouseButton1Click:Connect(function() -- Line: 193
    Apply("Goto");
end);
script.Parent.Bring.MouseButton1Click:Connect(function() -- Line: 197
    Apply("Bring");
end);
script.Parent.BringAll.MouseButton1Click:Connect(function() -- Line: 201
    -- upvalues: ConfirmationGui (copy)
    if ConfirmationGui.create("Are you sure you want to continue?\nThis teleports EVERYBODY in the server.") then
        Apply("BringAll");
    end;
end);
PositionOffsetMenu.Controls.Offset.MouseButton1Click:Connect(OffsetPlayer);