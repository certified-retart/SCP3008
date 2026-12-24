-- Decompiled with Potassium's decompiler.

local u1 = {
    idle = { {
            id = 10395873198,
            weight = 9
        }, {
            id = 10395880791,
            weight = 1
        } },
    walk = { {
            id = 10395885007,
            weight = 10
        } },
    run = { {
            id = 0,
            weight = 10
        } },
    jump = { {
            id = 10395882043,
            weight = 10
        } },
    fall = { {
            id = 10395874518,
            weight = 10
        } },
    climb = { {
            id = 10395875430,
            weight = 10
        } },
    sit = { {
            id = 10395883263,
            weight = 10
        } },
    toolnone = { {
            id = 10395886509,
            weight = 10
        } },
    toolslash = { {
            id = 10350669917,
            weight = 10
        } },
    toollunge = { {
            id = 10350671897,
            weight = 10
        } },
    wave = { {
            id = 10395897594,
            weight = 10
        } },
    point = { {
            id = 10395896574,
            weight = 10
        } },
    dance1 = { {
            id = 10395891639,
            weight = 10
        } },
    dance2 = { {
            id = 10395899659,
            weight = 10
        } },
    dance3 = { {
            id = 10395894203,
            weight = 10
        } },
    laugh = { {
            id = 10395895305,
            weight = 10
        } },
    cheer = { {
            id = 10395907352,
            weight = 10
        } }
};
local u2 = { "dance1", "dance2", "dance3" };
local u3 = {
    wave = false,
    point = false,
    dance1 = true,
    dance2 = true,
    dance3 = true,
    laugh = false,
    cheer = false
};
local script_Parent = script.Parent;
local Humanoid = script_Parent:WaitForChild("Humanoid");
local u4 = "Standing";
local _, _ = pcall(function() -- Line: 60
    return UserSettings():IsUserFeatureEnabled("UserEmoteToRunThresholdChange");
end);
local success, result = pcall(function() -- Line: 67
    return UserSettings():IsUserFeatureEnabled("UserPlayEmoteByIdAnimTrackReturn2");
end);
local u5 = success and result;
local u6 = false;
local u7 = "";
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = 1;
local u12 = {};

function configureAnimationSet(u13, u14)
    -- upvalues: u12 (copy)
    if u12[u13] ~= nil then
        for _, v in pairs(u12[u13].connections) do
            v:disconnect();
        end;
    end;

    u12[u13] = {};
    u12[u13].count = 0;
    u12[u13].totalWeight = 0;
    u12[u13].connections = {};
    local v15 = script:FindFirstChild(u13);

    if v15 ~= nil then
        table.insert(u12[u13].connections, v15.ChildAdded:connect(function(p16) -- Line: 102
            -- upvalues: u13 (copy), u14 (copy)
            configureAnimationSet(u13, u14);
        end));
        table.insert(u12[u13].connections, v15.ChildRemoved:connect(function(p17) -- Line: 103
            -- upvalues: u13 (copy), u14 (copy)
            configureAnimationSet(u13, u14);
        end));
        local v18 = 1;

        for _, child in pairs(v15:GetChildren()) do
            if child:IsA("Animation") then
                table.insert(u12[u13].connections, child.Changed:connect(function(p19) -- Line: 107
                    -- upvalues: u13 (copy), u14 (copy)
                    configureAnimationSet(u13, u14);
                end));
                u12[u13][v18] = {};
                u12[u13][v18].anim = child;
                local Weight = child:FindFirstChild("Weight");

                if Weight == nil then
                    u12[u13][v18].weight = 1;
                else
                    u12[u13][v18].weight = Weight.Value;
                end;

                u12[u13].count = u12[u13].count + 1;
                u12[u13].totalWeight = u12[u13].totalWeight + u12[u13][v18].weight;
                v18 = v18 + 1;
            end;
        end;
    end;

    if u12[u13].count <= 0 then
        for i, v in pairs(u14) do
            u12[u13][i] = {};
            u12[u13][i].anim = Instance.new("Animation");
            u12[u13][i].anim.Name = u13;
            u12[u13][i].anim.AnimationId = "rbxassetid://" .. tostring(v.id);
            u12[u13][i].weight = v.weight;
            u12[u13].count = u12[u13].count + 1;
            u12[u13].totalWeight = u12[u13].totalWeight + v.weight;
        end;
    end;
