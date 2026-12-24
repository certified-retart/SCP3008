-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local Building = require(script:FindFirstAncestor("client").Building);
local u1 = {
    Communication = require(script:FindFirstAncestor("client").Communication),
    Service = ServiceModule,
    PopupGuis = ServiceModule.PlayerGui:WaitForChild("PopupGuis"),
    ModMenu = ServiceModule.MainGui.Menus.Mod
};
u1.ToolgunMenu = u1.ModMenu.StartMenu.ToolgunMenu;
u1.RemoteEvent = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Vip;
local bg_cursor = ServiceModule.PlayerGui.Crosshair.bg_cursor;

function u1.GetDisplay(p2: table, p3: userdata) -- Line: 14
    return p3:GetAttribute("DisplayName") or p3.Name;
end;

function u1.GetMouseRaycast(p4) -- Line: 18
    -- upvalues: ServiceModule (copy), bg_cursor (copy), Building (copy)
    local v5 = ServiceModule.Camera:ScreenPointToRay(bg_cursor.AbsolutePosition.X, bg_cursor.AbsolutePosition.Y);
    local v6 = workspace:Raycast(v5.Origin, v5.Direction * 3000, Building.Parameters);

    if v6 then
        local _ = v6.Instance;

        return v6;
    end;
end;

function u1.GetModel(p7) -- Line: 28
    -- upvalues: u1 (copy), Building (copy)
    local MouseRaycast = u1:GetMouseRaycast();

    if MouseRaycast then
        return Building:ReturnModel(MouseRaycast.Instance);
    end;
end;

function u1.FireEvent(p8: table, p9: string, p10: table) -- Line: 33
    -- upvalues: u1 (copy)
    if not (p9 and p10) then
        return;
    end;

    u1.RemoteEvent:FireServer("Toolgun", {
        Job = p9,
        Data = p10
    });
end;

return u1;