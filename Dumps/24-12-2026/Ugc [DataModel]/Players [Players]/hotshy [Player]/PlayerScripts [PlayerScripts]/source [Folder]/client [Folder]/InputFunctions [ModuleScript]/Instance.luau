-- Decompiled with Potassium's decompiler.

game:GetService("UserInputService");
local Lighting = game:GetService("Lighting");
local ServiceModule = require(script.Parent.ServiceModule);
local Cursor = require(script.Parent.Cursor);
local Camera = require(script.Parent.Camera);
require(script.Parent.DeathScreen);
local PlayerInfoDetection = require(script.Parent.PlayerInfoDetection);
local Building = require(script.Parent.Building);
local u1 = {};
Parameters = RaycastParams.new();
Parameters.FilterDescendantsInstances = { ServiceModule.Character };
Parameters.FilterType = Enum.RaycastFilterType.Exclude;
local script_ShoveEffects = require(script.ShoveEffects);
local u2 = 0;
local script_WhistlingHighlighting = require(script.WhistlingHighlighting);
local u3 = 0;
local Crosshair = ServiceModule.PlayerGui:WaitForChild("Crosshair");
local ZoomDOF = Lighting.ZoomDOF;
local u4 = 200;
local u5 = 200;
local u6 = 0;
local u7 = 0;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterDescendantsInstances = { ServiceModule.Camera, workspace.GameObjects.Physical.Players };
u1.AntiPlayerRay = RaycastParams_new_ret;

function CreateClip(p8: number, p9: string)
    local Animation = Instance.new("Animation");
    Animation.Name = p9;
    Animation.AnimationId = ("rbxassetid://%i"):format(p8);
    Animation.Parent = script;

    return Animation;
end;

function u1.LoadAnimations(p10) -- Line: 48
    -- upvalues: ServiceModule (copy), u1 (copy)
    if not ServiceModule.Humanoid then
        return;
    end;

    local v11 = ServiceModule.Humanoid:FindFirstChildOfClass("Animator");

    if not v11 then
        return;
    end;

    repeat
        task.wait();
    until v11:IsDescendantOf(workspace);

    task.wait(0.2);

    for i, v in pairs(u1.Animations) do
        local v12 = v11:LoadAnimation(v);
        v12.Name = v.Name;
        u1.AnimationTracks[i] = v12;
    end;
end;

u1.Animations = {
    Run = CreateClip(10398343100, "run"),
    Crouch = CreateClip(10398199085, "crouch"),
    Shove = CreateClip(10398392102, "shove"),
    LeftSlide = CreateClip(10398437809, "leftslide"),
    RightSlide = CreateClip(10398440171, "rightslide"),
    SlideRollEnd = CreateClip(10398525631, "sliderollend"),
    SlideEnd = CreateClip(10398590706, "slideend")
};
u1.AnimationTracks = {};
local Quint = Enum.EasingStyle.Quint;
local Circular = Enum.EasingStyle.Circular;
u1.CanSlide = true;
u1.CurrentState = "Walking";
u1.States = {
    CannotRun = false,
    Running = false,
    VisualizeRun = false,
    Sliding = false,
    Crouching = false,
    Zooming = false,
    LowHealth = false,
    SeverelyInjured = false
};
u1.SlideContent = {
    MaxForce = 1,
    Power = 0
};
u1.LowHealthSong = nil;
u1.Properties = {
    SlidingPower = 36,
    RunningSpeed = 18,
    WalkingSpeed = 12,
    CrouchingSpeed = 8
};
u1.RunWatch = nil;
u1.SlideWatch = nil;
u1.CrouchWatch = nil;
u1.ZoomWatch = nil;