end;

function scriptChildModified(p20)
    -- upvalues: u1 (copy)
    local v21 = u1[p20.Name];

    if v21 ~= nil then
        configureAnimationSet(p20.Name, v21);
    end;
end;

script.ChildAdded:connect(scriptChildModified);
script.ChildRemoved:connect(scriptChildModified);
local v22;

if Humanoid then
    v22 = Humanoid:FindFirstChildOfClass("Animator");
else
    v22 = nil;
end;

if v22 then
    local PlayingAnimationTracks = v22:GetPlayingAnimationTracks();

    for _, v in ipairs(PlayingAnimationTracks) do
        v:Stop(0);
        v:Destroy();
    end;
end;

for i, v in pairs(u1) do
    configureAnimationSet(i, v);
end;

local u23 = "None";
local u24 = 0;
local u25 = 0;

function stopAllAnimations()
    -- upvalues: u7 (ref), u3 (copy), u8 (ref), u10 (ref), u9 (ref)
    local v26 = u7;
    local v27 = u3[v26] ~= nil and u3[v26] == false and "idle" or v26;
    u7 = "";
    u8 = nil;

    if u10 ~= nil then
        u10:disconnect();
    end;

    if u9 ~= nil then
        u9:Stop();
        u9:Destroy();
        u9 = nil;
    end;

    return v27;
end;

function setAnimationSpeed(p28)
    -- upvalues: u11 (ref), u9 (ref)
    if p28 ~= u11 then
        u11 = p28;
        u9:AdjustSpeed(u11);
    end;
end;

function keyFrameReachedFunc(p29)
    -- upvalues: u7 (ref), u3 (copy), u11 (ref), Humanoid (copy)
    if p29 == "End" then
        local v30 = u7;
        playAnimation(u3[v30] ~= nil and u3[v30] == false and "idle" or v30, 0, Humanoid);
        setAnimationSpeed(u11);
    end;
end;

function playAnimation(p31, p32, p33)
    -- upvalues: u12 (copy), u8 (ref), u9 (ref), u11 (ref), u7 (ref), u6 (ref), u4 (ref), Humanoid (copy), u10 (ref)
    local v34;

    if typeof(p31) == "string" then
        local math_random_ret = math.random(1, u12[p31].totalWeight);
        local v35 = 1;

        while u12[p31][v35].weight < math_random_ret do
            math_random_ret = math_random_ret - u12[p31][v35].weight;
            v35 = v35 + 1;
        end;

        v34 = u12[p31][v35].anim;
    else
        v34 = p31;
    end;

    if v34 ~= u8 then
        if u9 ~= nil then
            u9:Stop(p32);
            u9:Destroy();
        end;

        u11 = 1;
        u9 = p33:LoadAnimation(v34);
        u9.Priority = Enum.AnimationPriority.Core;
        u9:Play(p32);
        u7 = p31;
        u8 = v34;

        if typeof(p31) ~= "string" and not u9.Looped then
            local u36 = u9;
            spawn(function() -- Line: 264
                -- upvalues: u9 (ref), u6 (ref), u4 (ref), u36 (copy), Humanoid (ref)
                u9.Stopped:Wait();
                game["Run Service"].Heartbeat:Wait();

                if u6 and (u4 == "Standing" and u36 == u9) then
                    u6 = false;
                    playAnimation("idle", 0.1, Humanoid);
                end;
            end);
        end;

        if u10 ~= nil then
            u10:disconnect();
        end;

        u10 = u9.KeyframeReached:connect(keyFrameReachedFunc);
    end;
end;

local u37 = "";
local u38 = nil;
local u39 = nil;
local u40 = nil;

