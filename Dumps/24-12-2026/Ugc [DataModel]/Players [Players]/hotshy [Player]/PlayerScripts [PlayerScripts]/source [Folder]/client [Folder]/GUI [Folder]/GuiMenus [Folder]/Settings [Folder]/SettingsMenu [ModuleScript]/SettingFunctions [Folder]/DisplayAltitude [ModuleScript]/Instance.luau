-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local Altitude = ServiceModule.MainGui.Altitude;
local u1 = nil;

local function Step() -- Line: 5
    -- upvalues: ServiceModule (copy), Altitude (copy)
    local RootPart = ServiceModule.RootPart;

    if not RootPart then
        warn("Cannot update altitude, root part missing");

        return;
    end;

    local math_ceil_ret = math.ceil(RootPart.Position.Y - 5.5);
    local math_max_ret = math.max(math_ceil_ret, 0);
    Altitude.Text = string.format("%i studs high", math_max_ret);
end;

function Toggle(p2)
    -- upvalues: Altitude (copy), u1 (ref), ServiceModule (copy), Step (copy)
    Altitude.Visible = p2;

    if p2 then
        if not u1 then
            u1 = ServiceModule.RunService.Heartbeat:Connect(Step);
        end;
    elseif u1 then
        u1:Disconnect();
        u1 = nil;
    end;
end;

return Toggle;