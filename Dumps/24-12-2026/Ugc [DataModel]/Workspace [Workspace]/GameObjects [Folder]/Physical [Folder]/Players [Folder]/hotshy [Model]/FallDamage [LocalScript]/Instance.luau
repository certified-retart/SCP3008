-- Decompiled with Potassium's decompiler.

local Humanoid = script.Parent:WaitForChild("Humanoid");
local HumanoidRootPart = script.Parent:WaitForChild("HumanoidRootPart");
local LocalPlayer = game.Players.LocalPlayer;
local Footstep = require(game:GetService("ReplicatedStorage").Modules.Footstep);
local client = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("source").client;

if game:GetService("VRService").VREnabled then
    script:Destroy();

    return;
end;

local HurtEffects = require(client.HurtEffects);
local InputFunctions = require(client.InputFunctions);
local DeathScreen = require(client.DeathScreen);
local ServiceModule = require(client.ServiceModule);
local Camera = require(client.Camera);
local u1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait();
local Event = u1:WaitForChild("System").Event;
local u2 = 0;
local u3 = Vector3.new(0, 0, 0);
local u4 = 100;
local u5 = 100;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.FilterDescendantsInstances = { script.Parent };
local Random_new_ret = Random.new(tick());

local function ApplyVelocity(p6) -- Line: 35
    -- upvalues: HumanoidRootPart (copy), u1 (copy)
    repeat
        game:GetService("RunService").Heartbeat:Wait();
    until math.abs(HumanoidRootPart.Velocity.Y) < 10;

    for _, child in pairs(u1:GetChildren()) do
        if child:IsA("BasePart") then
            child.Velocity = p6;
        end;
    end;
end;