function toolKeyFrameReachedFunc(p41)
    -- upvalues: u37 (ref), Humanoid (copy)
    if p41 == "End" then
        playToolAnimation(u37, 0, Humanoid);
    end;
end;

function playToolAnimation(p42, p43, p44, p45)
    -- upvalues: u12 (copy), u39 (ref), u38 (ref), u37 (ref), u40 (ref)
    local math_random_ret = math.random(1, u12[p42].totalWeight);
    local v46 = 1;

    while u12[p42][v46].weight < math_random_ret do
        math_random_ret = math_random_ret - u12[p42][v46].weight;
        v46 = v46 + 1;
    end;

    local anim = u12[p42][v46].anim;

    if u39 ~= anim then
        if u38 ~= nil then
            u38:Stop();
            u38:Destroy();
            p43 = 0;
        end;

        u38 = p44:LoadAnimation(anim);

        if p45 then
            u38.Priority = p45;
        end;

        u38:Play(p43);
        u37 = p42;
        u39 = anim;
        u40 = u38.KeyframeReached:connect(toolKeyFrameReachedFunc);
    end;
end;

function stopToolAnimations()
    -- upvalues: u37 (ref), u40 (ref), u39 (ref), u38 (ref)
    local v47 = u37;

    if u40 ~= nil then
        u40:disconnect();
    end;

    u37 = "";
    u39 = nil;

    if u38 ~= nil then
        u38:Stop();
        u38:Destroy();
        u38 = nil;
    end;

    return v47;
end;

function onRunning(p48)
    -- upvalues: Humanoid (copy), u8 (ref), u4 (ref), u3 (copy), u7 (ref), u6 (ref)
    if p48 <= 0.01 then
        if u3[u7] == nil then
            playAnimation("idle", 0.1, Humanoid);
            u6 = false;
            u4 = "Standing";
        end;

        return;
    end;

    playAnimation("walk", 0.1, Humanoid);

    if u8 then
        setAnimationSpeed(p48 / 14.5);
    end;

    u4 = "Running";
end;

function onDied()
    -- upvalues: u4 (ref)
    u4 = "Dead";
end;

function onJumping()
    -- upvalues: Humanoid (copy), u25 (ref), u4 (ref)
    playAnimation("jump", 0.1, Humanoid);
    u25 = 0.3;
    u4 = "Jumping";
end;

function onClimbing(p49)
    -- upvalues: Humanoid (copy), u4 (ref)
    playAnimation("climb", 0.1, Humanoid);
    setAnimationSpeed(p49 / 12);
    u4 = "Climbing";
end;

function onGettingUp()
    -- upvalues: u4 (ref)
    u4 = "GettingUp";
end;

function onFreeFall()
    -- upvalues: u25 (ref), Humanoid (copy), u4 (ref)
    if u25 <= 0 then
        playAnimation("fall", 0.3, Humanoid);
    end;

    u4 = "FreeFall";
end;

function onFallingDown()
    -- upvalues: u4 (ref)
    u4 = "FallingDown";
end;

function onSeated()
    -- upvalues: u4 (ref)
    u4 = "Seated";
end;

function onPlatformStanding()
    -- upvalues: u4 (ref)
    u4 = "PlatformStanding";
end;

function onSwimming(p50)
    -- upvalues: u4 (ref)
    if p50 > 0 then
        u4 = "Running";

        return;
    end;

    u4 = "Standing";
end;

function getTool()
    -- upvalues: script_Parent (copy)
    for _, child in ipairs(script_Parent:GetChildren()) do
        if child.className == "Tool" then
            return child;
        end;
    end;

    return nil;
end;

function getToolAnim(p51)
    for _, child in ipairs(p51:GetChildren()) do
        if child.Name == "toolanim" and child.className == "StringValue" then
            return child;
        end;
    end;

    return nil;
end;

