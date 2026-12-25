local Permission = {}

local Routers = {
    Default = function(self, Profile, Criteria)
        if Profile.Level then
            local Range = Criteria.Range or {
                Min = 0,
                Max = math.huge
            }

            if Profile.Level >= (Range.Min and Range.Min or 0) and Profile.Level <= (Range.Max and Range.Max or math.huge) then
                return true
            end
        end

        if Criteria.Custom and Criteria.Custom(Profile) then
            return true
        end

        return false
    end,

    Trust = function(self, Profile, Criteria)
        if self:Default(Profile, Criteria) then
            return true
        end

        if Profile.Custom and Profile.Custom(Criteria) then
            return true
        end

        return false
    end
}

function Permission.new()
    local self = setmetatable({
        Profiles = {
            Default = {
                Level = 1
            }
        },

        Criteria = {},

        Routers = setmetatable({}, {
            __index = Routers
        }),
    }, {
        __index = Permission
    })

    self.Identifier = self:CreateRandomIdentifier()

    return self
end

function Permission:CreateRandomIdentifier(Length)
    local String = ""

    for Index = 1, Length or 16 do
        String = String .. string.char(math.random(33, 126))
    end

    return String
end

function Permission:GetProfile(Name)
    return self.Profiles[Name]
end

function Permission:GetCriteria(Name)
    return self.Criteria[Name]
end

function Permission:GetRouter(Name)
    return self.Routers[Name]
end

function Permission:RegisterProfile(Name, Profile)
    self.Profiles[Name] = Profile
end

function Permission:RegisterCriteria(Name, Criteria)
    self.Criteria[Name] = Criteria
end

function Permission:RegisterRouter(Name, Router)
    self.Routers[Name] = Router
end

function Permission:GetStackPermission()
    return getfenv()[self.Identifier] or self:GetProfile("Default")
end

function Permission:SetStackPermission(Profile)
    getfenv(2)[self.Identifier] = Profile
end

function Permission:RunAs(Profile, Callback, ...)
    local Response = table.pack(coroutine.wrap(function(...)
        self:SetStackPermission(Profile)

        return Callback(...)
    end)(...))

    return table.unpack(Response, 1, Response.n)
end

function Permission:Check(Profile, Criteria)
    return self:GetRouter(Criteria.Router or "Default")(self.Routers, Profile, Criteria)
end

function Permission:Wrap(Criteria, Callback)
    return function(...)
        local Profile = self:GetStackPermission()

        if not self:Check(Profile, Criteria) then
            return false
        end

        return Callback(...)
    end
end

--> Testing

local X = Permission.new()

X:RegisterCriteria("Test", {
    Range = {
        Min = 5
    }
})

X:RegisterProfile("Admin", {
    Level = 10
})

X:RegisterProfile("Noob", {
    Level = 4
})

local Testing = X:Wrap(X:GetCriteria("Test"), function()
    return "You have permission!"
end)

print(Testing())

X:SetStackPermission(X:GetProfile("Noob"))

print(Testing())

X:RunAs(X:GetProfile("Admin"), function()
    print(Testing())
end)