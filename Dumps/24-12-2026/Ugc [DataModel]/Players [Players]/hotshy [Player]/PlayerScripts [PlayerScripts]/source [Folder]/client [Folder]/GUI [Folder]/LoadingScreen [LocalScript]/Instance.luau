-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local Radial = require(ServiceModule.ReplicatedStorage.Modules.Radial);
local u1 = {};
local u2 = {
    Gui = ServiceModule.PlayerGui:WaitForChild("LoadingGui")
};
local Map = workspace.GameObjects.Physical.Map;
local Amount = u2.Gui.Amount;
local LoadingType = u2.Gui.LoadingType;
local LoadingBar = u2.Gui.LoadingBar;
u2.LoadCircle = Radial.new("{\"version\":1,\"size\":150,\"count\":550,\"columns\":6,\"rows\":6,\"images\":[\"rbxassetid://7124550676\",\"rbxassetid://7124550597\",\"rbxassetid://7124550530\",\"rbxassetid://7124550458\",\"rbxassetid://7124550395\",\"rbxassetid://7124550336\",\"rbxassetid://7124550253\",\"rbxassetid://7124550173\",\"rbxassetid://7124550097\",\"rbxassetid://7124550008\",\"rbxassetid://7124549911\",\"rbxassetid://7124549825\",\"rbxassetid://7124549762\",\"rbxassetid://7124549700\",\"rbxassetid://7124549635\",\"rbxassetid://7124549527\"]}", LoadingBar);
u2.Table = {
    Extra = {
        Stage = 1,
        Text = "Loading others"
    },
    Floor = {
        Stage = 2,
        Text = "Loading ground"
    },
    Ceiling = {
        Stage = 3,
        Text = "Loading ceiling"
    },
    CeilingDecor = {
        Stage = 4,
        Text = "Loading ceiling decorations"
    }
};

function u2.IsLoading(p3) -- Line: 39
    -- upvalues: u2 (copy)
    return u2.Gui.Enabled;
end;

function u2.GetPercent(p4: table, p5: userdata) -- Line: 43
    -- upvalues: ServiceModule (copy)
    local v6 = ServiceModule.ServerSettings.MapInfo:GetAttribute("SizeX") * ServiceModule.ServerSettings.MapInfo:GetAttribute("SizeZ");

    return v6, #p5:GetChildren() / v6;
end;

function u2.UpdateScreen(p7: userdata) -- Line: 48
    -- upvalues: u2 (copy), LoadingType (copy), LoadingBar (copy), Amount (copy)
    local Parent = p7.Parent;
    local v8 = u2.Table[Parent.Name];
    local Percent, v9 = u2:GetPercent(Parent);
    local string_format = string.format;
    local Text = v8.Text;
    local string_rep = string.rep;
    local v10 = tick() % 3 + 1;
    LoadingType.Text = string_format("%s%s", Text, string_rep(".", (math.floor(v10))));
    LoadingType.Stage.Text = string.format("(%i/%i)", v8.Stage, 4);
    local Number = LoadingBar.Number;
    local string_format2 = string.format;
    local math_ceil_ret = math.ceil(v9 * 100);
    Number.Text = string_format2("%i%%", (math.min(math_ceil_ret, 100)));
    Amount.Text = string.format("%04i/%04i", #Parent:GetChildren(), Percent);
    u2.LoadCircle:UpdateLabel(v9);
end;

local function ConnectWatches() -- Line: 65
    -- upvalues: u1 (copy), Map (copy), u2 (copy)
    u1.Floor = Map.Floor.ChildAdded:Connect(u2.UpdateScreen);
    u1.Extra = Map.Extra.ChildAdded:Connect(u2.UpdateScreen);
    u1.Ceiling = Map.Ceiling.ChildAdded:Connect(u2.UpdateScreen);
    u1.CeilingDecor = Map.CeilingDecor.ChildAdded:Connect(u2.UpdateScreen);
end;

local function DisconnectWatches() -- Line: 72
    -- upvalues: u1 (copy)
    for _, v in ipairs(u1) do
        if v.Connected then
            v:Disconnect();
        end;
    end;
end;

local function ShowLoading() -- Line: 82
    -- upvalues: ServiceModule (copy), u2 (copy), ConnectWatches (copy)
    ServiceModule.SoundService.AmbientReverb = Enum.ReverbType.NoReverb;
    u2.Gui.LoadingTheme:Play();
    ServiceModule:Tween(ServiceModule.SoundService.Master.Soundtrack.LoadingScreen, {
        Volume = 0
    }, 1);
    ConnectWatches();
end;

local function HideLoading() -- Line: 90
    -- upvalues: ServiceModule (copy), u2 (copy), u1 (copy)
    ServiceModule.SoundService.AmbientReverb = Enum.ReverbType.Arena;
    ServiceModule:Tween(u2.Gui.LoadingTheme, {
        Playing = false,
        Volume = 0
    }, 5);
    ServiceModule:Tween(ServiceModule.SoundService.Master.Soundtrack.LoadingScreen, {
        Volume = 1
    }, 3);

    for _, v in ipairs(u1) do
        if v.Connected then
            v:Disconnect();
        end;
    end;
end;

local function OnMapLoadedChange() -- Line: 98
    -- upvalues: ServiceModule (copy), u2 (copy), ShowLoading (copy), HideLoading (copy)
    local Attribute = ServiceModule.ServerSettings:GetAttribute("MapLoaded");
    u2.Gui.Enabled = not Attribute;

    if Attribute == false then
        ShowLoading();

        return;
    end;

    HideLoading();
end;

local Attribute = ServiceModule.ServerSettings:GetAttribute("MapLoaded");
u2.Gui.Enabled = not Attribute;

if Attribute == false then
    ShowLoading();
else
    HideLoading();
end;

ServiceModule.ServerSettings:GetAttributeChangedSignal("MapLoaded"):Connect(OnMapLoadedChange);