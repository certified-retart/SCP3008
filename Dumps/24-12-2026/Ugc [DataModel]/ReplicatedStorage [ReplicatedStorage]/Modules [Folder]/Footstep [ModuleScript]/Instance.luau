-- Decompiled with Potassium's decompiler.

local u1 = {
    SoundIds = {
        Bass = { "rbxassetid://9126748907", "rbxassetid://9126748813", "rbxassetid://9126748580", "rbxassetid://9126748691", "rbxassetid://9126748431", "rbxassetid://9126748324", "rbxassetid://9126748239", "rbxassetid://9126748185", "rbxassetid://9126748045", "rbxassetid://9126747958" },
        Carpet = { "rbxassetid://9126748130", "rbxassetid://9126747861", "rbxassetid://9126747720", "rbxassetid://9126747529", "rbxassetid://9126747412", "rbxassetid://9126747283", "rbxassetid://9126746732", "rbxassetid://9126746837", "rbxassetid://9126747132", "rbxassetid://9126746984", "rbxassetid://9126746598", "rbxassetid://9126746481", "rbxassetid://9126746371", "rbxassetid://9126746291" },
        Concrete = { "rbxassetid://9126746167", "rbxassetid://9126746098", "rbxassetid://9126745995", "rbxassetid://9126745877", "rbxassetid://9126745774", "rbxassetid://9126745574", "rbxassetid://9126745336", "rbxassetid://9126745241", "rbxassetid://9126745445", "rbxassetid://9126745052", "rbxassetid://9126745141", "rbxassetid://9126745676", "rbxassetid://9126744969", "rbxassetid://9126744894", "rbxassetid://9126744639", "rbxassetid://9126744789", "rbxassetid://9126744481" },
        Dirt = { "rbxassetid://9126744390", "rbxassetid://9126744718", "rbxassetid://9126744263", "rbxassetid://9126744157", "rbxassetid://9126744066", "rbxassetid://9126744009", "rbxassetid://9126743796", "rbxassetid://9126743938", "rbxassetid://9126743711", "rbxassetid://9126743879", "rbxassetid://9126743613", "rbxassetid://9126743481", "rbxassetid://9126743338", "rbxassetid://9126743086" },
        Glass = { "rbxassetid://9126742971", "rbxassetid://9126742461", "rbxassetid://9126742875", "rbxassetid://9126742786", "rbxassetid://9126743193", "rbxassetid://9126742680", "rbxassetid://9126742582", "rbxassetid://9126742510" },
        Grass = { "rbxassetid://9126742396", "rbxassetid://9126741427", "rbxassetid://9126742333", "rbxassetid://9126742215", "rbxassetid://9126742271", "rbxassetid://9126742031", "rbxassetid://9126741934", "rbxassetid://9126742105", "rbxassetid://9126741826", "rbxassetid://9126741594", "rbxassetid://9126741512", "rbxassetid://9126741741", "rbxassetid://9126741674" },
        Gravel = { "rbxassetid://9126741273", "rbxassetid://9126740393", "rbxassetid://9126741200", "rbxassetid://9126741051", "rbxassetid://9126741128", "rbxassetid://9126740951", "rbxassetid://9126740802", "rbxassetid://9126740724", "rbxassetid://9126740524", "rbxassetid://9126740623" },
        Ladder = { "rbxassetid://9126740217", "rbxassetid://9126739039", "rbxassetid://9126740133", "rbxassetid://9126739947", "rbxassetid://9126740044", "rbxassetid://9126740305", "rbxassetid://9126739834", "rbxassetid://9126739622", "rbxassetid://9126739505", "rbxassetid://9126739406", "rbxassetid://9126739332", "rbxassetid://9126739229" },
        Metal_Auto = { "rbxassetid://9126739090", "rbxassetid://9126738967", "rbxassetid://9126738896", "rbxassetid://9126738732", "rbxassetid://9126738543", "rbxassetid://9126738634" },
        Metal_Chainlink = { "rbxassetid://9126738423", "rbxassetid://9126737791", "rbxassetid://9126738338", "rbxassetid://9126738197", "rbxassetid://9126738113", "rbxassetid://9126738032", "rbxassetid://9126737943", "rbxassetid://9126737853" },
        Metal_Grate = { "rbxassetid://9126737728", "rbxassetid://9126736554", "rbxassetid://9126737597", "rbxassetid://9126737668", "rbxassetid://9126737506", "rbxassetid://9126737412", "rbxassetid://9126737315", "rbxassetid://9126737212", "rbxassetid://9126736947", "rbxassetid://9126737081", "rbxassetid://9126736863", "rbxassetid://9126736806", "rbxassetid://9126736642", "rbxassetid://9126736721" },
        Metal_Solid = { "rbxassetid://9126736470", "rbxassetid://9126734921", "rbxassetid://9126736274", "rbxassetid://9126736354", "rbxassetid://9126736186", "rbxassetid://9126736049", "rbxassetid://9126735913", "rbxassetid://9126735734", "rbxassetid://9126735546", "rbxassetid://9126735474", "rbxassetid://9126735265", "rbxassetid://9126735374", "rbxassetid://9126735161", "rbxassetid://9126735028", "rbxassetid://9126735089", "rbxassetid://9126734972" },
        Mud = { "rbxassetid://9126734842", "rbxassetid://9126734314", "rbxassetid://9126734778", "rbxassetid://9126734710", "rbxassetid://9126734613", "rbxassetid://9126734499", "rbxassetid://9126734365", "rbxassetid://9126734432", "rbxassetid://9126734244" },
        Rubber = { "rbxassetid://9126734172", "rbxassetid://9126733896", "rbxassetid://9126734560", "rbxassetid://9126734010", "rbxassetid://9126733324", "rbxassetid://9126733766", "rbxassetid://9126733614", "rbxassetid://9126733493" },
        Sand = { "rbxassetid://9126733118", "rbxassetid://9126733408", "rbxassetid://9126733225", "rbxassetid://9126732675", "rbxassetid://9126732571", "rbxassetid://9126732962", "rbxassetid://9126732962", "rbxassetid://9126732457", "rbxassetid://9126732862", "rbxassetid://9126732776", "rbxassetid://9126732334", "rbxassetid://9126732253" },
        Snow = { "rbxassetid://9126732128", "rbxassetid://9126731099", "rbxassetid://9126732016", "rbxassetid://9126731951", "rbxassetid://9126731877", "rbxassetid://9126731632", "rbxassetid://9126731493", "rbxassetid://9126731343", "rbxassetid://9126731790", "rbxassetid://9126731243", "rbxassetid://9126731169", "rbxassetid://9126730861" },
        Tile = { "rbxassetid://9126730713", "rbxassetid://9126730782", "rbxassetid://9126731037", "rbxassetid://9126730980", "rbxassetid://9126730651", "rbxassetid://9126730563", "rbxassetid://9126730279", "rbxassetid://9126730403", "rbxassetid://9126730056", "rbxassetid://9126730172", "rbxassetid://9126729836", "rbxassetid://9126730472", "rbxassetid://9126729938", "rbxassetid://9126729706" },
        Wood = { "rbxassetid://9126931624", "rbxassetid://9126931515", "rbxassetid://9126931417", "rbxassetid://9126931322", "rbxassetid://9126931699", "rbxassetid://9126931235", "rbxassetid://9126931169", "rbxassetid://9126931026", "rbxassetid://9126930953", "rbxassetid://9126930885", "rbxassetid://9126930789", "rbxassetid://9126930647", "rbxassetid://9126930516", "rbxassetid://9126930598", "rbxassetid://9126930718" }
    },
    LandIds = { "rbxassetid://9135680199", "rbxassetid://9135680097", "rbxassetid://9135680022", "rbxassetid://9135679961", "rbxassetid://9135679893" }
};
u1.MaterialMap = {
    [Enum.Material.Slate] = u1.SoundIds.Concrete,
    [Enum.Material.Concrete] = u1.SoundIds.Concrete,
    [Enum.Material.Brick] = u1.SoundIds.Concrete,
    [Enum.Material.Cobblestone] = u1.SoundIds.Concrete,
    [Enum.Material.Sandstone] = u1.SoundIds.Concrete,
    [Enum.Material.Rock] = u1.SoundIds.Concrete,
    [Enum.Material.Basalt] = u1.SoundIds.Concrete,
    [Enum.Material.CrackedLava] = u1.SoundIds.Concrete,
    [Enum.Material.Asphalt] = u1.SoundIds.Concrete,
    [Enum.Material.Limestone] = u1.SoundIds.Concrete,
    [Enum.Material.Pavement] = u1.SoundIds.Concrete,
    [Enum.Material.Plastic] = u1.SoundIds.Tile,
    [Enum.Material.Marble] = u1.SoundIds.Tile,
    [Enum.Material.Neon] = u1.SoundIds.Tile,
    [Enum.Material.Granite] = u1.SoundIds.Tile,
    [Enum.Material.Wood] = u1.SoundIds.Wood,
    [Enum.Material.WoodPlanks] = u1.SoundIds.Wood,
    [Enum.Material.CorrodedMetal] = u1.SoundIds.Metal_Solid,
    [Enum.Material.DiamondPlate] = u1.SoundIds.Metal_Solid,
    [Enum.Material.Metal] = u1.SoundIds.Metal_Solid,
    [Enum.Material.Foil] = u1.SoundIds.Metal_Grate,
    [Enum.Material.Ground] = u1.SoundIds.Dirt,
    [Enum.Material.Grass] = u1.SoundIds.Grass,
    [Enum.Material.LeafyGrass] = u1.SoundIds.Grass,
    [Enum.Material.Fabric] = u1.SoundIds.Carpet,
    [Enum.Material.Pebble] = u1.SoundIds.Gravel,
    [Enum.Material.Snow] = u1.SoundIds.Snow,
    [Enum.Material.Sand] = u1.SoundIds.Sand,
    [Enum.Material.Salt] = u1.SoundIds.Sand,
    [Enum.Material.Ice] = u1.SoundIds.Glass,
    [Enum.Material.Glacier] = u1.SoundIds.Glass,
    [Enum.Material.Glass] = u1.SoundIds.Glass,
    [Enum.Material.SmoothPlastic] = u1.SoundIds.Rubber,
    [Enum.Material.ForceField] = u1.SoundIds.Rubber,
    [Enum.Material.Mud] = u1.SoundIds.Mud
};