ServiceModule.PlayerGui:WaitForChild("Hurt"):WaitForChild("GuiCache");
local u7 = false;
Humanoid.StateChanged:Connect(function(p8, p9) -- Line: 52
    -- upvalues: u2 (ref), u3 (ref), HumanoidRootPart (copy), InputFunctions (copy), u7 (ref), RaycastParams_new_ret (copy), Footstep (copy), ApplyVelocity (copy), Humanoid (copy), DeathScreen (copy), ServiceModule (copy), Event (copy), Random_new_ret (copy), Camera (copy), HurtEffects (copy)
    if p9 == Enum.HumanoidStateType.Freefall then
        u2 = 0;
        u3 = Vector3.new(0, 0, 0);

        repeat
            game:GetService("RunService").Heartbeat:Wait();
        until HumanoidRootPart.Velocity.Y < 0;

        u2 = HumanoidRootPart.Position.Y;

        repeat
            game:GetService("RunService").Heartbeat:Wait();
            local Velocity = HumanoidRootPart.Velocity;

            if math.abs(Velocity.Magnitude) > math.abs(u3.Magnitude) then
                u3 = Velocity;
            end;
        until math.abs(HumanoidRootPart.Velocity.Y) < 0;
    elseif p9 == Enum.HumanoidStateType.Landed or p8 == Enum.HumanoidStateType.Freefall then
        local v10 = InputFunctions.States.Sliding and 8 or 1;
        local v11 = u2 - HumanoidRootPart.Position.Y;
        task.spawn(function() -- Line: 71
            -- upvalues: u7 (ref), HumanoidRootPart (ref), RaycastParams_new_ret (ref), Footstep (ref)
            if u7 == true then
                return;
            end;

            u7 = true;
            local v12 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(-0, -100, -0), RaycastParams_new_ret);
            local v13;

            if v12 then
                v13 = v12.Instance.Material;
            else
                v13 = Enum.Material.Concrete;
            end;

            local TableFromMaterial = Footstep:GetTableFromMaterial(v13);
            local Sound = Instance.new("Sound");
            Sound.Volume = 0.4;
            Sound.SoundGroup = game.SoundService.Master.Environment.Footsteps;
            Sound.SoundId = Footstep:GetRandomSound(TableFromMaterial);
            Sound.Parent = HumanoidRootPart;
            Sound:Play();
            task.wait(0.8);
            Sound:Destroy();
            u7 = false;
        end);

        if 25 / (v10 == 1 and 1 or v10 / 2.5) < v11 then
            local Ray_new_ret = Ray.new(HumanoidRootPart.Position, Vector3.new(0, -4000, 0));
            local v14 = workspace:Raycast(Ray_new_ret.Origin, Ray_new_ret.Direction, RaycastParams_new_ret);
            local u15 = {
                Broken = false,
                Softened = false,
                Sound = nil,
                Model = nil,
                Range = v11 - 8 / v10,
                OriginalDamage = (v11 - 10 / v10) * ((v10 - 1) / 8 + 1.15),
                Sliding = InputFunctions.States.Sliding
            };
            u15.Damage = u15.OriginalDamage;

            if v14 then
                local Instance2 = v14.Instance;

                if Instance2.Parent:GetAttribute("Busy") == false then
                    if Instance2.Material.Name == "Fabric" and Instance2.Parent.Name:find("Bed") or Instance2.Parent.Name:find("Couch") then
                        u15.Softened = "fabric";
                        ApplyVelocity(Instance2.CFrame.UpVector * u3.Magnitude / 2);
                        u15.Damage = u15.Damage / 2;
                    elseif Instance2.Parent.Name:find("Beanbag") then
                        u15.Softened = "beanbag";
                        u15.Damage = u15.Damage / 3;
                    elseif Instance2.Parent.Name:find("DJUNGELSKOG") then
                        u15.Softened = "fabric";
                        u15.Damage = u15.Damage / 3.8;
                    elseif Instance2.Parent.Name:find("SAFETY PAD 9000") then
                        u15.Softened = "fabric";
                        u15.Damage = 0;
                    end;
                end;

                u15.Model = Instance2.Parent;
            elseif Humanoid.FloorMaterial == Enum.Material.Fabric then
                u15.Softened = "fabric";
                u15.Damage = u15.Damage / 1.5;
            end;

            if u15.Damage > Humanoid.Health then
                DeathScreen:SetFallDistance(v11);
                DeathScreen:SetDeathReason("FallDamage");
            end;

            if u15.Damage > Humanoid.MaxHealth / 1.2 then
                ServiceModule:CreateChatMessage(("You fell %i studs!"):format(v11), Color3.fromRGB(255, 162, 195));
            end;

            if u15.Damage > 50 then
                u15.Broken = true;
            end;

            if u15.Softened == false then
                if u15.Sliding == true then
                    u15.Sound = "large";
                elseif u15.Range > 54 then
                    u15.Sound = "large";
                elseif u15.Range > 33 then
                    u15.Sound = "medium";
                elseif u15.Range > 0 then
                    u15.Sound = "small";
                end;
            elseif u15.Softened == "fabric" then
                u15.Sound = "fabric";
            elseif u15.Softened == "beanbag" then
                u15.Sound = "beanbag";
            end;

            local u16 = v14.Position or HumanoidRootPart.Position - Vector3.new(0, 2, 0);
            coroutine.wrap(function() -- Line: 174
                -- upvalues: u16 (copy), u15 (copy)
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanTouch = false;
                Part.CanQuery = false;
                Part.Transparency = 1;
                Part.Size = Vector3.new(4, 0.5, 4);
                Part.CFrame = CFrame.new(u16 + Vector3.new(0, 0.2, 0));
                local v17 = script.Dust:Clone();
                v17.Parent = Part;
                Part.Parent = workspace.GameObjects.Physical.Map;
                v17:Emit((math.round(u15.Range / 1.2)));
                task.wait(v17.Lifetime.Max);
                Part:Destroy();
            end)();
            Event:FireServer("FallDamage", u15);
            local v18 = Random_new_ret:NextNumber(21, 26) * (Random_new_ret:NextInteger(1, 2) == 1 and 1 or -1) * (math.min(50, u15.Range) / 25);
            local math_rad_ret = math.rad(v18);
            Camera:ImpulseCameraRotation((Vector3.new(0, 0, math_rad_ret)));

            if Humanoid.Health ~= (1 / 0) and Humanoid.MaxHealth ~= (1 / 0) then
                HurtEffects:FallDamageShock(u15.Sound, math.min(6, u15.Damage / 28) * 1.5);
            end;
        end;

        local v19 = -math.clamp(v11 * 1.5, 0, 50) / (v10 + 10);
        Camera:ImpulseCameraPosition((Vector3.new(0, v19, 0)));
        u2 = 0;
    end;
end);

local function EnergyChanged() -- Line: 206
    -- upvalues: u5 (ref), u4 (ref), u1 (copy)
    u5 = u4;
    u4 = u1.Energy.Value;
end;

u1:GetAttributeChangedSignal("Energy"):Connect(EnergyChanged);