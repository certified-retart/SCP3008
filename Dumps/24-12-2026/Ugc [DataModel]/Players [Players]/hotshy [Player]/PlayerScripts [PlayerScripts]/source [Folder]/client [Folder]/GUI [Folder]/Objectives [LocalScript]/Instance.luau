-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Obj = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").Obj;
Random.new();
local Tween = require(game:GetService("ReplicatedStorage").Modules.Tween);
local Objectives = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui"):WaitForChild("Menus"):WaitForChild("Objectives");
local ObjectiveWarning = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui"):WaitForChild("ObjectiveWarning");
local title = Objectives.title;
local Empty = Objectives.Frame.Empty;
local List = Objectives.Frame.List;
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u1 = { "Travel %i studs", "Reach %i studs in altitude", "Pick up an object %i times", "Hit an employee %i times", "Pick up a %s", "Put a %s in your inventory", "Interact with a %s", "Consume %i items" };
local u2 = Vector3.new(0, 0, 0);
local u3 = 0;
local u4 = 0;
local u5 = {};
local u6 = {};
local u7 = 0;

function ShowObjectiveWarning(p8: string, p9: string)
    -- upvalues: u7 (ref), ObjectiveWarning (copy), Tween (copy)
    u7 = u7 + 1;
    ObjectiveWarning.display.TextTransparency = 1;
    ObjectiveWarning.display.UIStroke.Transparency = 1;
    ObjectiveWarning.goto.TextTransparency = 1;
    ObjectiveWarning.beep:Play();
    ObjectiveWarning.Position = UDim2.new(0.5, 0, 0.62, 8);
    ObjectiveWarning.display.Text = p8;
    ObjectiveWarning.goto.Text = p9;
    ObjectiveWarning.Visible = true;
    Tween:Tween(ObjectiveWarning.display, {
        TextTransparency = 0
    }, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    Tween:Tween(ObjectiveWarning.display.UIGradient, {
        Offset = Vector2.zero
    }, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    Tween:Tween(ObjectiveWarning.display.UIStroke, {
        Transparency = 0
    }, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    Tween:Tween(ObjectiveWarning.goto, {
        TextTransparency = 0
    }, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    Tween:Tween(ObjectiveWarning, {
        Position = UDim2.fromScale(0.5, 0.62)
    }, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    task.wait(3);

    if u7 ~= u7 then
        return;
    end;

    Tween:Tween(ObjectiveWarning.display, {
        TextTransparency = 1
    }, 2, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut);
    Tween:Tween(ObjectiveWarning.display.UIGradient, {
        Offset = -Vector2.yAxis
    }, 2, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut);
    Tween:Tween(ObjectiveWarning.display.UIStroke, {
        Transparency = 1
    }, 2, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut);
    Tween:Tween(ObjectiveWarning.goto, {
        TextTransparency = 1
    }, 2, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut);
    Tween:Tween(ObjectiveWarning, {
        Visible = false,
        Position = UDim2.new(0.5, 0, 0.62, 12)
    }, 2, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut);
end;

function RefreshObjectiveFills()
    -- upvalues: u6 (copy), u4 (ref), u3 (ref), List (copy)
    for _, v in u6 do
        v:Disconnect();
    end;

    table.clear(u6);
    u4 = 0;
    u3 = 0;

    for i = 1, 3 do
        List[i].Fill.Size = UDim2.fromScale(0, 1);
        local _ = i;
    end;
end;

function ShowObjectives(p10)
    -- upvalues: title (copy), Empty (copy), List (copy), u5 (ref), u1 (copy), u3 (ref), u2 (ref), LocalPlayer (copy), u6 (copy), RunService (copy), Obj (copy)
    title.Text = "(0/3) OBJECTIVES:";
    Empty.Visible = false;
    List.Visible = true;
    task.spawn(ShowObjectiveWarning, "OBJECTIVES AVAILABLE", "Go to the Objectives Menu for more information");
    u5 = p10;
    RefreshObjectiveFills();

    for i = 1, 3 do
        local v11 = p10[i];
        local u12 = v11[1];
        local u13 = v11[2];
        List[i].description.Text = u1[u12]:format(u13);
        local v14;

        if u12 == 1 then
            u3 = 0;
            u2 = (LocalPlayer.Character:GetPivot() or CFrame.identity).Position;
            u6[i] = RunService.PostSimulation:Connect(function() -- Line: 93
                -- upvalues: LocalPlayer (ref), u2 (ref), u3 (ref), u13 (copy), List (ref), i (copy), Obj (ref), u12 (copy), u6 (ref)
                if not LocalPlayer.Character then
                    return;
                end;

                local Pivot = LocalPlayer.Character:GetPivot();

                if not Pivot then
                    return;
                end;

                local Magnitude = (Pivot.Position * Vector3.new(1, 0, 1) - u2 * Vector3.new(1, 0, 1)).Magnitude;
                u2 = Pivot.Position;
                u3 = u3 + Magnitude;
                local math_min_ret = math.min(1, u3 / u13);
                List[i].Fill.Size = UDim2.fromScale(math_min_ret, 1);

                if math_min_ret >= 1 then
                    print("We walked suuper far");
                    Obj:FireServer(u12);
                    u6[i]:Disconnect();
                    u6[i] = nil;
                end;
            end);
            v14 = i;
        elseif u12 == 2 then
            u6[i] = RunService.PostSimulation:Connect(function() -- Line: 109
                -- upvalues: LocalPlayer (ref), u13 (copy), List (ref), i (copy), Obj (ref), u12 (copy), u6 (ref)
                if not LocalPlayer.Character then
                    return;
                end;

                local Pivot = LocalPlayer.Character:GetPivot();

                if not Pivot then
                    return;
                end;

                local math_min_ret = math.min(1, Pivot.Position.Y / u13);
                List[i].Fill.Size = UDim2.fromScale(math_min_ret, 1);

                if math_min_ret >= 1 then
                    print("We reached peak...");
                    Obj:FireServer(u12);
                    u6[i]:Disconnect();
                    u6[i] = nil;
                end;
            end);
            v14 = i;
        else
            v14 = i;
        end;
    end;
end;

function ObjectivesEnded()
    -- upvalues: title (copy), List (copy), Empty (copy), u5 (ref)
    title.Text = "OBJECTIVES:";
    List.Visible = false;
    Empty.Visible = true;
    Empty.Text = "<font color=\"#ff5454\">You have no objectives.</font> Request objectives at a <font color=\"#7ce4ff\"><b>nearby pillar</b></font>";
    u5 = {};
    RefreshObjectiveFills();
end;

function CompleteObjective(p15: number)
    -- upvalues: u4 (ref), title (copy), List (copy)
    u4 = u4 + 1;
    title.Text = string.format("(%i/3) OBJECTIVES:", u4);
    List[tostring(p15)].Fill.Size = UDim2.fromScale(1, 1);

    if u4 >= 3 then
        task.spawn(ShowObjectiveWarning, "ALL OBJECTIVES COMPLETED", "Good job!");

        return;
    end;

    task.spawn(ShowObjectiveWarning, string.format("OBJECTIVE %i COMPLETED", p15), List[p15].description.Text);
    print("OBJECTIVE " .. p15 .. " COMPLETE!");
end;

function IncreaseObjective(p16: number)
    -- upvalues: u5 (ref), List (copy)
    local v17 = u5[p16];
    local v18 = v17[2];
    v17[3] = v17[3] + 1;
    local v19 = v17[3] / v18;

    if v19 >= 1 then
        CompleteObjective(p16);

        return;
    end;

    List[tostring(p16)].Fill.Size = UDim2.fromScale(v19, 1);
end;

function UpdateObjective(p20: number, p21: any)
    -- upvalues: u5 (ref)
    if typeof(p21) == "boolean" then
        CompleteObjective(p20);

        return;
    end;

    if typeof(p21) == "number" and typeof(u5[p20][2]) == "number" then
        IncreaseObjective(p20);
        print("update task", p21, u5[p20][2]);
    end;
end;

local u22 = {
    [0] = function() -- Line: 173
        -- upvalues: title (copy), List (copy), Empty (copy)
        title.Text = "OBJECTIVES:";
        List.Visible = false;
        Empty.Visible = true;
        Empty.Text = "Your objectives will show <b><font color=\"#7ce4ff\">at night</font></b>";
        task.spawn(ShowObjectiveWarning, "OBJECTIVES REQUESTED", "Go to the Objectives Menu for more information");
    end,

    [1] = ShowObjectives,
    [2] = ObjectivesEnded,
    [3] = UpdateObjective
};

function OnObjective(p23: number, ...)
    -- upvalues: u22 (copy)
    u22[p23](...);
end;

u22[2]();
Obj.OnClientEvent:Connect(OnObjective);