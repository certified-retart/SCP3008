-- Decompiled with Potassium's decompiler.

local u1 = {};
local Cursor = require(script:FindFirstAncestor("client").Cursor);
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u2 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait();
local Animator = u2:WaitForChild("Humanoid"):WaitForChild("Animator");
local UserInputService = game:GetService("UserInputService");
game:GetService("ContextActionService");
game:GetService("StarterGui");
local GuiService = game:GetService("GuiService");
local u3 = false;

function u1.PlayingEmote(p4) -- Line: 18
    -- upvalues: u3 (ref)
    return u3;
end;

function u1.ToggleMenu() -- Line: 22
    -- upvalues: GuiService (copy), Cursor (copy)
    local EmotesMenuOpen = GuiService:GetEmotesMenuOpen();
    GuiService:SetEmotesMenuOpen(not EmotesMenuOpen);
    Cursor:ManualToggle(not EmotesMenuOpen);
end;

local u5 = {
    Start = function() -- Line: 30
        -- upvalues: Animator (ref), u3 (ref), LocalPlayer (copy), Cursor (copy), UserInputService (copy)
        Animator.Parent:UnequipTools();
        u3 = true;
        LocalPlayer.CameraMaxZoomDistance = 6;
        LocalPlayer.CameraMinZoomDistance = 6;
        LocalPlayer.CameraMode = Enum.CameraMode.Classic;
        Cursor.LockCursor();
        UserInputService.MouseIconEnabled = false;
    end,

    End = function() -- Line: 43
        -- upvalues: u3 (ref), LocalPlayer (copy), Cursor (copy), UserInputService (copy)
        u3 = false;
        LocalPlayer.CameraMaxZoomDistance = 0.5;
        LocalPlayer.CameraMinZoomDistance = 0.5;
        LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson;
        Cursor.LockCursor();
        UserInputService.MouseIconEnabled = false;
    end
};
local u6 = { "wave", "point", "dance1", "dance2", "dance3", "laugh", "cheer" };

function OnAnimationPlayed(u7: userdata)
    -- upvalues: u6 (copy), Animator (ref), u3 (ref), LocalPlayer (copy), Cursor (copy), UserInputService (copy), u5 (copy), u1 (copy)
    if not (string.match(u7.Name, "%u+") or table.find(u6, u7.Name)) then
        if u1:PlayingEmote() then
            u3 = false;
            LocalPlayer.CameraMaxZoomDistance = 0.5;
            LocalPlayer.CameraMinZoomDistance = 0.5;
            LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson;
            Cursor.LockCursor();
            UserInputService.MouseIconEnabled = false;
        end;

        return;
    end;

    Animator.Parent:UnequipTools();
    u3 = true;
    LocalPlayer.CameraMaxZoomDistance = 6;
    LocalPlayer.CameraMinZoomDistance = 6;
    LocalPlayer.CameraMode = Enum.CameraMode.Classic;
    Cursor.LockCursor();
    UserInputService.MouseIconEnabled = false;
    local u8 = nil;
    local u9 = u7.Stopped:Once(u5.End);
    u8 = u7.KeyframeReached:Connect(function(p10: string) -- Line: 68
        -- upvalues: u7 (copy), u3 (ref), LocalPlayer (ref), Cursor (ref), UserInputService (ref), u9 (ref), u8 (ref)
        if p10 == "End" then
            if u7.Looped then
                return;
            end;

            u3 = false;
            LocalPlayer.CameraMaxZoomDistance = 0.5;
            LocalPlayer.CameraMinZoomDistance = 0.5;
            LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson;
            Cursor.LockCursor();
            UserInputService.MouseIconEnabled = false;

            if u9 then
                u9:Disconnect();
            end;

            u8:Disconnect();
        end;
    end);
end;

local u11 = Animator.AnimationPlayed:Connect(OnAnimationPlayed);
LocalPlayer.CharacterAdded:Connect(function(p12: userdata) -- Line: 87
    -- upvalues: u11 (ref), u2 (ref), Animator (ref)
    u11:Disconnect();
    u2 = p12;
    Animator = p12:WaitForChild("Humanoid"):WaitForChild("Animator");
    u11 = Animator.AnimationPlayed:Connect(OnAnimationPlayed);
end);

return u1;