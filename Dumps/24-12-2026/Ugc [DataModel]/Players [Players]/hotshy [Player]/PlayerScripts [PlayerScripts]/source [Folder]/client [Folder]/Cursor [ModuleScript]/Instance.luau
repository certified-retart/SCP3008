-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
require(script.Parent.ServiceModule);
require(script.Parent.Camera);
local u1 = true;
local u6 = {
    GetCursorLocked = function(p2) -- Line: 9, Name: GetCursorLocked
        -- upvalues: u1 (ref)
        return u1;
    end,

    ManualToggle = function(p3: table, u4: boolean) -- Line: 13, Name: ManualToggle
        -- upvalues: UserInputService (copy), u1 (ref)
        task.defer(function() -- Line: 14
            -- upvalues: UserInputService (ref), u4 (copy)
            repeat
                UserInputService.MouseIconEnabled = u4;
            until UserInputService.MouseIconEnabled == u4;
        end);
        local v5;

        if u4 then
            v5 = Enum.MouseBehavior.Default;
        else
            v5 = Enum.MouseBehavior.LockCenter;
        end;

        UserInputService.MouseBehavior = v5;
        u1 = not u4;
    end
};

function u6.LockCursor() -- Line: 24
    -- upvalues: u6 (copy), UserInputService (copy), u1 (ref)
    u6:ManualToggle(false);
    task.wait();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    u1 = true;
end;

function u6.UnlockCursor() -- Line: 32
    -- upvalues: u6 (copy), UserInputService (copy), u1 (ref)
    u6:ManualToggle(true);
    task.wait();
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    u1 = false;
end;

return u6;