-- Decompiled with Potassium's decompiler.

local Services = require(script.Parent.Services);
local u1 = {};
local SignEditor = Services.menus.SignEditor;
local Content = SignEditor.Explorer.Sign.Content;
local Sign = SignEditor.SignPreview.Sign;
local AssetGui = require(Services.popupGuis.AssetGui);
local Dictionary = require(Services.popupGuis.AssetGui.Dictionary);
local u2 = SignEditor.SignPreview.AbsolutePosition.X + SignEditor.SignPreview.AbsoluteSize.X / 2;
local u3 = false;
local u4 = Vector3.new(0, 0, 0);
local u5 = 0.05;
local u6 = 0;
u1.Weights = { { "Ceiling Blank", 45 }, { "Sign", 7 } };
u1.DefaultImageList = { { "rbxassetid://6368554897", 50 }, { "rbxassetid://6368553979", 50 }, { "rbxassetid://6368553055", 50 }, { "rbxassetid://6368194467", 50 }, { "rbxassetid://6367910887", 50 }, { "rbxassetid://6367910361", 50 }, { "rbxassetid://6700892879", 50 }, { "rbxassetid://6772151970", 10 }, { "rbxassetid://8451738972", 5 }, { "rbxassetid://9154208029", 1 } };
u1.ImageList = {};
u1.SelectedSign = "";
local u7 = 0;

local function ValidateWeight(p8: string) -- Line: 40
    local v9 = tonumber(p8);

    if not v9 then
        return 0;
    end;

    local math_clamp_ret = math.clamp(v9, 0, 100000);

    return math.round(math_clamp_ret);
end;

local function SelectSign(p10) -- Line: 46
    -- upvalues: Content (copy), u1 (copy), Sign (copy)
    local v11 = Content:FindFirstChild(p10);

    if not v11 then
        warn("Sign not found!");

        return;
    end;

    local v12 = Content:FindFirstChild(u1.SelectedSign);

    if v12 then
        v12.SelectionOutline.Transparency = 1;
    end;

    v11.SelectionOutline.Transparency = 0;
    local Attribute = v11:GetAttribute("Image");
    Sign.Middle.ImageFront.Texture = Attribute;
    Sign.Middle.ImageBack.Texture = Attribute;
    Sign.Middle.ImageFront.Transparency = 0;
    Sign.Middle.ImageBack.Transparency = 0;
    u1.SelectedSign = p10;
end;

local function DeleteSign(p13) -- Line: 65
    -- upvalues: Content (copy), u1 (copy), SelectSign (copy), Sign (copy)
    local v14 = Content:FindFirstChild(p13);

    if not v14 then
        warn("Sign not found!");

        return;
    end;

    v14:Destroy();

    if u1.SelectedSign == p13 then
        if Content:FindFirstChild(p13 + 1) then
            SelectSign(p13 + 1);

            return;
        end;

        if Content:FindFirstChild(p13 - 1) then
            SelectSign(p13 - 1);

            return;
        end;

        u1.SelectedSign = "";
        Sign.Middle.ImageFront.Transparency = 1;
        Sign.Middle.ImageBack.Transparency = 1;
    end;
end;

local function AddSign(p15) -- Line: 84
    -- upvalues: u7 (ref), u1 (copy), Content (copy), SelectSign (copy), DeleteSign (copy)
    local u16 = u7;
    u7 = u7 + 1;
    table.insert(u1.ImageList, { p15.image, p15.weight });
    local u17 = script.SignTemplate:Clone();
    u17:SetAttribute("Image", p15.image);
    u17.Name = u16;
    u17.LayoutOrder = u16;
    u17.Tools.Weight.TextBox.Text = p15.weight;
    u17.SelectButton.Text = tostring(p15.image);
    u17.Parent = Content;
    SelectSign(u16);
    local _ = {
        Select = u17.SelectButton.MouseButton1Click:Connect(function() -- Line: 103
            -- upvalues: SelectSign (ref), u16 (copy)
            SelectSign(u16);
        end),
        FocusLost = u17.Tools.Weight.TextBox.FocusLost:Connect(function() -- Line: 107
            -- upvalues: u17 (copy)
            local TextBox = u17.Tools.Weight.TextBox;
            local v18 = tonumber(u17.Tools.Weight.TextBox.Text);
            local v19;

            if v18 then
                local math_clamp_ret = math.clamp(v18, 0, 100000);
                v19 = math.round(math_clamp_ret);
            else
                v19 = 0;
            end;

            TextBox.Text = v19;
        end),
        ChangeImage = u17.Tools.Edit.MouseButton1Click:Connect(function() -- Line: 111
        end),
        Delete = u17.Tools.Delete.MouseButton1Click:Connect(function() -- Line: 115
            -- upvalues: DeleteSign (ref), u16 (copy)
            DeleteSign(u16);
        end)
    };
end;

local u20 = {
    errormessage = "This cannot be on a sign.",
    filtertype = Enum.RaycastFilterType.Include,
    filter = { Dictionary.string.Image }
};

local function NewSignButton() -- Line: 126
    -- upvalues: AssetGui (copy), u20 (copy), AddSign (copy)
    local v21 = AssetGui.create(u20);

    if not v21 then
        return;
    end;

    AddSign({
        weight = 5,
        image = string.format("rbxassetid://%i", v21.AssetId)
    });
end;

for _, v in pairs(u1.DefaultImageList) do
    AddSign({
        image = v[1],
        weight = v[2]
    });
end;

function ValidInput(p22: userdata)
    return p22.UserInputType == Enum.UserInputType.MouseButton1 and true or p22.UserInputType == Enum.UserInputType.Touch;
end;

function Heartbeat(p23)
    -- upvalues: u6 (ref), u5 (ref), Sign (copy)
    u6 = u6 / (1 + u5 * (p23 * 60));
    Sign:PivotTo(Sign:GetPrimaryPartCFrame() * CFrame.Angles(0, math.rad(u6 / 2), 0));
end;

function InputBegan(p24: userdata)
    -- upvalues: u2 (ref), u4 (ref), u6 (ref), u5 (ref), u3 (ref)
    if ValidInput(p24) then
        u2 = u4.X;
        u6 = 0;
        u5 = 0.8;
        u3 = true;
    end;
end;

function InputChanged(p25)
    -- upvalues: u4 (ref), u3 (ref), u2 (ref), u6 (ref)
    u4 = p25.Position;

    if u3 then
        u6 = u6 + (p25.Position.X - u2);
        u2 = p25.Position.X;
    end;
end;

function InputEnded(p26)
    -- upvalues: u3 (ref), u5 (ref), u2 (ref), u4 (ref)
    if ValidInput(p26) then
        u3 = false;
        u5 = 0.04;
        u2 = u4.X;
    end;
end;

local u27 = game:GetService("RunService").Heartbeat:Connect(Heartbeat);
u27:Disconnect();
SignEditor:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 184
    -- upvalues: SignEditor (copy), u27 (ref), u6 (ref)
    if SignEditor.Visible then
        if u27.Connected ~= true then
            u27 = game:GetService("RunService").Heartbeat:Connect(Heartbeat);
        end;
    else
        if u27.Connected then
            u27:Disconnect();
        end;

        u6 = 0;
    end;
end);
Content.Create.MouseButton1Click:Connect(NewSignButton);
SignEditor.SignPreview.InputBegan:Connect(InputBegan);
SignEditor.SignPreview.InputChanged:Connect(InputChanged);
SignEditor.SignPreview.InputEnded:Connect(InputEnded);

return u1;