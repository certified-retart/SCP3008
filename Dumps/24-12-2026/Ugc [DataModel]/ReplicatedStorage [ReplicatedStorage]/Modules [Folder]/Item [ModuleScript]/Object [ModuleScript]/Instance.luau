-- Decompiled with Potassium's decompiler.

local u1 = {
    DefaultPickupTime = 0.75,
    DefaultSmallTime = 0.25
};
u1.__index = u1;

function GetDefaultPickupTime(p2: boolean)
    -- upvalues: u1 (copy)
    if p2 then
        return u1.DefaultSmallTime;
    end;

    return u1.DefaultPickupTime;
end;

function u1.new(p3: string, p4: number?, p5: table?, p6: table?) -- Line: 31
    -- upvalues: u1 (copy)
    local v7 = p5 or {};

    if not p3 then
        error("Item needs given name");
    end;

    local v8 = setmetatable({}, u1);
    v8.Name = p3;
    v8.PickupTime = p4 or GetDefaultPickupTime(v7.Inventory or false);
    v8.Properties = {
        Inventory = v7.Inventory or false,
        Consumable = v7.Consumable or p6 ~= nil,
        Restocks = v7.Restocks or nil,
        ViewmodelOffset = v7.ViewmodelOffset or nil,
        InteractSound = v7.InteractSound or nil
    };

    if p6 then
        v8.Properties.RegenStats = {
            Health = p6.Health or nil,
            Energy = p6.Energy or nil,
            Hunger = p6.Hunger or nil
        };
    end;

    local v9 = nil;
    local v10 = 0;

    if v8.Properties.RegenStats then
        for i, v in v8.Properties.RegenStats do
            if v10 < v then
                v9 = i;
                v10 = v;
            end;
        end;

        v8.Properties.ValuedStat = v9;
    end;

    return v8;
end;

return u1;