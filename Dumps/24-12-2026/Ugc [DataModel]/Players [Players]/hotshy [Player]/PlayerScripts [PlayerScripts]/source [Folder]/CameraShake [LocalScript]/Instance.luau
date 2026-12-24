-- Decompiled with Potassium's decompiler.

local client = script.Parent:WaitForChild("client");
local Footstep = require(game:GetService("ReplicatedStorage").Modules.Footstep);
local Building = require(client:WaitForChild("Building"));
local ServiceModule = require(client:WaitForChild("ServiceModule"));
local InputFunctions = require(client:WaitForChild("InputFunctions"));
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local Camera = require(client:WaitForChild("Camera"));
local SettingFolder = ServiceModule.SettingFolder;
local workspace_CurrentCamera = workspace.CurrentCamera;
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait();
local Humanoid = u1:WaitForChild("Humanoid");
local HumanoidRootPart = u1:WaitForChild("HumanoidRootPart");
workspace_CurrentCamera.FieldOfView = Camera.settings.BaseFieldOfView;
local u2 = Vector3.new(0, 0, 0);
local u3 = 0;
local u4 = Vector3.new(0, 0, 0);
local u5 = 0;
local u6 = 0;
local Vector2_xAxis = Vector2.xAxis;
local u7 = Vector3.new(0, 0, 0);
local u8 = 0;
local u9 = 0;
local u10 = false;

function PlayFootstep()
    -- upvalues: Humanoid (ref), Footstep (copy), ServiceModule (copy)
    local TableFromMaterial = Footstep:GetTableFromMaterial(Humanoid.FloorMaterial);

    if not TableFromMaterial then
        return;
    end;

    local RandomSound = Footstep:GetRandomSound(TableFromMaterial);
    local Sound = Instance.new("Sound");
    Sound.Volume = 0.25;
    Sound.SoundGroup = game.SoundService.Master.Environment.Footsteps;
    Sound.SoundId = RandomSound;
    Sound.Parent = ServiceModule.RootPart;
    Sound:Play();
    task.wait(1);
    Sound:Destroy();
end;

function Step()
    -- upvalues: u10 (ref), InputFunctions (copy)
    if u10 == true then
        return;
    end;

    if InputFunctions.States.Sliding == true or InputFunctions.States.Crouching == true then
        return;
    end;

    task.spawn(function() -- Line: 60
        -- upvalues: u10 (ref)
        u10 = true;
        task.spawn(PlayFootstep);
        task.wait(0.2);
        u10 = false;
    end);
end;

local u11 = { "Running", "RunningNoPhysics" };

local function InWalkState() -- Line: 71
    -- upvalues: u11 (copy), ServiceModule (copy)
    return table.find(u11, ServiceModule.Humanoid:GetState().Name);
end;

local function clamp(p12) -- Line: 75
    return math.clamp(p12, 0, 1);
end;

