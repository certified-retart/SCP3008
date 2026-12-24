-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local PopupGuis = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PopupGuis");
local ConfirmationGui = require(PopupGuis.ConfirmationGui);
local SliderGui = require(PopupGuis.SliderGui);
local Employees = game.ReplicatedStorage.Employees;
local EmployeeTypes = script.Parent.EmployeeTypes;
game:GetService("MarketplaceService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
LocalPlayer:WaitForChild("PlayerGui");
require(LocalPlayer.PlayerScripts:WaitForChild("source").client.ServiceModule);
local u1 = false;
local u2 = false;
local u3 = 1;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local Camera = Instance.new("Camera");
Camera.FieldOfView = 50;
Camera.Parent = script.Parent.EmployeePreview;
script.Parent.EmployeePreview.CurrentCamera = Camera;

function ReturnImageFromBool(p7: boolean)
    return p7 and Vector2.new(50, 0) or Vector2.zero;
end;

function Fire(p8, p9)
    -- upvalues: Vip (copy)
    Vip:FireServer(p8, p9);
end;

function Apply()
    -- upvalues: u4 (ref), u1 (ref), u3 (ref), u2 (ref)
    if u4 then
        Fire("SpawnEmployee", {
            Type = u4.Name,
            Information = {
                SpawnRandomly = u1,
                SpawnAmount = u3,
                Hat = u2
            }
        });
    end;
end;

function UpdateSpawnAmount()
    -- upvalues: SliderGui (copy), u3 (ref)
    local v10 = SliderGui.create({
        name = "Spawn Amount",
        min = 1,
        max = 100,
        precision = 0
    }, u3);

    if v10 then
        if not tonumber(v10.Value or "nan") then
            return;
        end;

        v10.Value = math.clamp(v10.Value, 1, 100);
        v10.Value = math.round(v10.Value);
        u3 = v10.Value;
        script.Parent.EmployeeSettings.SpawnAmount.Input.Text = u3;
        script.Parent.EmployeePreview.SpawnButton.Text = u3 > 1 and ("Spawn %i"):format(u3) or "Spawn";
    end;
end;

function ToggleSpawnNear()
    -- upvalues: u1 (ref)
    u1 = not u1;
    script.Parent.EmployeeSettings.SpawnRandom.Input.ImageRectOffset = ReturnImageFromBool(u1);
end;

function ToggleHat()
    -- upvalues: u2 (ref)
    u2 = not u2;
    script.Parent.EmployeeSettings.Hat.Input.ImageRectOffset = ReturnImageFromBool(u2);
end;

script.Parent.EmployeeSettings.SpawnRandom.Input.Activated:Connect(ToggleSpawnNear);
script.Parent.EmployeeSettings.SpawnAmount.Input.Activated:Connect(UpdateSpawnAmount);
script.Parent.EmployeeSettings.Hat.Input.Activated:Connect(ToggleHat);
script.Parent.EmployeePreview.SpawnButton.Activated:Connect(Apply);
script.Parent.EmployeePreview.ClearButton.Activated:Connect(function() -- Line: 87
    -- upvalues: ConfirmationGui (copy)
    if ConfirmationGui.create("Are you sure you want to delete ALL employees?") then
        Fire("SpawnEmployee", {
            Clear = true
        });
    end;
end);

function ViewEmployee(p11)
    -- upvalues: u6 (ref), Camera (copy), u5 (ref)
    script.Parent.EmployeePreview.WorldModel:ClearAllChildren();
    local v12 = p11:Clone();
    local Magnitude = v12:GetExtentsSize().Magnitude;
    local BaseAi = v12:FindFirstChild("BaseAi");

    if BaseAi then
        BaseAi:Destroy();
    end;

    v12.Enemy.RootPart.Anchored = true;
    v12.Parent = script.Parent.EmployeePreview.WorldModel;
    local Decal = Instance.new("Decal");
    Decal.Name = "Face";
    Decal.Parent = v12:FindFirstChild("Head") or v12:FindFirstChild("HumanoidRootPart");
    local Animate = v12:FindFirstChild("Animate");
    local v13 = Animate and Animate.walk:FindFirstChildOfClass("Animation");

    if v13 then
        local AnimationId = v13.AnimationId;
        local Animation = Instance.new("Animation");
        Animation.AnimationId = AnimationId;
        local v14 = v12.Enemy:LoadAnimation(Animation);
        v14.Looped = true;
        v14:Play();
        v14:AdjustSpeed(0.4);
    end;

    local PrimaryPartCFrame = v12:GetPrimaryPartCFrame();
    local v15 = PrimaryPartCFrame * CFrame.new(0, -0.25, 0);
    u6 = CFrame.lookAt((PrimaryPartCFrame * CFrame.new(-Magnitude, Magnitude / 6, -Magnitude)).p, v15.p);
    Camera.CFrame = u6 * CFrame.new(0, -1, 0);
    u5 = v12;
end;

function SelectEmployee(p16)
    -- upvalues: u4 (ref), EmployeeTypes (copy)
    if u4 then
        EmployeeTypes[u4.Name].BackgroundColor3 = Color3.new(0, 0, 0);
    end;

    if u4 == p16 then
        u4 = nil;

        return;
    end;

    u4 = p16;
    EmployeeTypes[u4.Name].BackgroundColor3 = Color3.new(0.2, 0.2, 0.2);
    ViewEmployee(p16);
end;

function AddEmployee(p17)
    -- upvalues: EmployeeTypes (copy), Employees (copy)
    if not EmployeeTypes:FindFirstChild(p17.Name) then
        local u18 = script.Employee:Clone();
        u18.Name = p17.Name;
        u18.Text = p17.Name;
        u18.Parent = EmployeeTypes;
        u18.Activated:Connect(function() -- Line: 173
            -- upvalues: Employees (ref), u18 (copy)
            SelectEmployee(Employees[u18.Name]);
        end);
    end;
end;

for _, v in next, Employees:GetChildren() do
    AddEmployee(v);
end;

SelectEmployee(Employees.Employee);