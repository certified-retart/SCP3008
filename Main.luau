local Manager = {}

function Manager.new()
    local self = setmetatable({
        Permissions = {
            Pickup = true,
            Drop = true
        },

        Revert = {}
    }, {
        __index = Manager
    })

    return self
end

function Manager:Pickup(Object)
    local GetModelAtCrosshair = self.Game.Building.GetModelAtCrosshair

    self.Game.Building.GetModelAtCrosshair = function()
        return {
            Model = Object,
            DisplayName = Object:GetAttribute("DisplayName") or Object.Name,
            PrimaryPart = Object.PrimaryPart,
            ScreenPoint = workspace.CurrentCamera:WorldToViewportPoint(Object:GetBoundingBox().Position)
        }
    end

    local Response = {self.Game.Pickup()}

    self.Game.Building.GetModelAtCrosshair = GetModelAtCrosshair

    return unpack(Response)
end

function Manager:Notify(Text)
    return self.Game.Communication:CreateScreenMessage(Text)
end

function Manager:Cleanup()
    for Index, Revert in self.Revert do
        Revert()
    end
end

function Manager:Initialize()
    if not filtergc then
        return false, "An environment function is required for this operation: filtergc."
    end

    if not getupvalue then
        return false, "An environment function is required for this operation: getupvalue."
    end

    if not getupvalues then
        return false, "An environment function is required for this operation: getupvalues."
    end

    if not hookfunction then
        return false, "An environment function is required for this operation: hookfunction."
    end

    if not restorefunction then
        return false, "An environment function is required for this operation: restorefunction."
    end
    
    local System = filtergc("table", {Keys = {"InputSheet", "SecondInteract"}}, true)

    local GDrop = System.Drop
    local GPickup = getfenv(System.InputSheet.MainInteract.Complete).Pickup

    local GBuilding = getupvalue(GPickup, 1)
    local GCommunication = (function()
        for Index, Upvalue in getupvalues(GDrop) do
            if type(Upvalue) == "table" and rawget(Upvalue, "CreateScreenMessage") then
                return Upvalue
            end
        end
    end)()

    do
        local OldGPickup; OldGPickup = hookfunction(GPickup, function(...)
            if not self.Permissions.Pickup then
                return self:Notify("Not permitted to pick up item.")
            end

            return OldGPickup(...)
        end)

        local OldGDrop; OldGDrop = hookfunction(GDrop, function(...)
            if not self.Permissions.Drop then
                return self:Notify("Not permitted to drop item.")
            end

            return OldGDrop(...)
        end)

        table.insert(self.Revert, function()
            restorefunction(OldGDrop)
            restorefunction(OldGPickup)
        end)
    end

    local Game = {
        System = System,

        Pickup = GPickup,
        Building = GBuilding,
        Drop = GDrop,

        Communication = GCommunication
    }

    self.Game = Game

    return true
end

local X = Manager.new()

X:Initialize()
X.Permissions.Drop = false