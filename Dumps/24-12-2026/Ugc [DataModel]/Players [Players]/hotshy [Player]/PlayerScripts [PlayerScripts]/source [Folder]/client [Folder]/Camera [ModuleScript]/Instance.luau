-- Decompiled with Potassium's decompiler.

local u1 = {
    settings = {
        WalkFrame = 0,
        IdleFrame = 0,
        WalkWobble = Vector3.new(0, 0, 0),
        IdleWobble = Vector3.new(0, 0, 0),
        HumanoidVelocity = Vector3.new(0, 0, 0),
        CamAngle = 0,
        XVelocity = 0,
        YVelocity = Vector3.new(0, 0, 0),
        BaseFieldOfView = 90,
        LerpedFieldOfView = 90,
        DefaultBaseOffset = Vector3.new(0, -0.333, 0),
        BaseOffset = Vector3.new(0, -0.2, 0),
        BaseRotation = 0
    },
    shakeProperties = {
        EffectRotate = Vector3.new(0, 0, 0),
        EffectPosition = Vector3.new(0, 0, 0),
        WalkXDamp = 9,
        WalkYDamp = 13,
        RotationDamp = 2,
        RotationSpeed = 8,
        XSpeed = 8,
        YSpeed = 16,
        StrafeDamp = 4,
        Matrix = CFrame.identity
    }
};

function u1.SetProperties(p2, p3) -- Line: 41
    -- upvalues: u1 (copy)
    local v4 = p3 or {};
    u1.shakeProperties.WalkXDamp = v4.WalkXDamp or 9;
    u1.shakeProperties.WalkYDamp = v4.WalkYDamp or 13;
    u1.shakeProperties.RotationDamp = v4.RotationDamp or 2;
    u1.shakeProperties.RotationSpeed = v4.RotationSpeed or 8;
    u1.shakeProperties.XSpeed = v4.XSpeed or 8;
    u1.shakeProperties.YSpeed = v4.YSpeed or 16;
    u1.shakeProperties.StrafeDamp = v4.StrafeDamp or 4;
end;

function u1.GetSettings(p5) -- Line: 52
    -- upvalues: u1 (copy)
    return u1.settings;
end;

function u1.ImpulseCameraPosition(p6, p7) -- Line: 56
    -- upvalues: u1 (copy)
    local shakeProperties = u1.shakeProperties;
    shakeProperties.EffectPosition = shakeProperties.EffectPosition + p7;
end;

function u1.ImpulseCameraRotation(p8, p9) -- Line: 60
    -- upvalues: u1 (copy)
    local shakeProperties = u1.shakeProperties;
    shakeProperties.EffectRotate = shakeProperties.EffectRotate + p9;
end;

return u1;