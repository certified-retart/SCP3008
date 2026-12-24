-- Decompiled with Potassium's decompiler.

local MarketplaceService = game:GetService("MarketplaceService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local Buttons = require(script.Parent.GuiNavigation).Gui.Menus.Donations.Buttons;
local v1 = {
    ["15Robux"] = 460521287,
    ["30Robux"] = 460521665,
    ["60Robux"] = 460522088,
    ["150Robux"] = 611465371,
    ["300Robux"] = 1118665358,
    ["600Robux"] = 1118665496,
    ["1000Robux"] = 1118665555,
    ["5000Robux"] = 1118665618
};

for _, descendant in pairs(Buttons:GetDescendants()) do
    if descendant:IsA("GuiButton") then
        local u2 = v1[descendant.Name];

        if u2 then
            descendant.Activated:Connect(function() -- Line: 21
                -- upvalues: MarketplaceService (copy), LocalPlayer (copy), u2 (copy)
                local success, result = pcall(function() -- Line: 22
                    -- upvalues: MarketplaceService (ref), LocalPlayer (ref), u2 (ref)
                    MarketplaceService:PromptProductPurchase(LocalPlayer, u2);
                end);

                if not success then
                    warn("Donation Menu: " .. result);
                end;
            end);
        end;
    end;
end;

return {};