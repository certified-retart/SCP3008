-- Decompiled with Potassium's decompiler.

local u1 = {};

return {
    get = function(p2: string) -- Line: 4, Name: get
        -- upvalues: u1 (copy)
        if typeof(p2) == "Instance" then
            p2 = p2.Name;
        end;

        if u1[p2] then
            return u1[p2];
        end;

        local v3 = script:FindFirstChild(p2, true);

        if v3 then
            local v4 = require(v3);
            u1[p2] = v4;

            return v4;
        end;
    end
};