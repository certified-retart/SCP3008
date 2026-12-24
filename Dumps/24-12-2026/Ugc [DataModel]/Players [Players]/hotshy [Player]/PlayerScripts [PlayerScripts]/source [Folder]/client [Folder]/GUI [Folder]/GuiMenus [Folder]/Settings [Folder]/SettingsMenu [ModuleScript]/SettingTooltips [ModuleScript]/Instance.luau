-- Decompiled with Potassium's decompiler.

local SettingFolder = require(script:FindFirstAncestor("client").ServiceModule).SettingFolder;

return {
    FieldOfView = "This option changes your camera\'s field of vision.\n<i>Maxes between 50-120 degrees.</i>",
    CameraShake = "This option toggles the slight camera movements that enhance immersion.",
    SuperHighFov = "This awful option really enhances the ultrawide experience.\n<b>Super broken. Don\'t do this to yourself please.</b>",
    GlobalShadows = "This option toggles shadows. Recommended for low-end devices.",
    ReverbEnabled = "This option toggles the ambient reverb that affects all sound effects.\nThis is automatically disabled for users with voice chat enabled.",
    EatingSounds = "This option toggles the sounds that play when interacting with food items.",
    MasterVolume = "Total volume slider for all sound groups.\nDoes not include GUI sound effects.",
    EnvironmentVolume = "Volume slider for all non-music tracks.\nDoes not include GUI sound effects.",
    SoundtrackVolume = "Volume slider for all music tracks in game.\nAll music is copyright free.",
    HideRank = "This option (for mods only) will toggle the following: Icon in playerlist, colored nametag and chat tag.",
    PickupHighlights = "This option toggles whether the pickup system will highlight the item.",
    ShowThrowEnergy = "This option toggles the \"Power 0%\" when throwing an object.",
    DisableWatch = "This option toggles the watch at the top of your screen, provided by the gamepass.",
    DisplayAltitude = "This option shows you how high you are in studs.",
    EnableTips = "This option toggles whether you\'ll see the tips that appear in chat.",
    EnableLeaveMessages = "This option toggles whether you\'ll see messages in chat when people leave.",
    MobileAutoJump = "This option is for touch users, and toggles your player automatically jumping if at an obstacle.",

    ReturnItemOnDrop = function() -- Line: 25
        -- upvalues: SettingFolder (copy)
        return string.format("This option snaps back dropped items if placed %s studs near its last position. Acts as if you\'ve cancelled your placement.", SettingFolder:GetAttribute("ReturnSensitivity"));
    end,

    ShowLastPositionGhost = "When picking up an object, this toggles a faint ghost to show its last position.",
    SnapToGridRange = "This option will change how your items increment relative to world space.\n<i>Maxes between 0.05-1.</i>",
    ReturnSensitivity = "This option defines how close items can be placed to their previous location before snapping back.\n<i>Maxes between 0.1-2.</i>",
    RotationIncrement = "The increment of rotation in degrees.\n<i>Maxes between 1-360 degrees.</i>",
    ShiftRotationIncrement = "The increment of rotation while holding SHIFT in degrees.\n<i>Maxes between 1-360 degrees.</i>",
    CtrlRotationIncrement = "The increment of rotation while holding CTRL in degrees.\n<i>Maxes between 1-360 degrees.</i>"
};