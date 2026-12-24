-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");

return function(p1: userdata) -- Line: 3
    -- upvalues: Players (copy)
    local u2 = {
        selectedPlayer = nil,
        listFrame = p1,
        connections = {},
        functions = {}
    };

    function u2.functions.AddPlayer(u3) -- Line: 10
        -- upvalues: u2 (copy)
        if not u2.listFrame:FindFirstChild(u3.Name) then
            local v4 = script.Player:Clone();
            v4.Name = u3.Name;
            v4.Text = u3.Name;
            v4.Parent = u2.listFrame;
            v4.Activated:Connect(function() -- Line: 17
                -- upvalues: u2 (ref), u3 (copy)
                u2.functions.SelectPlayer(game.Players[u3.Name]);
            end);
        end;
    end;

    function u2.functions.RemovePlayer(p5) -- Line: 23
        -- upvalues: u2 (copy)
        if u2.listFrame:FindFirstChild(p5.Name) then
            u2.listFrame[p5.Name]:Destroy();

            if u2.selectedPlayer == p5 then
                u2.selectedPlayer = nil;
            end;
        end;
    end;

    for _, v in next, Players:GetPlayers() do
        u2.functions.AddPlayer(v);
    end;

    function u2.functions.SearchPlayer() -- Line: 36
        -- upvalues: u2 (copy)
        local v6 = u2.listFrame["!Search"].Text:lower();

        for _, child in pairs(u2.listFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child.Visible = #v6 <= 0 and true or child.Name:lower():find(v6, 1, true);
            end;
        end;
    end;

    function u2.functions.Post_SelectPlayer(p7: userdata) -- Line: 45
        -- upvalues: u2 (copy)
        u2.selectedPlayer = p7;
    end;

    u2.connections.AddPlayer = Players.PlayerAdded:Connect(u2.functions.AddPlayer);
    u2.connections.RemovePlayer = Players.PlayerRemoving:Connect(u2.functions.RemovePlayer);

    return u2;
end;