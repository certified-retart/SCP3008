-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script.Parent.ServiceModule);
local Character = ServiceModule.Character;
local u1 = {};
local u2 = {
    NightsSurvived = 0,
    FavoriteItem = "",
    EmployeesPushed = 0,
    FoodEaten = 0,
    Altitude = 0,
    Distance = 0,
    AliveTime = os.clock(),
    ItemData = {},
    BestFriend = ServiceModule.LocalPlayer.Name
};

function GetOriginalTable()
    -- upvalues: ServiceModule (copy)
    return {
        NightsSurvived = 0,
        FavoriteItem = "",
        EmployeesPushed = 0,
        FoodEaten = 0,
        Altitude = 0,
        Distance = 0,
        AliveTime = os.clock(),
        ItemData = {},
        BestFriend = ServiceModule.LocalPlayer.Name
    };
end;

function u1.GetHighestValue(p3: table, p4: table) -- Line: 32
    local v5 = 0;
    local v6 = nil;

    for i, v in p4 do
        if v5 < v then
            v6 = i;
            v5 = v;
        end;
    end;

    return v6;
end;

function u1.GetInfo(p7) -- Line: 43
    -- upvalues: u2 (ref)
    return u2;
end;

u1.Delta = ServiceModule.RootPart.Position - Vector3.new(0, 1, 0) * ServiceModule.RootPart.Position.Y;

function u1.update(p8) -- Line: 48
    -- upvalues: Character (ref), ServiceModule (copy), u1 (copy), u2 (ref)
    if not Character then
        return;
    end;

    local _ = p8 * 60;
    local Position = ServiceModule.RootPart.Position;
    local Y = Position.Y;
    local v9 = Position - Vector3.new(0, 1, 0) * Y;
    local v10 = v9 - u1.Delta;
    local v11 = u2;
    v11.Distance = v11.Distance + (v10.Magnitude > 2 and 0 or v10.Magnitude);
    u1.Delta = v9;

    if u2.Altitude < Y then
        u2.Altitude = Y;
    end;
end;

function u1.UpdateFoodEaten(p12) -- Line: 66
    -- upvalues: u2 (ref)
    local v13 = u2;
    v13.FoodEaten = v13.FoodEaten + 1;
end;

function u1.UpdateShove(p14) -- Line: 70
    -- upvalues: u2 (ref)
    local v15 = u2;
    v15.EmployeesPushed = v15.EmployeesPushed + 1;
end;

function u1.NightSurvived(p16) -- Line: 75
    -- upvalues: u2 (ref)
    local v17 = u2;
    v17.NightsSurvived = v17.NightsSurvived + 1;
end;

function u1.AddToItemData(p18: table, p19: string) -- Line: 79
    -- upvalues: u2 (ref)
    if not u2.ItemData[p19] then
        u2.ItemData[p19] = 1;

        return;
    end;

    local ItemData = u2.ItemData;
    ItemData[p19] = ItemData[p19] + 1;
end;

function u1.ResetInfo(p20) -- Line: 87
    -- upvalues: Character (ref), u2 (ref)
    Character = false;
    p20:WaitForChild("HumanoidRootPart");
    u2 = GetOriginalTable();
    Character = p20;
end;

ServiceModule.LocalPlayer.CharacterAdded:Connect(u1.ResetInfo);
ServiceModule.RunService.Heartbeat:Connect(u1.update);

return u1;