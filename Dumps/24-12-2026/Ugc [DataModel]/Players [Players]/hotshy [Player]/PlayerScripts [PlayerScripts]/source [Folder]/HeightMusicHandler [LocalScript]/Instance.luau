-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local SoundFolder = workspace.GameObjects:WaitForChild("SoundFolder");
local Main = game:GetService("SoundService").Master.Soundtrack.LoadingScreen.DeathScreen.Main;
local HeightThemes = Main.HeightThemes;
local StateSoundtracks = Main.StateSoundtracks;
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait();
local HumanoidRootPart = u1:WaitForChild("HumanoidRootPart");
LocalPlayer.CharacterAdded:Connect(function(p2: userdata) -- Line: 17, Name: CharacterAdded
    -- upvalues: u1 (ref), HumanoidRootPart (ref)
    u1 = p2;
    HumanoidRootPart = p2:WaitForChild("HumanoidRootPart");
end);
local u3 = "";
local u4 = {
    SevereAcrophobia = SoundFolder.GameSoundtrack.SevereAcrophobia,
    ApeirophobicSummit = SoundFolder.GameSoundtrack.ApeirophobicSummit
};
local TweenService = game:GetService("TweenService");
local TweenInfo_new_ret = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0);

function HeightsMuted(p5)
    -- upvalues: u4 (copy)
    if p5 ~= Enum.PlaybackState.Completed then
        return;
    end;

    u4.SevereAcrophobia.Volume = 0;
    u4.SevereAcrophobia:Pause();
    u4.ApeirophobicSummit.Volume = 0;
    u4.ApeirophobicSummit:Pause();
end;

local u6 = {
    MuteSevereAcrophobia = TweenService:Create(u4.SevereAcrophobia, TweenInfo_new_ret, {
        Playing = false,
        Volume = 0
    }),
    UnmuteSevereAcrophobia = TweenService:Create(u4.SevereAcrophobia, TweenInfo_new_ret, {
        Volume = 1
    }),
    MuteApeirophobicSummit = TweenService:Create(u4.ApeirophobicSummit, TweenInfo_new_ret, {
        Playing = false,
        Volume = 0
    }),
    UnmuteApeirophobicSummit = TweenService:Create(u4.ApeirophobicSummit, TweenInfo_new_ret, {
        Volume = 1
    })
};
local u7 = {
    MuteHeight = TweenService:Create(HeightThemes, TweenInfo_new_ret, {
        Volume = 0
    }),
    UnmuteHeight = TweenService:Create(HeightThemes, TweenInfo_new_ret, {
        Volume = 1
    }),
    MuteStates = TweenService:Create(StateSoundtracks, TweenInfo_new_ret, {
        Volume = 0
    }),
    UnmuteStates = TweenService:Create(StateSoundtracks, TweenInfo_new_ret, {
        Volume = 1
    }),

    PlaySevereAcrophobia = function() -- Line: 59, Name: PlaySevereAcrophobia
        -- upvalues: u4 (copy)
        if u4.SevereAcrophobia.IsPaused then
            u4.SevereAcrophobia:Resume();
        end;
    end,

    PlayApeirophobicSummit = function() -- Line: 65, Name: PlayApeirophobicSummit
        -- upvalues: u4 (copy)
        if u4.ApeirophobicSummit.IsPaused then
            u4.ApeirophobicSummit:Resume();
        end;
    end
};
u7.MuteHeight.Completed:Connect(HeightsMuted);

local function HeightFunction() -- Line: 74
    -- upvalues: u7 (copy)
    u7.UnmuteHeight:Play();
    u7.MuteStates:Play();
end;

function GotoSevereAcrophobia()
    -- upvalues: u3 (ref), u7 (copy), u4 (copy), u6 (copy)
    u3 = "SevereAcrophobia";
    u7.UnmuteHeight:Play();
    u7.MuteStates:Play();

    if u4.SevereAcrophobia.IsPaused then
        u4.SevereAcrophobia:Resume();
    end;

    u6.UnmuteSevereAcrophobia:Play();
    u6.MuteApeirophobicSummit:Play();
end;

function GotoApeirophobicSummit()
    -- upvalues: u3 (ref), u7 (copy), u4 (copy), u6 (copy)
    u3 = "ApeirophobicSummit";
    u7.UnmuteHeight:Play();
    u7.MuteStates:Play();

    if u4.ApeirophobicSummit.IsPaused then
        u4.ApeirophobicSummit:Resume();
    end;

    u6.UnmuteApeirophobicSummit:Play();
    u6.MuteSevereAcrophobia:Play();
end;

function GotoGroundLevel()
    -- upvalues: u3 (ref), u7 (copy)
    u3 = "GroundLevel";
    u7.MuteHeight:Play();
    u7.UnmuteStates:Play();
end;

RunService.Heartbeat:Connect(function() -- Line: 106, Name: Update
    -- upvalues: HumanoidRootPart (ref), u3 (ref)
    if not HumanoidRootPart then
        return;
    end;

    local math_max_ret = math.max(HumanoidRootPart.Position.Y - 5.5, 0);

    if math_max_ret >= 1900 then
        if u3 ~= "ApeirophobicSummit" then
            GotoApeirophobicSummit();
        end;
    elseif math_max_ret >= 1000 then
        if u3 ~= "SevereAcrophobia" then
            GotoSevereAcrophobia();
        end;
    elseif u3 ~= "GroundLevel" then
        GotoGroundLevel();
    end;
end);