function u1.CreateSoundGroup(p2: table, p3: userdata?, p4: string?, p5: table?, p6: boolean?) -- Line: 334
    -- upvalues: u1 (copy)
    if not p3 then
        warn("Parent not specified, Footstep folder parented to workspace");
    end;

    local v7 = p6 or false;
    local v8 = p5 or {};
    local v9 = p3 or workspace;
    local v10;

    if v7 then
        v10 = Instance.new("Folder");
        v10.Name = p4 or "Footsteps";
    else
        v10 = Instance.new("SoundGroup");
        v10.Volume = 1;
        v10.Name = p4 or "Footsteps";
    end;

    for i, v in u1.SoundIds do
        local v11 = 0;
        local v12;

        if v7 then
            v12 = Instance.new("Folder");
            v12.Name = i;
        else
            v12 = Instance.new("SoundGroup");
            v12.Volume = 1;
            v12.Name = i;
        end;

        local v13 = i;

        for _, v2 in v do
            v11 = v11 + 1;
            local Sound = Instance.new("Sound");
            Sound.Name = string.format("%s_%02i", v13:lower(), v11);

            if not v7 then
                Sound.SoundGroup = v12;
            end;

            for i2, v3 in v8 do
                Sound[i2] = v3;
            end;

            Sound.SoundId = v2;
            Sound.Parent = v12;
        end;

        v12.Parent = v10;
    end;

    v10.Parent = v9;

    return v10;
end;

function u1.GetTableFromMaterial(p14, p15) -- Line: 377
    -- upvalues: u1 (copy)
    if typeof(p15) == "string" then
        p15 = Enum.Material[p15];
    end;

    return u1.MaterialMap[p15];
end;

function u1.GetRandomSound(p16: table, p17: table) -- Line: 385
    return p17[math.random(#p17)];
end;

return u1;