-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local ContentProvider = game:GetService("ContentProvider");
local u1 = {
    _version = 1
};
u1.__index = u1;
local u2 = {
    version = "number",
    size = "number",
    count = "number",
    columns = "number",
    rows = "number",
    images = "table"
};

function u1.new(p3, p4) -- Line: 21
    -- upvalues: HttpService (copy), u2 (copy), u1 (copy)
    if type(p3) == "string" then
        p3 = HttpService:JSONDecode(p3);
    elseif type(p3) ~= "table" then
        error("Argument #1 (configuration) must be a JSON string or table.", 2);
    end;

    for i, v in p3 do
        if u2[i] == nil then
            error(("Invalid property name in Radial Image configuration: %s"):format(i), 2);
        end;

        if type(v) ~= u2[i] then
            error(("Invalid property type %q in Radial Image configuration: must be a %s."):format(i, u2[i]), 2);
        end;
    end;

    if p3.version ~= u1._version then
        error(("Passed configuration version does not match this module\'s version (which is %d)"):format(u1._version), 2);
    end;

    local v5 = {
        config = p3,
        label = p4
    };
    setmetatable(v5, u1);

    return v5;
end;

function u1.Preload(p6) -- Line: 48
    -- upvalues: ContentProvider (copy)
    if p6.label == nil then
        error("You must provide a label to RadialImage.new to use Preload", 2);
    end;

    p6.labels = {};

    for _, v in p6.config.images do
        local v7 = p6.label:Clone();
        v7.Image = v;
        v7.Visible = true;
        v7.Size = UDim2.new(0, 0, 0, 0);
        v7.Parent = p6.label.Parent;
        table.insert(p6.labels, v7);
    end;

    ContentProvider:PreloadAsync(p6.labels);

    for _, v in p6.labels do
        v.Visible = false;
    end;
end;

function u1.Destroy(p8) -- Line: 71
    for _, v in p8.labels do
        v:Destroy();
    end;

    p8.labels = nil;
end;

function u1.GetFromAlpha(p9, p10) -- Line: 79
    if type(p10) ~= "number" then
        error("Argument #1 (alpha) to GetFromAlpha must be a number.", 2);
    end;

    local count = p9.config.count;
    local size = p9.config.size;
    local columns = p9.config.columns;
    local rows = p9.config.rows;
    local v11 = p10 >= 1 and count - 1 or math.floor(p10 * count);
    local v12 = math.floor(v11 / (columns * rows)) + 1;
    local v13 = v11 - columns * rows * (v12 - 1);

    return v13 % columns * size, math.floor(v13 / columns) * size, v12;
end;

function u1.UpdateLabel(p14, p15, p16) -- Line: 94
    local v17 = p16 or p14.label;

    if type(p15) ~= "number" then
        error("Argument #1 (alpha) to UpdateLabel must be a number.", 2);
    end;

    if typeof(v17) ~= "Instance" or not (v17:IsA("ImageLabel") or v17:IsA("ImageButton")) then
        error(
            "Attempt to update label but no label has been given. Either pass the label as argument #2 to \"new\", or as argument #2 to \"UpdateLabel\".",
            2
        );
    end;

    local FromAlpha, v18, v19 = p14:GetFromAlpha(p15);
    v17.ImageRectSize = Vector2.new(p14.config.size, p14.config.size);
    v17.ImageRectOffset = Vector2.new(FromAlpha, v18);
    v17.Image = p15 <= 0 and "" or p14.config.images[v19];
end;

return u1;