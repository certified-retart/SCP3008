-- Decompiled with Potassium's decompiler.

local v1 = {};
local Services = require(script.Parent.Services);
local u2 = "Default";
local SelectedCheck = Services.mapPresets.Default.SelectedCheck;
local u3 = false;
local u4 = true;
local u5 = true;
local u6 = false;

function MakeMap()
    -- upvalues: Services (copy), u3 (ref), u4 (ref), u6 (ref), u2 (ref)
    if not Services.ConfirmationGui.create("Regenerating the map will clear <b>EVERYTHING</b>, and may last a longer time and decrease your device\'s performance temporarily.\nAre you sure you want to continue?") then
        return;
    end;

    if u3 == true or game:GetService("ReplicatedStorage").ServerSettings:GetAttribute("MapLoaded") ~= true then
        return;
    end;

    u3 = true;
    local v7 = {
        Seed = Services.mapProperties.Seed.Input.TextBox.Text,
        Size = Vector2.new(Services.mapProperties.MapSize_X.Input.TextBox.Text, Services.mapProperties.MapSize_Y.Input.TextBox.Text),
        CeilingHeight = Services.mapProperties.CeilingHeight.Input.TextBox.Text,
        Pillars = u4,
        Snow = u6,
        PresetType = u2
    };
    Services.VipEvent:FireServer("GenerateMap", {
        MapInfo = v7
    });
    task.wait(5);
    u3 = false;
end;

function TogglePillars()
    -- upvalues: u4 (ref), Services (copy)
    u4 = not u4;
    Services.mapProperties.EnablePillars.Input.ImageRectOffset = u4 and Vector2.new(50, 0) or Vector2.zero;
end;

function ToggleSnow()
    -- upvalues: u6 (ref), Services (copy)
    u6 = not u6;
    Services.mapProperties.EnableSnow.Input.ImageRectOffset = u6 and Vector2.new(50, 0) or Vector2.zero;
end;

function ToggleSigns()
    -- upvalues: u5 (ref), Services (copy)
    u5 = not u5;
    Services.mapProperties.EnableSigns.Input.ImageRectOffset = u5 and Vector2.new(50, 0) or Vector2.zero;
end;

for _, child in pairs(Services.mapPresets:GetChildren()) do
    if not string.find(child.Name, "_") and child:IsA("ImageButton") then
        child.MouseButton1Click:Connect(function() -- Line: 54
            -- upvalues: u2 (ref), child (copy), SelectedCheck (copy)
            u2 = child.Name;
            SelectedCheck.Parent = child;
        end);
    end;
end;

Services.mapProperties.EnablePillars.Input.MouseButton1Click:Connect(TogglePillars);
Services.mapProperties.EnableSnow.Input.MouseButton1Click:Connect(ToggleSnow);
Services.generateButton.MouseButton1Click:Connect(MakeMap);

return v1;