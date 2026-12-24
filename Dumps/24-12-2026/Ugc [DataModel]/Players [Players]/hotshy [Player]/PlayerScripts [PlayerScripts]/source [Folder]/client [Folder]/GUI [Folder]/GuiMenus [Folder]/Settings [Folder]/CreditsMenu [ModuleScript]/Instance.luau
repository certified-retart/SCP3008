-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Name = Players.LocalPlayer.Name;
local Credits = require(script.Parent.GuiNavigation).Gui.Menus.Credits;
local Buttons = Credits.Buttons;
local UserCredits = Credits.UserCredits;
local PlotCredits = Credits.PlotCredits;

function ShowUsers()
    -- upvalues: Buttons (copy), UserCredits (copy), PlotCredits (copy)
    Buttons.Users.ImageColor3 = Color3.fromRGB(93, 93, 93);
    Buttons.Plots.ImageColor3 = Color3.fromRGB(53, 53, 53);
    UserCredits.Visible = true;
    PlotCredits.Visible = false;
end;

function ShowPlots()
    -- upvalues: Buttons (copy), PlotCredits (copy), UserCredits (copy)
    Buttons.Plots.ImageColor3 = Color3.fromRGB(93, 93, 93);
    Buttons.Users.ImageColor3 = Color3.fromRGB(53, 53, 53);
    PlotCredits.Visible = true;
    UserCredits.Visible = false;
end;

Buttons.Users.Activated:Connect(ShowUsers);
Buttons.Plots.Activated:Connect(ShowPlots);
task.defer(function() -- Line: 31
    -- upvalues: Credits (copy), Players (copy), Name (copy)
    for _, descendant in pairs(Credits:GetDescendants()) do
        if descendant.Name == "!User" then
            task.wait();
            local Parent = descendant.Parent;
            local Attribute = descendant:GetAttribute("UserId");

            if Attribute ~= nil then
                local NameFromUserIdAsync = Players:GetNameFromUserIdAsync(Attribute);

                if NameFromUserIdAsync then
                    descendant.Text = NameFromUserIdAsync;
                    Parent.Name = NameFromUserIdAsync;

                    if NameFromUserIdAsync == Name then
                        Parent.BackgroundTransparency = 0.925;
                    end;
                end;
            end;
        end;
    end;
end);

return {};