function u1.PushEmployee(p13: userdata) -- Line: 117
    -- upvalues: Building (copy), ServiceModule (copy), u2 (ref), PlayerInfoDetection (copy), u1 (copy), script_ShoveEffects (copy)
    if Building:IsHolding() or ServiceModule.ServerSettings.TimeSettings:GetAttribute("Night") == false then
        return;
    end;

    if tick() <= u2 + 4 then
        return;
    end;

    if not p13 then
        local HumanoidAtCrosshair = Building:GetHumanoidAtCrosshair();

        if not HumanoidAtCrosshair then
            return;
        end;

        p13 = HumanoidAtCrosshair.Humanoid;
    end;

    if not p13:IsDescendantOf(workspace.GameObjects.Physical.Employees) then
        return;
    end;

    u2 = tick();
    local Remotes, _ = ServiceModule:GetRemotes();
    local v14, _ = Remotes:InvokeServer("ShoveEmployee", {
        Humanoid = p13
    });

    if not v14 then
        return;
    end;

    PlayerInfoDetection:UpdateShove();
    u1.AnimationTracks.Shove:Play();
    script_ShoveEffects:Effect();
end;

function u1.Whistle() -- Line: 144
    -- upvalues: u3 (ref), ServiceModule (copy), script_WhistlingHighlighting (copy)
    if tick() <= u3 + 15 then
        return;
    end;

    u3 = tick();
    local Remotes, _ = ServiceModule:GetRemotes();
    local v15, u16 = Remotes:InvokeServer("Whistle");

    if not v15 then
        return;
    end;

    task.defer(function() -- Line: 153
        -- upvalues: u16 (copy), script_WhistlingHighlighting (ref)
        local v17 = {};

        for _, v in u16.NearbyPlayers do
            table.insert(v17, v);
        end;

        for _, v in u16.NearbyEmployees do
            table.insert(v17, v);
        end;

        script_WhistlingHighlighting:ShowHighlightsDistance(v17);
    end);
    task.defer(function() -- Line: 160
        -- upvalues: ServiceModule (ref)
        local v18 = ServiceModule.ServerSettings.StorageFolder.EchoLocationPart:Clone();
        v18.CFrame = CFrame.new(ServiceModule.Camera.CFrame.Position);
        v18.Name = "EchoLocation";
        v18.Parent = ServiceModule.Camera;
        ServiceModule:Tween(v18, {
            Size = Vector3.new(1024, 1024, 1024)
        }, 3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        ServiceModule:Tween(v18, {
            Transparency = 1
        }, 3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        task.wait(5);
        v18:Destroy();
    end);
end;

function SetHumanoidSpeeds(p19, p20, p21)
    -- upvalues: u1 (copy), ServiceModule (copy)
    local v22 = p20 or 12;
    u1.Properties.RunningSpeed = p19 or 18;
    u1.Properties.WalkingSpeed = v22;
    u1.Properties.CrouchingSpeed = p21 or 8;

    if u1.CurrentState ~= "Crouching" then
        local _ = u1.CurrentState == "Running";
    end;

    ServiceModule.Humanoid.WalkSpeed = v22;
end;

function u1.HealPlayer() -- Line: 197
    -- upvalues: u1 (copy), Camera (copy)
    u1.States.CannotRun = false;
    Camera:SetProperties();
end;

function u1.TurnOnLowHealth() -- Line: 203
    -- upvalues: u1 (copy), Camera (copy), ServiceModule (copy), Lighting (copy)
    if u1.States.Running then
        u1.StopRun();
    end;

    if u1.States.LowHealth then
        return;
    end;

    u1.States.CannotRun = true;
    u1.States.LowHealth = true;
    Camera:SetProperties({
        StrafeDamp = 3.5,
        WalkXDamp = 2.5,
        WalkYDamp = 3,
        RotationSpeed = 5,
        XSpeed = 5,
        YSpeed = 10
    });
    SetHumanoidSpeeds(nil, 8, 4);
    ServiceModule:Tween(Lighting.LowHealth_CC, {
        Enabled = true,
        Saturation = -1
    }, 1);
    ServiceModule:Tween(Lighting.LowHealth_Dof, {
        Enabled = true,
        FarIntensity = 0.5
    }, 1);
    ServiceModule:Tween(ServiceModule.HurtGui.LowHealth_Overlay, {
        Visible = true,
        ImageTransparency = 0.4,
        Size = UDim2.fromScale(1.2, 1.2)
    }, 1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    ServiceModule:Tween(ServiceModule.SoundService.Master.LowHealthMuffle, {
        Enabled = true,
        HighGain = -80,
        LowGain = 5,
        MidGain = -80
    }, 2);
    ServiceModule:Tween(ServiceModule.SoundService.Master.LowHealthReverb, {
        Enabled = true,
        DryLevel = -80,
        WetLevel = -20,
        DecayTime = 0.4
    }, 2);
    local Attribute = ServiceModule.ServerSettings.TimeSettings:GetAttribute("Night");

    if ServiceModule.Humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
        local v23;

        if Attribute then
            v23 = ServiceModule.SoundFolder.GameSoundtrack.LowHealthNight;
        else
            v23 = ServiceModule.SoundFolder.GameSoundtrack.LowHealthNight;
        end;

        u1.LowHealthSong = v23;

        if not u1.LowHealthSong.IsPlaying then
            u1.LowHealthSong:Play();
        end;
    end;
end;

function u1.SevereInjury() -- Line: 236
    -- upvalues: u1 (copy), ServiceModule (copy)
    u1.States.CannotRun = true;
    u1.States.SeverelyInjured = true;
    ServiceModule.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false);
end;

function u1.TurnOffLowHealth() -- Line: 242
    -- upvalues: u1 (copy), Camera (copy), ServiceModule (copy), Lighting (copy)
    if not u1.States.LowHealth then
        return;
    end;

    if not u1.States.SeverelyInjured then
        u1.HealPlayer();
    end;

    u1.States.LowHealth = false;
    Camera:SetProperties();
    SetHumanoidSpeeds();
    ServiceModule:Tween(Lighting.LowHealth_CC, {
        Enabled = false,
        Saturation = 0
    }, 1);
    ServiceModule:Tween(Lighting.LowHealth_Dof, {
        Enabled = false,
        FarIntensity = 0
    }, 1);
    ServiceModule:Tween(ServiceModule.HurtGui.LowHealth_Overlay, {
        Visible = false,
        ImageTransparency = 1,
        Size = UDim2.fromScale(1.4, 1.4)
    }, 1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
    ServiceModule:Tween(ServiceModule.SoundService.Master.LowHealthMuffle, {
        Enabled = false,
        HighGain = 0,
        LowGain = 0,
        MidGain = 0
    }, 2);
    ServiceModule:Tween(ServiceModule.SoundService.Master.LowHealthReverb, {
        Enabled = false,
        DryLevel = 0,
        WetLevel = -80,
        DecayTime = 1
    }, 2);

    if u1.LowHealthSong then
        u1.LowHealthSong:Stop();
    end;
end;

function u1.HealSevereInjury() -- Line: 269
    -- upvalues: u1 (copy)
    if not u1.States.LowHealth then
        u1.HealPlayer();
    end;

    u1.States.SeverelyInjured = false;
end;

function u1.UpdateRun() -- Line: 278
    -- upvalues: u1 (copy)
    if u1.GetVelocity().Magnitude > 12 then
        u1.StartVisualizeRun();

        return;
    end;

    u1.StopVisualizeRun();
end;

function u1.UpdateSlide(p24) -- Line: 286
    -- upvalues: ServiceModule (copy), u1 (copy), Camera (copy)
    local v25 = p24 * 60;
    local v26 = ServiceModule.RootPart.CFrame:VectorToObjectSpace(ServiceModule.Humanoid.MoveDirection);
    local v27 = ServiceModule.RootPart.CFrame.RightVector:Dot(u1.GetVelocity()) / 24;
    local math_abs_ret = math.abs(v27);
    local math_clamp_ret = math.clamp(v26.Magnitude, 0.1, u1.SlideContent.MaxForce);
    u1.SlideContent.MaxForce = ServiceModule:lerp(u1.SlideContent.MaxForce, math_clamp_ret, 0.04 * v25);
    u1.SlideContent.Force.Velocity = ServiceModule.RootPart.CFrame.LookVector * u1.Properties.SlidingPower * u1.SlideContent.MaxForce * u1.SlideContent.Power;
    local v28 = workspace:Raycast(ServiceModule.RootPart.Position, Vector3.new(-0, -6, -0), u1.AntiPlayerRay);
    local v29;

    if v28 then
        local v30 = 1 + ServiceModule.RootPart.CFrame:VectorToObjectSpace(v28.Normal).Z / 12;
        v29 = math.max(v30, 0.5);
    else
        v29 = 1;
    end;

    u1.SlideContent.Power = math.clamp(u1.SlideContent.Power / v29 / (math_abs_ret + 1 + 0.02 * v25), 0, 1.33);
    Camera.settings.BaseRotation = u1.SlideContent.BaseRotation * u1.SlideContent.MaxForce;
    u1.SlideContent.Animation:AdjustSpeed((math.max(0.05, u1.SlideContent.Power)));

    if u1.SlideContent.Force.Velocity.Magnitude <= 0.3 or (ServiceModule.RootPart.AssemblyLinearVelocity.Magnitude < 0.3 or u1.SlideContent.Power <= 0.1) then
        u1.StopSlide();
    end;
end;

function u1.UpdateCrouch() -- Line: 314
    -- upvalues: u1 (copy)
    local Magnitude = u1.GetVelocity().Magnitude;
    u1.AnimationTracks.Crouch:AdjustSpeed((math.max(0.001, Magnitude / u1.Properties.CrouchingSpeed)));
end;

function u1.UpdateZoom() -- Line: 319
    -- upvalues: ServiceModule (copy), u4 (ref), u5 (ref)
    local v31 = ServiceModule.Camera:ViewportPointToRay(ServiceModule.Camera.ViewportSize.X / 2, ServiceModule.Camera.ViewportSize.Y / 2);
    local v32 = workspace:Raycast(v31.Origin, v31.Direction * 1000, Parameters);

    if not v32 then
        return;
    end;

    local Distance = v32.Distance;
    u4 = Distance;
    u5 = Distance / 4;
end;

function u1.Update() -- Line: 329
    -- upvalues: ZoomDOF (copy), ServiceModule (copy), u4 (ref), u5 (ref), u6 (ref), u7 (ref)
    ZoomDOF.FocusDistance = ServiceModule:lerp(ZoomDOF.FocusDistance, u4, 0.2);
    ZoomDOF.InFocusRadius = ServiceModule:lerp(ZoomDOF.InFocusRadius, u5, 0.2);
    ZoomDOF.NearIntensity = ServiceModule:lerp(ZoomDOF.NearIntensity, u6, 0.5);
    ZoomDOF.FarIntensity = ServiceModule:lerp(ZoomDOF.FarIntensity, u7, 0.5);
end;

function u1.StartRun() -- Line: 339
    -- upvalues: ServiceModule (copy), u1 (copy), Quint (copy)
    if ServiceModule.Humanoid:GetAttribute("Energy") <= 0 then
        return;
    end;

    if u1.States.CannotRun then
        return;
    end;

    if u1.States.Sliding == true then
        u1.StopSlide();
    end;

    u1.StopCrouch();
    u1.States.Running = true;
    ServiceModule:Tween(ServiceModule.Humanoid, {
        HipHeight = 2,
        WalkSpeed = u1.Properties.RunningSpeed
    }, 0.5, Quint, Enum.EasingDirection.Out);
    u1.RunWatch = ServiceModule.RunService.Heartbeat:Connect(u1.UpdateRun);
end;

function u1.StartVisualizeRun() -- Line: 353
    -- upvalues: u1 (copy), Camera (copy), ServiceModule (copy), Quint (copy)
    if u1.States.VisualizeRun == true then
        return;
    end;

    u1.CurrentState = "Running";
    u1.StopZoom();
    u1.States.VisualizeRun = true;
    u1.AnimationTracks.Run:Play(0.3);
    Camera:SetProperties({
        StrafeDamp = 2,
        WalkXDamp = 2,
        WalkYDamp = 2
    });
    ServiceModule:Tween(ServiceModule.Camera, {
        FieldOfView = u1:ClampFov(u1:GetFov() / 0.9)
    }, 0.8, Quint, Enum.EasingDirection.Out);
end;

function u1.StopRun() -- Line: 364
    -- upvalues: u1 (copy), ServiceModule (copy), Quint (copy)
    if u1.States.Crouching == true then
        return;
    end;

    u1.StopZoom();
    u1.States.Running = false;
    ServiceModule:Tween(ServiceModule.Humanoid, {
        WalkSpeed = u1.Properties.WalkingSpeed
    }, 0.5, Quint, Enum.EasingDirection.Out);

    if u1.RunWatch then
        u1.RunWatch:Disconnect();
    end;

    u1.StopVisualizeRun();
end;

function u1.StopVisualizeRun() -- Line: 374
    -- upvalues: u1 (copy), ServiceModule (copy), Camera (copy), Quint (copy)
    if u1.States.VisualizeRun == false then
        return;
    end;

    u1.CurrentState = "Walking";
    u1.States.VisualizeRun = false;
    local AssemblyLinearVelocity = ServiceModule.RootPart.AssemblyLinearVelocity;
    u1.AnimationTracks.Run:Stop((AssemblyLinearVelocity - Vector3.new(0, 1, 0) * AssemblyLinearVelocity.Y).Magnitude >= 2 and 0.33 or 0.15);
    Camera:SetProperties();
    ServiceModule:Tween(ServiceModule.Camera, {
        FieldOfView = u1:ClampFov(u1:GetFov())
    }, 0.8, Quint, Enum.EasingDirection.Out);
end;

function u1.ToggleRun() -- Line: 385
    -- upvalues: u1 (copy)
    if u1.States.Running == true then
        u1.StopRun();

        return;
    end;

    u1.StartRun();
end;

function u1.StartSlide() -- Line: 395
    -- upvalues: ServiceModule (copy), u1 (copy), Camera (copy), Quint (copy)
    if ServiceModule.Humanoid:GetAttribute("Energy") <= 0 then
        return;
    end;

    if ServiceModule.Humanoid.FloorMaterial == Enum.Material.Air or (u1.States.Running == false or (u1.CanSlide == false or u1.GetVelocity().Magnitude < 12)) then
        return;
    end;

    u1.CurrentState = "Sliding";
    task.spawn(function() -- Line: 399
        -- upvalues: u1 (ref), ServiceModule (ref), Camera (ref), Quint (ref)
        u1.StopRun();
        u1.StopCrouch();
        u1.SlideContent.Power = 1;
        u1.SlideContent.MaxForce = 1;
        u1.CanSlide = false;
        u1.States.Sliding = true;
        local _, v33 = ServiceModule:GetRemotes();

        if v33 then
            v33:FireServer("DecreaseStat", {
                Stats = {
                    Energy = 3 * ((1 - ServiceModule.Humanoid:GetAttribute("Energy") / ServiceModule.Humanoid:GetAttribute("MaxEnergy")) * 2.75)
                }
            });
        end;

        local v34 = math.random(0, 1) == 0;
        local v35;

        if v34 then
            v35 = u1.AnimationTracks.LeftSlide;
        else
            v35 = u1.AnimationTracks.RightSlide;
        end;

        u1.SlideContent.Animation = v35;
        u1.SlideContent.Animation:Play(0.25);
        ServiceModule.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false);
        Camera.settings.BaseOffset = Vector3.new(-0, -3.4, -0);
        u1.SlideContent.BaseRotation = v34 and -5 or 5;
        ServiceModule:Tween(ServiceModule.Camera, {
            FieldOfView = u1:ClampFov(u1:GetFov() / 0.87)
        }, 1.2, Quint, Enum.EasingDirection.Out);
        ServiceModule.RootPart.Slide:Play();
        u1.SlideContent.Force = Instance.new("BodyVelocity");
        u1.SlideContent.Force.Name = "SlideVelocity";
        u1.SlideContent.Force.MaxForce = Vector3.new(22500, 0, 22500);
        u1.SlideContent.Force.Velocity = ServiceModule.RootPart.CFrame.LookVector * u1.Properties.SlidingPower;
        u1.SlideContent.Force.Parent = ServiceModule.RootPart;
        u1.SlideWatch = ServiceModule.RunService.Heartbeat:Connect(u1.UpdateSlide);
    end);
end;

function u1.StopSlide() -- Line: 437
    -- upvalues: u1 (copy), ServiceModule (copy), Quint (copy), Camera (copy)
    if u1.SlideWatch then
        u1.SlideWatch:Disconnect();
    end;

    u1.CurrentState = u1.States.Running and "Running" or "Walking";

    if u1.GetVelocity().Magnitude > 12 then
        u1.AnimationTracks.SlideRollEnd:Play(0.15);
    else
        u1.AnimationTracks.SlideEnd:Play(0.2, 0.8);
    end;

    if u1.SlideContent.Force then
        u1.SlideContent.Force:Destroy();
    end;

    if u1.SlideContent.Animation then
        u1.SlideContent.Animation:Stop(0.4);
    end;

    ServiceModule:Tween(ServiceModule.Camera, {
        FieldOfView = u1:ClampFov(u1:GetFov())
    }, 0.8, Quint, Enum.EasingDirection.Out);
    Camera.settings.BaseOffset = Camera.settings.DefaultBaseOffset;
    Camera.settings.BaseRotation = 0;
    u1.SlideContent.Power = 0;
    u1.SlideContent.MaxForce = 0;
    u1.States.Sliding = false;
    task.spawn(function() -- Line: 465
        -- upvalues: ServiceModule (ref), u1 (ref)
        task.wait(0.2);
        ServiceModule.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
        task.wait(1.5);
        u1.CanSlide = true;
    end);
end;

function u1.StartCrouch() -- Line: 475
    -- upvalues: u1 (copy), Camera (copy), ServiceModule (copy), Quint (copy)
    if u1.States.Sliding == true then
        return;
    end;

    u1.CurrentState = "Crouching";
    u1.States.Running = false;
    u1.StopRun();
    u1.StopVisualizeRun();
    u1.States.Crouching = true;
    Camera:SetProperties({
        StrafeDamp = 3,
        WalkXDamp = 2.5,
        WalkYDamp = 6,
        RotationSpeed = 5,
        XSpeed = 5,
        YSpeed = 10
    });
    u1.AnimationTracks.Crouch:Play(0.3);
    ServiceModule:Tween(ServiceModule.Camera, {
        FieldOfView = u1:ClampFov(u1:GetFov() / 1.1)
    }, 0.8, Quint, Enum.EasingDirection.Out);
    ServiceModule:Tween(ServiceModule.Humanoid, {
        HipHeight = 0.35,
        WalkSpeed = u1.Properties.CrouchingSpeed
    }, 0.5, Quint, Enum.EasingDirection.Out);
    u1.CrouchWatch = ServiceModule.RunService.Heartbeat:Connect(u1.UpdateCrouch);
end;

function u1.StopCrouch() -- Line: 491
    -- upvalues: ServiceModule (copy), u1 (copy), Camera (copy), Quint (copy)
    local v36 = workspace:Raycast(ServiceModule.RootPart.Position, Vector3.new(0, 4, 0), u1.AntiPlayerRay);

    if v36 and v36.Instance.CanCollide then
        return;
    end;

    u1.CurrentState = u1.States.Running and "Running" or "Walking";
    u1.StopRun();
    u1.States.Crouching = false;

    if u1.States.LowHealth == true then
        Camera:SetProperties({
            StrafeDamp = 3.5,
            WalkXDamp = 2.5,
            WalkYDamp = 3,
            RotationSpeed = 5,
            XSpeed = 5,
            YSpeed = 10
        });
    else
        Camera:SetProperties();
    end;

    u1.AnimationTracks.Crouch:Stop(0.3);
    ServiceModule:Tween(ServiceModule.Camera, {
        FieldOfView = u1:ClampFov(u1:GetFov())
    }, 0.8, Quint, Enum.EasingDirection.Out);
    ServiceModule:Tween(ServiceModule.Humanoid, {
        HipHeight = 2,
        WalkSpeed = u1.Properties.WalkingSpeed
    }, 0.5, Quint, Enum.EasingDirection.Out);

    if u1.CrouchWatch then
        u1.CrouchWatch:Disconnect();
    end;
end;

function u1.ToggleCrouch() -- Line: 513
    -- upvalues: u1 (copy)
    if u1.States.Crouching == false then
        u1.StartCrouch();

        return;
    end;

    u1.StopCrouch();
end;

function u1.StartZoom() -- Line: 523
    -- upvalues: Building (copy), ServiceModule (copy), Circular (copy), Crosshair (copy), u1 (copy), u7 (ref), u6 (ref), ZoomDOF (copy)
    if Building:IsHolding() then
        return;
    end;

    ServiceModule:Tween(ServiceModule.Camera, {
        FieldOfView = 35
    }, 0.5, Circular, Enum.EasingDirection.Out);
    ServiceModule:Tween(Crosshair.ZoomVignette, {
        Visible = true,
        ImageTransparency = 0.7
    }, 0.55, Circular, Enum.EasingDirection.Out);
    u1.ZoomWatch = ServiceModule.RunService.Heartbeat:Connect(u1.UpdateZoom);
    u7 = 0.75;
    u6 = 0.22;
    ZoomDOF.Enabled = true;
end;

function u1.StopZoom() -- Line: 534
    -- upvalues: ServiceModule (copy), u1 (copy), Circular (copy), Crosshair (copy), u7 (ref), u6 (ref), ZoomDOF (copy)
    ServiceModule:Tween(ServiceModule.Camera, {
        FieldOfView = u1:GetFov()
    }, 0.5, Circular, Enum.EasingDirection.Out);
    ServiceModule:Tween(Crosshair.ZoomVignette, {
        Visible = false,
        ImageTransparency = 1
    }, 0.55, Circular, Enum.EasingDirection.Out);

    if u1.ZoomWatch ~= nil then
        u1.ZoomWatch:Disconnect();
    end;

    u7 = 0;
    u6 = 0;
    ZoomDOF.Enabled = false;
end;

function u1.DetermineCrouch() -- Line: 547
    -- upvalues: u1 (copy)
    if u1.States.Running == true then
        u1.StartSlide();

        return;
    end;

    u1.ToggleCrouch();
end;

function u1.GetFov(p37) -- Line: 555
    -- upvalues: ServiceModule (copy)
    return ServiceModule.PlayerInfo.Settings:GetAttribute("FieldOfView");
end;

function u1.ClampFov(p38: table, p39: number) -- Line: 559
    return math.clamp(p39, 50, 120);
end;

function u1.GetVelocity() -- Line: 563
    -- upvalues: ServiceModule (copy)
    local AssemblyLinearVelocity = ServiceModule.RootPart.AssemblyLinearVelocity;

    return AssemblyLinearVelocity - Vector3.new(0, 1, 0) * AssemblyLinearVelocity.Y;
end;

u1:LoadAnimations();

function CharacterAdded(p40: userdata)
    -- upvalues: ServiceModule (copy), u1 (copy), Cursor (copy)
    while p40.Parent and not p40:IsDescendantOf(workspace) do
        p40.AncestryChanged:Wait();
    end;

    if p40 ~= ServiceModule.LocalPlayer.Character then
        return;
    end;

    p40:WaitForChild("Humanoid");
    u1:LoadAnimations();
    Parameters.FilterDescendantsInstances = { p40 };
    Cursor.LockCursor();
    p40.Humanoid.Died:Connect(u1.TurnOffLowHealth);
end;

ServiceModule.LocalPlayer.CharacterAdded:Connect(CharacterAdded);
ServiceModule.RunService.Heartbeat:Connect(u1.Update);

return u1;