function animateTool()
    -- upvalues: u23 (ref), Humanoid (copy)
    if u23 == "None" then
        playToolAnimation("toolnone", 0.1, Humanoid, Enum.AnimationPriority.Action2);

        return;
    end;

    if u23 == "Slash" then
        playToolAnimation("toolslash", 0, Humanoid, Enum.AnimationPriority.Action);

        return;
    end;

    if u23 ~= "Lunge" then
        return;
    end;

    playToolAnimation("toollunge", 0, Humanoid, Enum.AnimationPriority.Action);
end;

local u52 = 0;

function move(p53)
    -- upvalues: u52 (ref), u25 (ref), u4 (ref), Humanoid (copy), u23 (ref), u24 (ref), u39 (ref)
    local v54 = p53 - u52;
    u52 = p53;

    if u25 > 0 then
        u25 = u25 - v54;
    end;

    if u4 == "FreeFall" and u25 <= 0 then
        playAnimation("fall", 0.3, Humanoid);
    else
        if u4 == "Seated" then
            playAnimation("sit", 0.5, Humanoid);

            return;
        end;

        if u4 == "Running" then
            playAnimation("walk", 0.1, Humanoid);
        elseif u4 == "Dead" or (u4 == "GettingUp" or (u4 == "FallingDown" or (u4 == "Seated" or u4 == "PlatformStanding"))) then
            stopAllAnimations();
        end;
    end;

    local v55 = getTool();

    if v55 and v55:FindFirstChild("Handle") then
        local v56 = getToolAnim(v55);

        if v56 then
            u23 = v56.Value;
            v56.Parent = nil;
            u24 = p53 + 0.3;
        end;

        if u24 < p53 then
            u24 = 0;
            u23 = "None";
        end;

        animateTool();

        return;
    end;

    stopToolAnimations();
    u23 = "None";
    u39 = nil;
    u24 = 0;
end;

Humanoid.Died:connect(onDied);
Humanoid.Running:connect(onRunning);
Humanoid.Jumping:connect(onJumping);
Humanoid.Climbing:connect(onClimbing);
Humanoid.GettingUp:connect(onGettingUp);
Humanoid.FreeFalling:connect(onFreeFall);
Humanoid.FallingDown:connect(onFallingDown);
Humanoid.Seated:connect(onSeated);
Humanoid.PlatformStanding:connect(onPlatformStanding);
Humanoid.Swimming:connect(onSwimming);

function playEmote(p57, p58, p59)
    -- upvalues: u6 (ref), Humanoid (copy)
    u6 = true;
    playAnimation(p57, p58, Humanoid);
end;

game:GetService("Players").LocalPlayer.Chatted:connect(function(p60) -- Line: 547
    -- upvalues: u2 (copy), u4 (ref), u3 (copy), Humanoid (copy), u6 (ref)
    local v61 = "";

    if p60 == "/e dance" then
        v61 = u2[math.random(1, #u2)];
    elseif string.sub(p60, 1, 3) == "/e " then
        v61 = string.sub(p60, 4);
    elseif string.sub(p60, 1, 7) == "/emote " then
        v61 = string.sub(p60, 8);
    end;

    if u4 == "Standing" and u3[v61] ~= nil then
        playAnimation(v61, 0.1, Humanoid);
        u6 = true;
    end;
end);

script:WaitForChild("PlayEmote").OnInvoke = function(p62) -- Line: 564
    -- upvalues: u4 (ref), u3 (copy), Humanoid (copy), u5 (ref), u9 (ref)
    if u4 == "Standing" then
        if u3[p62] ~= nil then
            playAnimation(p62, 0.1, Humanoid);

            if u5 then
                return true, u9;
            end;

            return true;
        end;

        if typeof(p62) ~= "Instance" or not p62:IsA("Animation") then
            return false;
        end;

        playEmote(p62, 0.1, Humanoid);

        if u5 then
            return true, u9;
        end;

        return true;
    end;
end;

playAnimation("idle", 0.1, Humanoid);
u4 = "Standing";

while script_Parent.Parent ~= nil do
    local _, v63 = wait(0.1);
    move(v63);
end;