function CameraStepped(p13)
    -- upvalues: Humanoid (ref), HumanoidRootPart (ref), u2 (ref), ServiceModule (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref), Camera (copy), u7 (ref), u8 (ref), InputFunctions (copy), u11 (copy), u9 (ref), UserInputService (copy), Vector2_xAxis (ref), SettingFolder (copy), Building (copy), workspace_CurrentCamera (copy)
    local v14 = p13 * 60;

    if not (Humanoid and HumanoidRootPart) then
        return;
    end;

    u2 = ServiceModule.RootPart.AssemblyLinearVelocity;
    u3 = u2.Magnitude;
    u4 = ServiceModule.RootPart.CFrame:VectorToObjectSpace(u2);
    u5 = u4.Y / 50 * v14;
    u6 = -u4.X / 2.5;
    local shakeProperties = Camera.shakeProperties;
    shakeProperties.EffectRotate = shakeProperties.EffectRotate / (1 + math.clamp(0.035 * v14, 0, 1));
    local shakeProperties2 = Camera.shakeProperties;
    shakeProperties2.EffectPosition = shakeProperties2.EffectPosition / (1 + math.clamp(0.055 * v14, 0, 1));
    u7 = u7:Lerp(Camera.settings.BaseOffset, (math.clamp(0.4 * v14, 0, 1)));
    u8 = ServiceModule:lerp(u8, Camera.settings.BaseRotation, (math.clamp(0.08 * v14, 0, 1)));
    Camera.settings.LerpBaseOffset = u7;

    if Camera.settings.WalkWobble.Y < -0.05 then
        Step();
    end;

    if ServiceModule.Humanoid.MoveDirection.Magnitude > 0 and InputFunctions.States.Sliding == false then
        if table.find(u11, ServiceModule.Humanoid:GetState().Name) then
            local settings = Camera.settings;
            settings.WalkFrame = settings.WalkFrame + math.clamp(0.015 * v14, 0, 1);
        else
            Camera.settings.WalkWobble = Camera.settings.WalkWobble / (1 + math.clamp(0.05 * v14, 0, 1));
        end;

        Camera.settings.IdleFrame = 0;
        local v15 = math.cos(Camera.settings.WalkFrame * Camera.shakeProperties.XSpeed) / Camera.shakeProperties.WalkXDamp;
        local v16 = math.sin(Camera.settings.WalkFrame * Camera.shakeProperties.YSpeed) / Camera.shakeProperties.WalkYDamp;
        Camera.settings.WalkWobble = Vector3.new(v15, v16, 0) * math.min(1, ServiceModule.Humanoid.MoveDirection.Magnitude / 1.4142135623730951);
        local settings = Camera.settings;
        local math_sin_ret = math.sin(Camera.settings.WalkFrame * Camera.shakeProperties.RotationSpeed);
        settings.CamAngle = math.rad(math_sin_ret) / Camera.shakeProperties.RotationDamp;
    else
        Camera.settings.IdleFrame = Camera.settings.IdleFrame + math.clamp(0.015 * v14, 0, 1);
        Camera.settings.WalkFrame = 0;
        local v17 = math.cos(Camera.settings.IdleFrame * 3.5) / 60;
        Camera.settings.IdleWobble = Vector3.new(0, v17, 0);
        Camera.settings.WalkWobble = Camera.settings.WalkWobble / (1 + math.clamp(0.05 * v14, 0, 1));
        local settings = Camera.settings;
        settings.CamAngle = settings.CamAngle / (1 + math.clamp(0.15 * v14, 0, 1));
    end;

    local EffectRotate = Camera.shakeProperties.EffectRotate;
    u9 = -UserInputService:GetMouseDelta().X / (Camera.shakeProperties.StrafeDamp + 0.2);
    local v18 = Vector2_xAxis:Lerp(Vector2.xAxis * (u9 + u6), (math.clamp(0.04 * v14, 0, 1)));

    if Vector2_xAxis ~= Vector2_xAxis then
        v18 = Vector2.xAxis * (u9 + u6);
    end;

    Vector2_xAxis = v18;
    local v19 = Camera.settings.CamAngle + math.rad(u8) + math.rad(Vector2_xAxis.X);

    if SettingFolder:GetAttribute("CameraShake") then
        Humanoid.CameraOffset = Humanoid.CameraOffset:Lerp(u7 + (Building:IsHolding() and Vector3.new(0, 0, 0) or Camera.settings.IdleWobble) + Camera.settings.WalkWobble + Camera.shakeProperties.EffectPosition, (math.clamp(0.2 * v14, 0, 1)));
        local v20 = workspace_CurrentCamera;
        v20.CFrame = v20.CFrame * (CFrame.Angles(0, 0, v19) * CFrame.Angles(EffectRotate.X, EffectRotate.Y, EffectRotate.Z));

        return;
    end;

    Humanoid.CameraOffset = Humanoid.CameraOffset:Lerp(u7, (math.clamp(0.2 * v14, 0, 1)));
    local v21 = workspace_CurrentCamera;
    v21.CFrame = v21.CFrame * CFrame.Angles(0, 0, 0);
end;

RunService:BindToRenderStep("3008RenderStep", Enum.RenderPriority.Camera.Value + 1, CameraStepped);
LocalPlayer.CharacterAdded:Connect(function(p22) -- Line: 153
    -- upvalues: u1 (ref), Humanoid (ref), HumanoidRootPart (ref)
    u1 = p22;
    Humanoid = p22:WaitForChild("Humanoid");
    HumanoidRootPart = p22:WaitForChild("HumanoidRootPart");
end);