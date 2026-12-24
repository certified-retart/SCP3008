-- Decompiled with Potassium's decompiler.

local Vip = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local PopupGuis = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PopupGuis");
local AssetGui = require(PopupGuis.AssetGui);
local Dictionary = require(PopupGuis.AssetGui.Dictionary);
local SliderGui = require(PopupGuis.SliderGui);
local script_Parent = script.Parent;
local Tracks = script_Parent.Tracks;
local SoundId = script_Parent.SoundId;
local Volume = script_Parent.Volume;
local Reset = script_Parent.Reset;
local u1 = "Sunday";
local SelectedCheck = Tracks.Sunday.SelectedCheck;
local GameSoundtrack = workspace.GameObjects.SoundFolder.GameSoundtrack;
local Sunday = GameSoundtrack.StateThemes.DayThemes.Sunday;
local u2 = {};
local u3 = {
    name = "Volume",
    min = 0,
    max = 1,
    precision = 2
};
local u4 = {
    errormessage = "This is not a sound ID.",
    filtertype = Enum.RaycastFilterType.Include,
    filter = { Dictionary.string.Audio }
};

function idClicked()
    -- upvalues: AssetGui (copy), u4 (copy), SoundId (copy), u1 (ref), Vip (copy)
    local v5 = AssetGui.create(u4);

    if not v5 then
        return;
    end;

    SoundId.Label.Text = string.format("rbxassetid://%i", v5.AssetId);
    Vip:FireServer("ChangeSongProperties", {
        Track = u1,
        SoundId = v5.AssetId
    });
end;

function volumeClicked()
    -- upvalues: u3 (copy), u1 (ref), SliderGui (copy), u2 (copy), Volume (copy), Vip (copy)
    u3.name = string.format("%s Volume", u1);
    local v6 = SliderGui.create(u3, u2[u1].Volume);

    if not v6 then
        return;
    end;

    Volume.Label.Text = string.format(v6.Value);
    Vip:FireServer("ChangeSongProperties", {
        Track = u1,
        Volume = v6.Value
    });
end;

function resetClicked()
    -- upvalues: u1 (ref), Vip (copy), SoundId (copy), Sunday (ref), Volume (copy)
    Vip:FireServer("ChangeSongProperties", {
        Reset = true,
        Track = u1
    });
    SoundId.Label.Text = string.format("rbxassetid://%i", Sunday.SoundId:match("%d+"));
    Volume.Label.Text = string.format(Sunday.Volume);
end;

function selectTrack(p7: string)
    -- upvalues: SelectedCheck (copy), Tracks (copy), u1 (ref), Sunday (ref), GameSoundtrack (copy), script_Parent (copy), Volume (copy), SoundId (copy)
    SelectedCheck.Parent = Tracks[p7];
    u1 = p7;
    Sunday = GameSoundtrack:FindFirstChild(p7, true);

    if not Sunday then
        warn("Instance does not exist");
    end;

    script_Parent.ThemeTitle.Text = string.format("%s\'s Theme", u1);
    Volume.Label.Text = Sunday.Volume;
    SoundId.Label.Text = Sunday.SoundId;
end;

for _, child in pairs(Tracks:GetChildren()) do
    if child:IsA("ImageButton") then
        local v8 = GameSoundtrack:FindFirstChild(child.Name, true);

        if v8 then
            u2[child.Name] = v8;
        end;

        child.MouseButton1Click:Connect(function() -- Line: 84
            -- upvalues: child (copy)
            selectTrack(child.Name);
        end);
    end;
end;

selectTrack("Sunday");
SoundId.MouseButton1Click:Connect(idClicked);
Volume.MouseButton1Click:Connect(volumeClicked);
Reset.MouseButton1Click:Connect(resetClicked);