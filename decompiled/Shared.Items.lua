-- Script path: game:GetService("ReplicatedStorage").Shared.Items
-- Decompile time: 25.70 ms

local Items_11, name, v1, v2, v3
local u0 = {}

local function V(a1, a2, a3) -- Line: 47; types: a1: number, a2: number, a3: number
    return (Vector3.new(a1, a2, a3))
end

u0.ORDER = {
    "Rope",
    "StoneAxe",
    "StonePickaxe",
    "RepairHammer",
    "Wrench",
    "Torch",
    "WoodenBucket",
    "SeedPouch",
    "ThrowingSpear",
    "WoodenHelmet",
    "WoodenChestplate",
    "Tunic",
    "BoneSpear",
    "HuntingBow",
    "Arrow",
    "BoneHelmet",
    "BoneChestplate",
    "LeatherVest",
    "Compass",
    "Bandage",
    "CopperAxe",
    "CopperPickaxe",
    "IronAxe",
    "IronPickaxe",
    "IronSpear",
    "IronSword",
    "CopperHelmet",
    "CopperChestplate",
    "IronHelmet",
    "IronChestplate",
    "IronChainmail",
    "PowerCell",
    "VitalGland",
    "MendInjector",
    "MutantSerum",
    "CrystalAxe",
    "CrystalPickaxe",
    "SteelAxe",
    "SteelPickaxe",
    "StarforgeHammer",
    "SteelSword",
    "SteelHelmet",
    "SteelChestplate",
    "SteelBlade",
    "SteelShoulderGuns",
    "StarfallRig",
    "ShadeHood",
    "ShadeSuit",
    "TrackerBand",
    "BountyTablet",
    "Hushfang",
}
u0.TROPHIES = {"SkitterClaws", "RavagerMantle", "NightstalkerMask", "DreadhornHorns"}
u0.TROPHY_SLOTS = {"Horns", "Mask", "Mantle", "Claws"}
u0.def = {
    SkitterClaws = {
        name = "Skitter Claws",
        desc = "Chitin guards with a Skitter's jaw hooked down each arm. Worn over any armour. Dropped by a Skitter. Use it to put it on.",
        tab = "Armour",
        wear = "Claws",
        trophy = "Right Arm",
        armour = 0.04,
        cost = {},
        size = Vector3.new(2.299999952316284, 2.299999952316284, 1.5),
    },
    RavagerMantle = {
        name = "Ravager Mantle",
        desc = "Slabs of a Ravager's back for your shoulders, its crest still on them. Worn over any armour. Dropped by a Ravager. Use it to put it on.",
        tab = "Armour",
        wear = "Mantle",
        trophy = "Right Arm",
        armour = 0.06,
        cost = {},
        size = Vector3.new(2.5999999046325684, 2, 1.7999999523162842),
    },
    NightstalkerMask = {
        name = "Nightstalker Mask",
        desc = "A Nightstalker's pale skull, worn as a mask. Goes over any helmet. Dropped by a Nightstalker. Use it to put it on.",
        tab = "Armour",
        wear = "Mask",
        trophy = "Head",
        mask = true,
        armour = 0.08,
        cost = {},
        size = Vector3.new(1.899999976158142, 2.299999952316284, 1.5),
    },
    DreadhornHorns = {
        name = "Dreadhorn Horns",
        desc = "The great horns of a Dreadhorn, the rock at their roots still hot. Go over any helmet. Dropped by a Dreadhorn. Use it to put it on.",
        tab = "Armour",
        wear = "Horns",
        trophy = "Head",
        armour = 0.1,
        cost = {},
        size = Vector3.new(4, 1, 1.75),
    },
    ShadeHood = {
        name = "Shade Hood",
        desc = "A dark hood woven with crystal thread. Worn with the Shade Suit, a Bounty Hunter nearly disappears out of a fight. Use it to put it on.",
        tab = "Armour",
        wear = "Head",
        armour = 0.04,
        full = true,
        job = "BountyHunter",
        stage = 3,
        at = "Bounty",
        cost = {{"Cloth", 3}, {"Leather", 1}, {"CrystalShard", 2}},
        size = Vector3.new(1.7000000476837158, 1.7999999523162842, 1.7999999523162842),
    },
    ShadeSuit = {
        name = "Shade Suit",
        desc = "Soft dark plates over cloth that bends the light. Worn with the Shade Hood, a Bounty Hunter nearly disappears out of a fight. Use it to put it on.",
        tab = "Armour",
        wear = "Torso",
        armour = 0.07,
        full = true,
        job = "BountyHunter",
        stage = 3,
        at = "Bounty",
        cost = {{"Cloth", 5}, {"Leather", 3}, {"CrystalShard", 3}, {"PowerCell", 1}},
        size = Vector3.new(2.5, 2.200000047683716, 1.5),
    },
    TrackerBand = {
        name = "Tracker Band",
        desc = "A receiver strapped to your left forearm. While you hunt a bounty it shows the way to them, how far, and on which planet. Use it to put it on.",
        tab = "Tools",
        wear = "Wrist",
        job = "BountyHunter",
        stage = 3,
        at = "Bounty",
        cost = {{"Leather", 1}, {"CopperIngot", 2}, {"CrystalShard", 1}, {"PowerCell", 1}},
        size = Vector3.new(1.2999999523162842, 0.8999999761581421, 1.2999999523162842),
    },
    BountyTablet = {
        name = "Bounty Tablet",
        desc = "A hunter's tablet with a line to every Bounty Post. Use it in your hand to see the most wanted and take a bounty from anywhere.",
        tab = "Tools",
        grip = "tablet",
        tablet = true,
        job = "BountyHunter",
        stage = 3,
        at = "Bounty",
        cost = {{"SteelIngot", 2}, {"CopperIngot", 3}, {"CrystalShard", 2}, {"PowerCell", 2}, {"Leather", 1}},
        size = Vector3.new(1.0199999809265137, 1.659999966621399, 0.2199999988079071),
    },
    Hushfang = {
        name = "Hushfang",
        desc = "A suppressed blaster that a Bounty Hunter alone can fire. Four quiet shots, then it reloads by itself. Headshots hurt more, and the first shot out of the cloak hits hardest.",
        tab = "Weapons",
        grip = "hush",
        hush = true,
        job = "BountyHunter",
        stage = 3,
        at = "Bounty",
        cost = {{"PowerCell", 2}, {"SteelIngot", 6}, {"CrystalShard", 4}, {"Leather", 3}, {"Bone", 2}},
        size = Vector3.new(0.699999988079071, 2.200000047683716, 3.5),
    },
    StarfallRig = {
        name = "Starfall Rig",
        desc = "A starmetal flight rig worn on the back. Press V to take off and fly; it refuels when you land. Use it to put it on.",
        tab = "Armour",
        wear = "Back",
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"SteelIngot", 16}, {"PowerCell", 4}, {"CrystalShard", 12}},
        size = Vector3.new(2.799999952316284, 2.9000000953674316, 1.2000000476837158),
    },
    Rope = {
        name = "Rope",
        desc = "Twisted plant fiber. Binds tools together.",
        tab = "Mats",
        grip = "bundle",
        cost = {{"Fiber", 2}},
        size = Vector3.new(1, 1, 1),
    },
    StoneAxe = {
        name = "Stone Axe",
        desc = "A sharp stone head bound to a haft. Every tree gives more logs and sticks.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        cost = {{"Stick", 4}, {"Stone", 3}, {"Rope", 1}},
        yield = {tree = true},
        size = Vector3.new(1, 3.4000000953674316, 1),
    },
    StonePickaxe = {
        name = "Stone Pickaxe",
        desc = "Every rock and ore vein gives more stone and ore.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        mine = 1,
        cost = {{"Stick", 3}, {"Stone", 4}, {"Rope", 1}},
        yield = {rock = true, ore = true},
        size = Vector3.new(1, 3.4000000953674316, 2),
    },
    RepairHammer = {
        name = "Repair Hammer",
        desc = "A heavy stone mallet. Swing it at one of your nation's damaged buildings to mend it.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        cost = {{"Stick", 4}, {"Stone", 5}},
        size = Vector3.new(1, 2.5999999046325684, 1),
    },
    Wrench = {
        name = "Wrench",
        desc = "Hold it at a building: use its Move option (G) to pick it up and place it again (turn it with Turn / R), or its Take apart option (X) (its materials and anything stored in it come back). Only whoever put it down, or your leader, can.",
        tab = "Tools",
        grip = "shaft",
        cost = {{"Stick", 3}, {"Stone", 3}, {"Rope", 1}},
        size = Vector3.new(1, 2.5999999046325684, 1),
    },
    Torch = {
        name = "Torch",
        desc = "A bundle of dry fiber on a stick. Hold it out to light the dark.",
        tab = "Tools",
        grip = "shaft",
        cost = {{"Stick", 3}, {"Fiber", 2}},
        size = Vector3.new(0.6000000238418579, 2.9000000953674316, 0.6000000238418579),
    },
    WoodenBucket = {
        name = "Wooden Bucket",
        desc = "Carries water from a well to your crops.",
        tab = "Tools",
        grip = "hang",
        cost = {{"Stick", 6}, {"Rope", 2}},
        size = Vector3.new(1.100000023841858, 1.7999999523162842, 1.100000023841858),
    },
    SeedPouch = {
        name = "Seed Pouch",
        desc = "A cloth pouch you tie on your waistband. Use it to put it on: then you can carry 100 of each kind of seed (3 without it).",
        tab = "Tools",
        grip = "hang",
        wear = "Waist",
        cost = {{"Fiber", 3}, {"Rope", 1}},
        size = Vector3.new(0.8999999761581421, 1.399999976158142, 0.8999999761581421),
    },
    Bandage = {
        name = "Bandage",
        desc = "A roll of clean cloth. Use it in your hand to wrap a wound (a hit stops you): heals a good share of your health over a few seconds. Then you must wait before healing again.",
        tab = "Tools",
        grip = "bundle",
        stage = 2,
        cost = {{"Cloth", 1}, {"Fiber", 2}},
        size = Vector3.new(0.699999988079071, 0.75, 0.75),
    },
    ThrowingSpear = {
        name = "Spear",
        desc = "A light spear with a knapped stone point. Use to stab; hold AIM (right click) to aim, then throw (left click / let go).",
        tab = "Weapons",
        grip = "shaft",
        job = "Warrior",
        melee = 16,
        cost = {{"Stick", 5}, {"Stone", 3}, {"Rope", 1}},
        size = Vector3.new(0.4000000059604645, 6.300000190734863, 0.4000000059604645),
    },
    WoodenHelmet = {
        name = "Wooden Helmet",
        desc = "A cap of carved wooden slats. Use it to put it on.",
        tab = "Armour",
        wear = "Head",
        armour = 0.08,
        job = "Warrior",
        cost = {{"Stick", 6}, {"Rope", 2}},
        size = Vector3.new(1.600000023841858, 0.8999999761581421, 1.600000023841858),
    },
    WoodenChestplate = {
        name = "Wooden Chestplate",
        desc = "Bound planks over your chest, with shoulder guards. Use it to put it on.",
        tab = "Armour",
        wear = "Torso",
        armour = 0.15,
        job = "Warrior",
        cost = {{"Stick", 6}, {"Rope", 2}},
        size = Vector3.new(2.4000000953674316, 2, 1.399999976158142),
    },
    Tunic = {
        name = "Tunic",
        desc = "A coarse cloth tunic. Worn under armour. Use it to put it on.",
        tab = "Armour",
        wear = "Under",
        armour = 0.04,
        job = "Tailor",
        cost = {{"Rope", 1}, {"Cloth", 2}},
        size = Vector3.new(2.200000047683716, 2.200000047683716, 1.2000000476837158),
    },
    BoneSpear = {
        name = "Bone Spear",
        desc = "A spear tipped with a sharpened bone point. Hits harder than stone. Use to stab; hold AIM (right click) to aim, then throw (left click / let go).",
        tab = "Weapons",
        grip = "shaft",
        job = "Hunter",
        melee = 20,
        cost = {{"Stick", 4}, {"Bone", 2}, {"Rope", 1}},
        size = Vector3.new(0.4000000059604645, 6.300000190734863, 0.4000000059604645),
    },
    HuntingBow = {
        name = "Hunting Bow",
        desc = "A bent stave strung with twisted sinew. Hold AIM (right click) to draw and aim, then loose an arrow (left click / let go).",
        tab = "Weapons",
        grip = "bow",
        hand = "Left",
        job = "Hunter",
        cost = {{"Stick", 5}, {"Bone", 2}, {"Rope", 2}},
        size = Vector3.new(0.6000000238418579, 4, 0.800000011920929),
    },
    Arrow = {
        name = "Arrow",
        desc = "A straight shaft with a bone head and cloth vanes. The Hunting Bow shoots one per shot; one that misses can be picked up again. One craft makes 5.",
        tab = "Weapons",
        makes = 5,
        grip = "shaft",
        job = "Hunter",
        cost = {{"Stick", 2}, {"Bone", 1}, {"Fiber", 1}},
        size = Vector3.new(0.30000001192092896, 2.700000047683716, 0.30000001192092896),
    },
    BoneHelmet = {
        name = "Bone Helmet",
        desc = "Curved bone plates lashed into a cap, a row of teeth along the brow. Use it to put it on.",
        tab = "Armour",
        wear = "Head",
        armour = 0.1,
        job = "Hunter",
        cost = {{"Bone", 3}, {"Rope", 2}},
        size = Vector3.new(1.600000023841858, 1, 1.600000023841858),
    },
    BoneChestplate = {
        name = "Bone Chestplate",
        desc = "Rows of flat bones bound over the chest, with bone shoulder caps. Use it to put it on.",
        tab = "Armour",
        wear = "Torso",
        armour = 0.18,
        job = "Hunter",
        cost = {{"Bone", 3}, {"Rope", 2}},
        size = Vector3.new(2.4000000953674316, 2, 1.399999976158142),
    },
    LeatherVest = {
        name = "Leather Vest",
        desc = "A sleeveless vest of tanned leather, laced at the front. Worn under armour. Use it to put it on.",
        tab = "Armour",
        wear = "Under",
        armour = 0.07,
        job = "Hunter",
        cost = {{"Leather", 2}, {"Rope", 1}},
        size = Vector3.new(2.200000047683716, 2.200000047683716, 1.2000000476837158),
    },
    Compass = {
        name = "Compass",
        desc = "A copper case with a needle that always points home. Hold it: the needle swings to your town hall. In space it shows the way home from your bag.",
        tab = "Tools",
        grip = "bundle",
        stage = 2,
        cost = {{"IronIngot", 1}, {"CopperIngot", 2}},
        size = Vector3.new(0.8999999761581421, 0.4000000059604645, 0.8999999761581421),
    },
    CopperAxe = {
        name = "Copper Axe",
        desc = "A flared copper blade. Chops faster than stone and every tree gives more.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        power = 2,
        stage = 2,
        at = "Smith",
        cost = {{"Stick", 2}, {"Rope", 1}, {"CopperIngot", 5}},
        yield = {tree = true},
        size = Vector3.new(1, 3.4000000953674316, 1),
    },
    CopperPickaxe = {
        name = "Copper Pickaxe",
        desc = "Breaks rock and ore faster than stone, and they give more.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        mine = 1,
        power = 2,
        stage = 2,
        at = "Smith",
        cost = {{"Stick", 2}, {"Rope", 1}, {"CopperIngot", 5}},
        yield = {rock = true, ore = true},
        size = Vector3.new(1, 3.4000000953674316, 2),
    },
    IronAxe = {
        name = "Iron Axe",
        desc = "A heavy bearded iron axe. Chops faster than copper and every tree gives more logs.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        power = 3,
        stage = 2,
        at = "Smith",
        cost = {{"Stick", 2}, {"Rope", 1}, {"IronIngot", 7}},
        yield = {tree = true},
        size = Vector3.new(1, 3.5999999046325684, 1.2000000476837158),
    },
    IronPickaxe = {
        name = "Iron Pickaxe",
        desc = "A long iron spike. Hard enough to break crystals.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        mine = 2,
        power = 3,
        stage = 2,
        at = "Smith",
        cost = {{"Stick", 2}, {"Rope", 1}, {"IronIngot", 7}},
        yield = {rock = true, ore = true, crystal = true},
        size = Vector3.new(1, 3.5999999046325684, 2.200000047683716),
    },
    IronSpear = {
        name = "Iron Spear",
        desc = "A leaf-shaped iron point on an ash shaft. Use to stab; hold AIM (right click) to aim, then throw (left click / let go).",
        tab = "Weapons",
        grip = "shaft",
        job = "Warrior",
        melee = 26,
        stage = 2,
        at = "Smith",
        cost = {{"Stick", 4}, {"Rope", 2}, {"IronIngot", 7}},
        size = Vector3.new(0.4000000059604645, 6.300000190734863, 0.4000000059604645),
    },
    IronSword = {
        name = "Iron Sword",
        desc = "A straight double-edged iron blade. Swing to slash, plus a heavy slash (R).",
        tab = "Weapons",
        grip = "shaft",
        job = "Warrior",
        melee = 15,
        sword = true,
        stage = 2,
        at = "Smith",
        cost = {{"Stick", 1}, {"Rope", 1}, {"IronIngot", 10}},
        size = Vector3.new(0.5, 4.300000190734863, 0.8999999761581421),
    },
    CopperHelmet = {
        name = "Copper Helmet",
        desc = "A crested copper war helm with cheek and neck guards. Use it to put it on.",
        tab = "Armour",
        wear = "Head",
        armour = 0.12,
        job = "Warrior",
        stage = 2,
        at = "Smith",
        cost = {{"Rope", 3}, {"CopperIngot", 11}},
        size = Vector3.new(1.7000000476837158, 1.600000023841858, 1.899999976158142),
    },
    CopperChestplate = {
        name = "Copper Chestplate",
        desc = "A copper cuirass with a chest boss, banded belly, leather skirt and bracers. Use it to put it on.",
        tab = "Armour",
        wear = "Torso",
        armour = 0.22,
        full = true,
        job = "Warrior",
        stage = 2,
        at = "Smith",
        cost = {{"Rope", 4}, {"CopperIngot", 15}},
        size = Vector3.new(2.4000000953674316, 2, 1.399999976158142),
    },
    IronHelmet = {
        name = "Iron Helmet",
        desc = "A knight's great helm of iron over the whole head, with eye slits. Use it to put it on.",
        tab = "Armour",
        wear = "Head",
        armour = 0.16,
        full = true,
        job = "Warrior",
        stage = 2,
        at = "Smith",
        cost = {{"Rope", 4}, {"IronIngot", 16}},
        size = Vector3.new(1.7000000476837158, 1.850000023841858, 1.75),
    },
    IronChestplate = {
        name = "Iron Chestplate",
        desc = "Knight's plate: a ridged breastplate, a fauld over the hips, finned pauldrons and vambraces. Use it to put it on.",
        tab = "Armour",
        wear = "Torso",
        armour = 0.3,
        full = true,
        job = "Warrior",
        stage = 2,
        at = "Smith",
        cost = {{"Rope", 5}, {"IronIngot", 22}},
        size = Vector3.new(2.5, 2.0999999046325684, 1.5),
    },
    IronChainmail = {
        name = "Iron Chainmail",
        desc = "A shirt of riveted iron rings with sleeves and a skirt to the thigh. Worn under plate, or on its own. Use it to put it on.",
        tab = "Armour",
        wear = "Under",
        armour = 0.1,
        job = "Warrior",
        stage = 2,
        at = "Smith",
        cost = {{"Rope", 2}, {"IronIngot", 13}},
        size = Vector3.new(2.299999952316284, 2.5999999046325684, 1.399999976158142),
    },
    PowerCell = {
        name = "Power Cell",
        desc = "A glowing crystal core in a steel and copper case. Spacecraft are built with them.",
        tab = "Mats",
        grip = "bundle",
        stage = 3,
        cost = {{"CopperIngot", 1}, {"IronIngot", 1}, {"CrystalShard", 2}},
        size = Vector3.new(0.699999988079071, 1.2000000476837158, 0.699999988079071),
    },
    MendInjector = {
        name = "Mend Injector",
        desc = "A sealed pen of glowing mending serum. Use it in your hand to jab it in: heals most of your health in two seconds. Then you must wait a while before healing again.",
        tab = "Tools",
        grip = "bundle",
        stage = 3,
        at = "BioLab",
        cost = {{"VitalGland", 1}, {"PowerCell", 1}, {"CrystalShard", 1}},
        size = Vector3.new(1.2999999523162842, 0.30000001192092896, 0.30000001192092896),
    },
    VitalGland = {
        name = "Vital Gland",
        desc = "A living gland grown in a lab from animal tissue, warm and faintly glowing. Mending serums are made from it.",
        tab = "Mats",
        grip = "bundle",
        stage = 3,
        at = "BioLab",
        cost = {{"Meat", 2}, {"Bone", 1}, {"CrystalShard", 1}},
        size = Vector3.new(0.8999999761581421, 0.6000000238418579, 0.6000000238418579),
    },
    MutantSerum = {
        name = "Mutant Serum",
        desc = "A heavy syringe of dark, murky serum. Inject someone strapped into a Bio Lab's Mutation Rack: most die, a few wake with a power.",
        tab = "Tools",
        grip = "bundle",
        stage = 3,
        at = "BioLab",
        cost = {{"VitalGland", 2}, {"PowerCell", 1}, {"SteelIngot", 1}},
        size = Vector3.new(1.5, 0.36000001430511475, 0.36000001430511475),
    },
    CrystalAxe = {
        name = "Crystal Axe",
        desc = "A blade of cut crystal set in dark steel. Chops faster than iron and every tree gives the most logs.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        power = 4,
        stage = 3,
        at = "Smith",
        cost = {{"IronIngot", 6}, {"CrystalShard", 8}},
        yield = {tree = true},
        size = Vector3.new(1, 3.799999952316284, 1.7999999523162842),
    },
    CrystalPickaxe = {
        name = "Crystal Pickaxe",
        desc = "Two crystal points set in dark steel. Breaks rock, ore and crystals faster than iron, and they give the most.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        mine = 3,
        power = 4,
        stage = 3,
        at = "Smith",
        cost = {{"IronIngot", 6}, {"CrystalShard", 8}},
        yield = {rock = true, ore = true, crystal = true},
        size = Vector3.new(1, 3.5999999046325684, 2.200000047683716),
    },
    SteelAxe = {
        name = "Starmetal Axe",
        desc = "A broad blade of folded starmetal on an iron-shod haft. The best axe: chops hardest and every tree gives the most.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        power = 5,
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"Stick", 2}, {"Rope", 1}, {"SteelIngot", 6}},
        yield = {tree = true},
        size = Vector3.new(1, 3.799999952316284, 1.600000023841858),
    },
    SteelPickaxe = {
        name = "Starmetal Pickaxe",
        desc = "A long double-pointed starmetal head. The best pickaxe: breaks rock, ore, crystal and starmetal hardest, and they give the most.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        mine = 3,
        power = 5,
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"Stick", 2}, {"Rope", 1}, {"SteelIngot", 6}},
        yield = {rock = true, ore = true, crystal = true},
        size = Vector3.new(1, 3.700000047683716, 2.5999999046325684),
    },
    StarforgeHammer = {
        name = "Starforge Hammer",
        desc = "A starmetal mallet with a live core. Swing it at one of your nation's damaged ships or mechs to repair it (not during a fight). Mends buildings too, twice as fast as the Repair Hammer.",
        tab = "Tools",
        grip = "shaft",
        swing = true,
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"Stick", 2}, {"SteelIngot", 4}, {"CrystalShard", 2}, {"PowerCell", 1}},
        size = Vector3.new(1, 2.799999952316284, 1.399999976158142),
    },
    SteelSword = {
        name = "Starmetal Sword",
        desc = "A long blued starmetal blade with a fuller and a cross guard. Hits harder than iron. Swing to slash, plus a heavy slash (R).",
        tab = "Weapons",
        grip = "shaft",
        job = "Warrior",
        melee = 19,
        sword = true,
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"Stick", 1}, {"Rope", 1}, {"SteelIngot", 9}},
        size = Vector3.new(0.5, 4.599999904632568, 1),
    },
    SteelHelmet = {
        name = "Starmetal Helmet",
        desc = "A faceted war helm of dark starmetal: a glowing V visor under a heavy brow, swept-back fins, cold light in its seams. Use it to put it on.",
        tab = "Armour",
        wear = "Head",
        armour = 0.2,
        full = true,
        job = "Warrior",
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"Rope", 3}, {"SteelIngot", 11}},
        size = Vector3.new(1.7999999523162842, 2, 1.899999976158142),
    },
    SteelChestplate = {
        name = "Starmetal Chestplate",
        desc = "Dark starmetal plate with angular chest and chevron plates over glowing seams, spiked pauldrons and finned vambraces. Use it to put it on.",
        tab = "Armour",
        wear = "Torso",
        armour = 0.36,
        full = true,
        job = "Warrior",
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"Rope", 5}, {"SteelIngot", 16}},
        size = Vector3.new(2.700000047683716, 2.299999952316284, 1.7000000476837158),
    },
    SteelBlade = {
        name = "Riftblade",
        desc = "A starmetal hilt that holds a blade of living crystal light. The deadliest blade there is: swing to slash wide. It glows in your nation's color; one in a hundred comes out black or white.",
        tab = "Weapons",
        grip = "shaft",
        job = "Warrior",
        melee = 44,
        slash = true,
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"PowerCell", 3}, {"SteelIngot", 9}, {"CrystalShard", 8}},
        size = Vector3.new(0.30000001192092896, 5.400000095367432, 0.550000011920929),
    },
    SteelShoulderGuns = {
        name = "Starmetal Shoulder Rotaries",
        desc = "A rotary gun over each shoulder on starmetal struts. Use to put them on; toggle gun view (Z / GUNS), then fire. They overheat.",
        tab = "Weapons",
        wear = "Shoulders",
        guns = true,
        job = "Warrior",
        stage = 3,
        at = "Smith",
        smith = 2,
        cost = {{"PowerCell", 5}, {"SteelIngot", 14}, {"CopperIngot", 12}},
        size = Vector3.new(2.9000000953674316, 1.399999976158142, 2),
    },
}
u0.LAUNCH = {
    ThrowingSpear = {
        speed = 95,
        lift = 8,
        gravity = 70,
        damage = 34,
        model = "ThrowingSpear",
        spent = true,
        gap = 0.8,
        anim = "Spear",
    },
    BoneSpear = {
        speed = 100,
        lift = 8,
        gravity = 70,
        damage = 42,
        model = "BoneSpear",
        spent = true,
        gap = 0.8,
        anim = "Spear",
    },
    IronSpear = {
        speed = 105,
        lift = 8,
        gravity = 70,
        damage = 50,
        model = "IronSpear",
        spent = true,
        gap = 0.8,
        anim = "Spear",
    },
    HuntingBow = {
        speed = 165,
        lift = 3,
        gravity = 55,
        damage = 22,
        model = "Arrow",
        spent = false,
        gap = 0.9,
        anim = "Bow",
        ammo = "Arrow",
    },
}

for i, j in u0.def do
    j.key = i
end

u0.HEAL = {
    Bandage = {
        channel = 2.5,
        heal = 0.35,
        over = 4,
        cool = 20,
        anim = "Bandage",
    },
    MendInjector = {
        channel = 0.7,
        heal = 0.6,
        over = 2,
        cool = 45,
        anim = "Inject",
    },
}
local PlanetNodes = require(script.Parent:WaitForChild("PlanetNodes"))
local MeshKeep = require(script.Parent:WaitForChild("MeshKeep"))
local BladeColor = require(script.Parent:WaitForChild("BladeColor"))

for k, n in u0.def do
    Items_11 = PlanetNodes.Items
    v1 = {
        carry = false,
        name = n.name,
        size = n.size,
        material = Enum.Material.Wood,
    }
    Items_11[k] = v1
end

PlanetNodes.Items.Cloth = {
    name = "Cloth",
    carry = false,
    size = Vector3.new(1, 0.4000000059604645, 0.75),
    color = Color3.fromRGB(206, 190, 158),
    material = Enum.Material.Fabric,
}
PlanetNodes.Items.CopperIngot = {
    name = "Copper Ingot",
    carry = false,
    size = Vector3.new(1.2000000476837158, 0.41999998688697815, 0.6000000238418579),
    color = Color3.fromRGB(184, 108, 64),
    material = Enum.Material.Metal,
}
PlanetNodes.Items.IronIngot = {
    name = "Iron Ingot",
    carry = false,
    size = Vector3.new(1.2000000476837158, 0.41999998688697815, 0.6000000238418579),
    color = Color3.fromRGB(128, 130, 136),
    material = Enum.Material.Metal,
}
PlanetNodes.Items.HotIronOre = {
    name = "Hot Iron Ore",
    carry = false,
    size = Vector3.new(1, 0.75, 1),
    color = Color3.fromRGB(255, 160, 64),
    material = Enum.Material.Neon,
}
PlanetNodes.Items.HotCopperOre = {
    name = "Hot Copper Ore",
    carry = false,
    size = Vector3.new(1, 0.75, 1),
    color = Color3.fromRGB(255, 104, 72),
    material = Enum.Material.Neon,
}
PlanetNodes.Items.HotSteel = {
    name = "Hot Starmetal",
    carry = false,
    size = Vector3.new(1, 0.75, 1),
    color = Color3.fromRGB(255, 214, 160),
    material = Enum.Material.Neon,
}
PlanetNodes.Items.SteelIngot = {
    name = "Starmetal Ingot",
    carry = false,
    size = Vector3.new(1.2999999523162842, 0.41999998688697815, 0.6000000238418579),
    color = Color3.fromRGB(112, 124, 142),
    material = Enum.Material.Metal,
}
PlanetNodes.Items.CrystalShard = {
    name = "Crystal Shard",
    carry = false,
    size = Vector3.new(0.800000011920929, 1, 0.800000011920929),
    color = Color3.fromRGB(150, 84, 222),
    material = Enum.Material.Glass,
}
PlanetNodes.Items.PrisonKey = {
    name = "Prison Key",
    carry = false,
    size = Vector3.new(0.699999988079071, 0.20000000298023224, 1.600000023841858),
    color = Color3.fromRGB(128, 130, 136),
    material = Enum.Material.Metal,
}
u0.TABS = {"All", "Tools", "Mats", "Weapons", "Armour"}
u0.PAINT = {
    wood = {
        variant = "ItemWood",
        color = Color3.fromRGB(122, 84, 54),
        material = Enum.Material.Wood,
    },
    stone = {
        variant = "ItemStone",
        color = Color3.fromRGB(104, 102, 98),
        material = Enum.Material.Slate,
    },
    rope = {
        variant = "ItemRope",
        color = Color3.fromRGB(196, 168, 118),
        material = Enum.Material.Fabric,
    },
    fiber = {
        variant = "ItemFiber",
        color = Color3.fromRGB(176, 146, 90),
        material = Enum.Material.Fabric,
    },
    cloth = {
        variant = "ItemCloth",
        color = Color3.fromRGB(206, 190, 158),
        material = Enum.Material.Fabric,
    },
    berry = {
        variant = "ItemSkin",
        tint = true,
        color = Color3.fromRGB(196, 40, 80),
        material = Enum.Material.Plastic,
    },
    grub = {
        variant = "ItemSkin",
        tint = true,
        color = Color3.fromRGB(236, 222, 170),
        material = Enum.Material.Plastic,
    },
    head = {
        variant = "ItemSkin",
        color = Color3.fromRGB(92, 58, 38),
        material = Enum.Material.Plastic,
    },
    cap = {
        variant = "ItemCap",
        tint = true,
        color = Color3.fromRGB(170, 120, 80),
        material = Enum.Material.Plastic,
    },
    gills = {
        variant = "ItemFlesh",
        color = Color3.fromRGB(226, 214, 190),
        material = Enum.Material.Fabric,
    },
    roast = {
        variant = "ItemRoast",
        tint = true,
        color = Color3.fromRGB(128, 82, 50),
        material = Enum.Material.Plastic,
    },
    toast = {
        variant = "ItemFlesh",
        color = Color3.fromRGB(176, 128, 82),
        material = Enum.Material.Fabric,
    },
    char = {
        variant = "ItemRoast",
        color = Color3.fromRGB(58, 36, 24),
        material = Enum.Material.Plastic,
    },
    dried = {
        variant = "ItemRoast",
        tint = true,
        color = Color3.fromRGB(112, 64, 46),
        material = Enum.Material.Plastic,
    },
    strands = {
        variant = "ItemFiber",
        tint = true,
        color = Color3.fromRGB(176, 146, 90),
        material = Enum.Material.Fabric,
    },
    meat = {
        variant = "ItemMeat",
        tint = true,
        color = Color3.fromRGB(186, 62, 58),
        material = Enum.Material.Plastic,
    },
    bone = {
        variant = "ItemHorn",
        color = Color3.fromRGB(226, 214, 186),
        material = Enum.Material.Plastic,
    },
    fur = {
        variant = "ItemFur",
        tint = true,
        color = Color3.fromRGB(196, 160, 120),
        material = Enum.Material.Fabric,
    },
    leather = {
        variant = "ItemHog",
        color = Color3.fromRGB(132, 86, 52),
        material = Enum.Material.Plastic,
    },
    trim = {color = Color3.fromRGB(222, 178, 64), material = Enum.Material.Plastic},
    emblem = {color = Color3.fromRGB(222, 178, 64), material = Enum.Material.Metal},
    wearmain = {color = Color3.fromRGB(150, 150, 156), material = Enum.Material.Plastic},
    weartrim = {color = Color3.fromRGB(232, 222, 196), material = Enum.Material.Plastic},
    leaf = {
        variant = "ItemFiber",
        color = Color3.fromRGB(92, 146, 58),
        material = Enum.Material.Fabric,
    },
    copper = {color = Color3.fromRGB(184, 108, 64), material = Enum.Material.Metal},
    iron = {color = Color3.fromRGB(128, 130, 136), material = Enum.Material.Metal},
    mail = {
        variant = "ItemMail",
        color = Color3.fromRGB(150, 152, 158),
        material = Enum.Material.Metal,
    },
    mailshell = {
        variant = "ItemMail",
        color = Color3.fromRGB(150, 152, 158),
        material = Enum.Material.Metal,
    },
    crystal = {
        transparency = 0.08,
        tint = true,
        color = Color3.fromRGB(150, 84, 222),
        material = Enum.Material.Glass,
    },
    needle = {color = Color3.fromRGB(196, 52, 44), material = Enum.Material.SmoothPlastic},
    hot = {
        tint = true,
        color = Color3.fromRGB(255, 160, 64),
        material = Enum.Material.Neon,
    },
    crust = {color = Color3.fromRGB(122, 44, 22), material = Enum.Material.Neon},
    glass = {
        transparency = 0.55,
        color = Color3.fromRGB(200, 230, 240),
        material = Enum.Material.SmoothPlastic,
    },
    slit = {color = Color3.fromRGB(16, 16, 18), material = Enum.Material.SmoothPlastic},
    plume = {color = Color3.fromRGB(150, 34, 30), material = Enum.Material.Fabric},
    steel = {color = Color3.fromRGB(62, 64, 72), material = Enum.Material.Metal},
    gem = {
        transparency = 0.08,
        color = Color3.fromRGB(150, 84, 222),
        material = Enum.Material.Glass,
    },
    cellglow = {color = Color3.fromRGB(182, 120, 255), material = Enum.Material.Neon},
    blade = {color = Color3.fromRGB(168, 178, 194), material = Enum.Material.Metal},
    plate = {color = Color3.fromRGB(132, 142, 158), material = Enum.Material.Metal},
    fitting = {color = Color3.fromRGB(64, 70, 82), material = Enum.Material.Metal},
    brass = {color = Color3.fromRGB(184, 148, 72), material = Enum.Material.Metal},
    grip = {color = Color3.fromRGB(70, 44, 32), material = Enum.Material.Leather},
    rigmetal = {color = Color3.fromRGB(38, 42, 54), material = Enum.Material.Metal},
    rigglow = {color = Color3.fromRGB(120, 200, 255), material = Enum.Material.Neon},
    rigpad = {color = Color3.fromRGB(38, 42, 54), material = Enum.Material.Metal},
    starplate = {color = Color3.fromRGB(42, 44, 54), material = Enum.Material.Metal},
    stardark = {color = Color3.fromRGB(22, 22, 28), material = Enum.Material.Metal},
    starglow = {
        transparency = 0.15,
        color = Color3.fromRGB(88, 84, 220),
        material = Enum.Material.Neon,
    },
    starvisor = {color = Color3.fromRGB(130, 120, 255), material = Enum.Material.Neon},
    energy = {color = Color3.fromRGB(236, 228, 255), material = Enum.Material.Neon},
    energyhalo = {
        transparency = 0.5,
        color = Color3.fromRGB(140, 90, 255),
        material = Enum.Material.Neon,
    },
    barrels = {color = Color3.fromRGB(30, 31, 36), material = Enum.Material.Metal},
    barrels2 = {color = Color3.fromRGB(30, 31, 36), material = Enum.Material.Metal},
    pod = {color = Color3.fromRGB(42, 44, 54), material = Enum.Material.Metal},
    pod2 = {color = Color3.fromRGB(42, 44, 54), material = Enum.Material.Metal},
    podglow = {
        transparency = 0.15,
        color = Color3.fromRGB(88, 84, 220),
        material = Enum.Material.Neon,
    },
    podglow2 = {
        transparency = 0.15,
        color = Color3.fromRGB(88, 84, 220),
        material = Enum.Material.Neon,
    },
    gauze = {
        variant = "ItemCloth",
        color = Color3.fromRGB(236, 232, 220),
        material = Enum.Material.Fabric,
    },
    gauzecore = {color = Color3.fromRGB(170, 162, 146), material = Enum.Material.SmoothPlastic},
    medglow = {
        transparency = 0.15,
        color = Color3.fromRGB(176, 255, 196),
        material = Enum.Material.Neon,
    },
    gland = {
        variant = "ItemMeat",
        color = Color3.fromRGB(176, 78, 84),
        material = Enum.Material.Plastic,
    },
    glandduct = {color = Color3.fromRGB(222, 164, 156), material = Enum.Material.SmoothPlastic},
    glandglow = {
        transparency = 0.45,
        color = Color3.fromRGB(255, 214, 196),
        material = Enum.Material.Neon,
    },
    serum = {
        transparency = 0.05,
        color = Color3.fromRGB(46, 54, 32),
        material = Enum.Material.Glass,
    },
    serumglass = {
        transparency = 0.6,
        color = Color3.fromRGB(150, 160, 150),
        material = Enum.Material.SmoothPlastic,
    },
    shadecloth = {color = Color3.fromRGB(46, 49, 54), material = Enum.Material.Fabric},
    shadeplate = {color = Color3.fromRGB(64, 68, 74), material = Enum.Material.SmoothPlastic},
    shadedark = {color = Color3.fromRGB(26, 27, 31), material = Enum.Material.SmoothPlastic},
    shadevisor = {color = Color3.fromRGB(214, 236, 240), material = Enum.Material.Neon},
    trackerglow = {color = Color3.fromRGB(150, 224, 226), material = Enum.Material.Neon},
    voidband = {color = Color3.fromRGB(30, 31, 36), material = Enum.Material.SmoothPlastic},
    voidlight = {color = Color3.fromRGB(245, 248, 255), material = Enum.Material.Neon},
    hushslide = {color = Color3.fromRGB(78, 82, 90), material = Enum.Material.Metal},
    hushchain = {color = Color3.fromRGB(96, 100, 110), material = Enum.Material.Metal},
    chitin = {
        variant = "ItemHog",
        color = Color3.fromRGB(112, 92, 82),
        material = Enum.Material.Plastic,
    },
    slate = {
        variant = "ItemStone",
        color = Color3.fromRGB(72, 70, 82),
        material = Enum.Material.Slate,
    },
    slatelight = {
        variant = "ItemStone",
        color = Color3.fromRGB(96, 92, 106),
        material = Enum.Material.Slate,
    },
    basalt = {
        variant = "ItemStone",
        color = Color3.fromRGB(78, 62, 64),
        material = Enum.Material.Slate,
    },
    basaltbrow = {
        variant = "ItemStone",
        color = Color3.fromRGB(78, 62, 64),
        material = Enum.Material.Slate,
    },
    beastbone = {
        variant = "ItemHorn",
        color = Color3.fromRGB(214, 198, 168),
        material = Enum.Material.Plastic,
    },
    palebone = {
        variant = "ItemHorn",
        color = Color3.fromRGB(212, 214, 220),
        material = Enum.Material.Plastic,
    },
    quill = {
        variant = "ItemHorn",
        color = Color3.fromRGB(96, 98, 112),
        material = Enum.Material.Plastic,
    },
    embers = {color = Color3.fromRGB(255, 70, 36), material = Enum.Material.Neon},
    stalkglow = {color = Color3.fromRGB(196, 228, 255), material = Enum.Material.Neon},
    skitglow = {color = Color3.fromRGB(255, 232, 190), material = Enum.Material.Neon},
    hushtags = {color = Color3.fromRGB(120, 124, 132), material = Enum.Material.Metal},
}
u0.MODELLED = {
    Berries = true,
    Mushroom = true,
    Grubs = true,
    RoastedMushroom = true,
    RoastedGrubs = true,
    TrailFood = true,
    Fiber = true,
    Cloth = true,
    DriedBerries = true,
    DriedMushroom = true,
    DriedGrubs = true,
    Meat = true,
    CookedMeat = true,
    DriedMeat = true,
    Hide = true,
    Leather = true,
    Bone = true,
    Skull = true,
    Carrot = true,
    Corn = true,
    Duskbulb = true,
    CarrotSeeds = true,
    CornSeeds = true,
    DuskbulbSeeds = true,
    CopperIngot = true,
    IronIngot = true,
    CrystalShard = true,
    PrisonKey = true,
    HotIronOre = true,
    HotCopperOre = true,
    HotSteel = true,
    SteelIngot = true,
}
u0.HELD_TURN = {
    Skull = (CFrame.new(0, -0.2, -0.2)) * CFrame.Angles(0, 3.141592653589793, 0)
        * CFrame.Angles(0.25, 0, 0),
}
u0.ALIAS = {
    DriedBerries = "Berries",
    DriedMushroom = "Mushroom",
    DriedGrubs = "Grubs",
    DriedMeat = "Meat",
    CarrotSeeds = "Seeds",
    CornSeeds = "Seeds",
    DuskbulbSeeds = "Seeds",
    HotCopperOre = "HotIronOre",
    HotSteel = "HotIronOre",
}
local u1423 = {}
u1423.House = {"House Key #", Color3.fromRGB(196, 150, 70)}
u1423.Prison = {"Prison Key #", Color3.fromRGB(128, 130, 136)}
u1423.Stronghold = {"Key Card #", Color3.fromRGB(214, 162, 40)}
u1423.Cruiser = {"Cruiser Key #", Color3.fromRGB(120, 178, 214)}
u1423.Cargo = {"Cargo Ship Key #", Color3.fromRGB(206, 122, 62)}
u1423.Carapace = {"Carapace Key Card #", Color3.fromRGB(214, 162, 40)}
u1423.Hoist = {"Hoist Mech Key Card #", Color3.fromRGB(214, 162, 40)}
u1423.Voidmaw = {"Voidmaw Wristband #", Color3.fromRGB(52, 54, 62)}
u0.BAND_DESC = "Whoever has this owns the Voidmaw. Hold it to call the ship to you."
u0.BAND_KEEP = "The wristband can't be stored. Wear it or hand it over"
u0.BAND_LIFE = 240
local u1483 = {Cruiser = true, Cargo = true, Carapace = true, Hoist = true}
local u1484 = {Stronghold = "KeyCard", Carapace = "KeyCard", Hoist = "KeyCard", Voidmaw = "VoidBand"}

local function numberedKey(a1) -- Line: 492; upvalues: u1423 (val)
    if type(a1) ~= "string" then
        return false
    end

    local v1 = string.match(a1, "^(%a+)Key%d+$")
    local v2 = false

    if v1 ~= nil then
        v2 = u1423[v1] ~= nil
    end

    return v2
end

local u1486 = {}
local u1487 = {}
local u1488 = {}

for m, i5 in BladeColor.KEYS do
    v2 = table.clone(u0.def[BladeColor.KEY])
    name = (BladeColor.ofKey(i5)).name
    v2.key = i5
    v2.name = name
    u1487[i5] = v2
    v3 = {
        carry = false,
        name = v2.name,
        size = v2.size,
        material = Enum.Material.Wood,
    }
    u1488[i5] = v3
end

local def_3 = u0.def
local v4 = {
    __index = function(a1, a2) -- Line: 510; upvalues: u1487 (val)
        return u1487[a2]
    end,
}

setmetatable(def_3, v4)

local Items_10 = PlanetNodes.Items
v4 = {
    __index = function(a1, a2) -- Line: 513; upvalues: u1488 (val), u1423 (val), u1486 (val), u0 (val)
        local v1, v2

        if u1488[a2] then
            return u1488[a2]
        end

        if type(a2) == "string" then
            v2 = string.match(a2, "^(%a+)Key%d+$")
            v1 = false

            if v2 ~= nil then
                v1 = u1423[v2] ~= nil
            end
        else
            v1 = false
        end

        if not v1 then
            return nil
        end

        v1 = u1486[a2]

        if not v1 then
            local v3
            v2, v3 = string.match(a2, "^(%a+)Key(%d+)$")
            local v4 = u1423[v2]
            v1 = {
                carry = false,
                name = v4[1] .. v3,
                size = Vector3.new(0.699999988079071, 0.20000000298023224, 1.600000023841858),
                color = v4[2],
                material = Enum.Material.Metal,
            }

            if v2 == "Voidmaw" then
                local BAND_DESC = u0.BAND_DESC
                v1.size = Vector3.new(1.2999999523162842, 0.30000001192092896, 1.2999999523162842)
                v1.desc = BAND_DESC
            end

            u1486[a2] = v1
        end

        return v1
    end,
}

setmetatable(Items_10, v4)

local MODELLED = u0.MODELLED
v4 = {
    __index = function(a1, a2) -- Line: 531; upvalues: u1423 (val)
        local v1

        if type(a2) == "string" then
            local v2 = string.match(a2, "^(%a+)Key%d+$")
            v1 = false

            if v2 ~= nil then
                v1 = u1423[v2] ~= nil
            end
        else
            v1 = false
        end

        if v1 then
            return true
        end

        return nil
    end,
}

setmetatable(MODELLED, v4)

local ALIAS = u0.ALIAS
v4 = {
    __index = function(a1, a2) -- Line: 534; upvalues: u1423 (val), u1484 (val), BladeColor (val)
        local v1

        if type(a2) == "string" then
            local v2 = string.match(a2, "^(%a+)Key%d+$")
            v1 = false

            if v2 ~= nil then
                v1 = u1423[v2] ~= nil
            end
        else
            v1 = false
        end

        if v1 then
            return u1484[string.match(a2, "^(%a+)Key")] or "PrisonKey"
        end

        if BladeColor.ofKey(a2) then
            return BladeColor.KEY
        end

        return nil
    end,
}

setmetatable(ALIAS, v4)

function u0.isKey(a1) -- Line: 539; upvalues: u1423 (val); types: a1: string?
    local v1 = true

    if a1 ~= "PrisonKey" then
        if type(a1) ~= "string" then
            return false
        end

        local v2 = string.match(a1, "^(%a+)Key%d+$")
        v1 = false

        if v2 ~= nil then
            v1 = u1423[v2] ~= nil
        end
    end

    return v1
end

function u0.isShipKey(a1) -- Line: 544; upvalues: u1483 (val)
    local v1 = if type(a1) ~= "string" then nil else string.match(a1, "^(%a+)Key%d+$")
    local v2 = false

    if v1 ~= nil then
        v2 = u1483[v1] == true
    end

    return v2
end

function u0.isBand(a1) -- Line: 551
    local v1 = false

    if type(a1) == "string" then
        v1 = string.match(a1, "^VoidmawKey%d+$") ~= nil
    end

    return v1
end

function u0.bandIn(a1) -- Line: 554; upvalues: u0 (val); types: a1: table
    for i, j in a1 do
        if u0.isBand(j.key) then
            return j.key
        end
    end

    return nil
end

function u0.hasModel(a1) -- Line: 564; upvalues: u0 (val); types: a1: string
    local v1 = true

    if u0.def[a1] == nil then
        v1 = u0.MODELLED[a1] == true
    end

    return v1
end

function u0.tint(a1, a2) -- Line: 569; types: a1: table, a2: CFrame
    for i, j in a1 do
        if j:IsA("BasePart") and j:GetAttribute("Tint") then
            j.Color = a2
        end
    end
end

u0.GRIP = {
    shaft = (CFrame.new(0, -1.05, 0)) * CFrame.Angles(-1.9198621771937625, 0, 0),
    hang = CFrame.new(0, -1.1, 0),
    bow = (CFrame.new(0, -1, -0.62)) * CFrame.Angles(-0.75, 3.141592653589793, 0),
    bowdraw = (CFrame.new(0, -1.05, 0)) * CFrame.Angles(1.5707963267948966, 0, 0),
    arrownock = (CFrame.new(0.4759, -0.2151, -0.5241)) * CFrame.Angles(-3.1412, 0.0554, 0.5169),
    javelin = (CFrame.new(0, -1.05, 0)) * CFrame.Angles(1.9198621771937625, 0, 0),
    tablet = (CFrame.new(0, -1.49, -0.44)) * CFrame.Angles(-2.356194490192345, 0, 0),
    bundle = (CFrame.new(0, -1.25, -0.05)) * CFrame.Angles(0, 1.5707963267948966, 0),
    hush = (CFrame.new(0, -0.95, -0.2)) * CFrame.Angles(-1.0122909661567112, 0, 0),
    hushaim = (CFrame.new(0, -0.85, 0)) * CFrame.Angles(-1.5707963267948966, 0, 0),
}
u0.BOW_NOCK = {
    top = Vector3.new(0, 1.7999999523162842, -0.4650000035762787),
    bottom = Vector3.new(0, -1.7999999523162842, -0.4650000035762787),
    hand = Vector3.new(0.014999999664723873, -1, -0.5),
}
u0.HOLD = {
    Head = {
        scale = 0.9,
        cf = (CFrame.new(0.25, -1, -0.1)) * CFrame.Angles(3.141592653589793, 0, 0),
    },
    Torso = {
        scale = 0.75,
        cf = (CFrame.new(0.3, -1.75, -0.15)) * CFrame.Angles(0, 1.5707963267948966, 0),
    },
    Under = {
        scale = 0.75,
        cf = (CFrame.new(0.3, -1.75, -0.15)) * CFrame.Angles(0, 1.5707963267948966, 0),
    },
    Waist = {scale = 1, cf = u0.GRIP.hang},
    Back = {
        scale = 0.6,
        cf = (CFrame.new(0.3, -1.6, 0.6)) * CFrame.Angles(0, 3.141592653589793, 0),
    },
    Shoulders = {scale = 0.6, cf = CFrame.new(0.3, -2.1, -0.3)},
    Trophy = {scale = 0.6, cf = CFrame.new(0, -1.55, -0.2)},
    Wrist = {scale = 1, cf = CFrame.new(0, -0.75, 0)},
}

for i6, i7 in u0.TROPHY_SLOTS do
    u0.HOLD[i7] = u0.HOLD.Trophy
end

u0.WAIST = {
    scale = 0.62,
    cf = (CFrame.new(0.72, -0.86, -0.6)) * CFrame.Angles(0.12, -0.4363323129985824, 0),
}
u0.TROPHY_FIT = {
    WoodenHelmet = 0.2,
    BoneHelmet = 0.2,
    CopperHelmet = 0.32,
    IronHelmet = 0.28,
    SteelHelmet = 0.36,
    ShadeHood = 0.36,
}

function u0.trophyFit(a1, a2, a3, a4)
    -- Line: 625
    -- upvalues: u0 (val)
    -- types: a1: string, a2: string?, a3: string?, a4: string?
    if a1 == "NightstalkerMask" and a2 then
        return (CFrame.new(0, 0, -(u0.TROPHY_FIT[a2] or 0.3))), 1, nil
    end

    if a1 == "RavagerMantle" and a3 == "SteelChestplate" then
        return CFrame.identity, 1.16, nil
    end

    local identity = CFrame.identity
    local v1 = 1

    if not a2 and not a4 then
        return identity, v1, nil
    end

    return identity, v1, "basaltbrow"
end

local u1744 = game:GetService("ReplicatedStorage")

local function decode(a1) -- Line: 637; types: a1: string
    return (game:GetService("EncodingService")):Base64Decode((buffer.fromstring(a1)))
end

local u1753 = game:GetService("RunService"):IsServer()
local u1755 = if not u1753 then 3 else 6
local u1758 = if not u1753 then 0.002 else 0.004
local u1759 = 0

local function buildPiece(a1, a2) -- Line: 656; upvalues: u1759 (ref), u1755 (val), u1758 (val), u0 (val)
    local AssetService = game:GetService("AssetService")
    local pos = a1.pos
    local u19 = (game:GetService("EncodingService")):Base64Decode((buffer.fromstring(pos)))
    local nrm = a1.nrm
    local u32 = (game:GetService("EncodingService")):Base64Decode((buffer.fromstring(nrm)))
    local uv = a1.uv
    local u45 = (game:GetService("EncodingService")):Base64Decode((buffer.fromstring(uv)))
    local min = a1.min
    local max = a1.max
    local u48 = max - min
    local u50 = (min + max) / 2
    local uvMin = a1.uvMin
    local u53 = a1.uvMax - uvMin

    while u1755 <= u1759 do
        task.wait()
    end

    u1759 = u1759 + 1
    local success, err = pcall(AssetService.CreateEditableMesh, AssetService)

    if not success or not err then
        u1759 = u1759 - 1
        error(err or "CreateEditableMesh gave nil (EditableMesh memory budget full)", 0)
    end

    local success_2, err_2, v1 = pcall(function()
        -- Line: 672
        -- upvalues: u19 (val), u1758 (upval), err (val), min (val), u48 (val), u50 (val), u32 (val), u45 (val)
        -- upvalues: uvMin (val), u53 (val), AssetService (val)
        local new, v1, v2, v3, v4, v5, v6, v7
        local v8 = buffer.len(u19) // 6
        local v9 = table.create(v8)
        local v10 = table.create(v8)
        local v11 = table.create(v8)
        local v12 = os.clock()
        local v13 = v8 - 1

        for i = 0, v13 do
            if i % 64 == 63 then
                v6 = os.clock() - v12

                if u1758 < v6 then
                    task.wait()

                    v12 = os.clock()
                end
            end

            v2 = i * 6
            v7 = buffer.readu16(u19, v2)
            v3 = i * 6 + 2
            v1 = buffer.readu16(u19, v3)
            v4 = i * 6 + 4
            v6 = Vector3.new(v7, v1, (buffer.readu16(u19, v4)))
            v7 = i + 1
            v9[v7] = (err:AddVertex(min + v6 / 65535 * u48 - u50))
            v3 = i * 3
            v1 = buffer.readi8(u32, v3)
            v4 = i * 3 + 1
            v2 = buffer.readi8(u32, v4)
            v5 = i * 3 + 2
            v6 = Vector3.new(v1, v2, (buffer.readi8(u32, v5))) / 127
            v7 = i + 1
            v10[v7] = (err:AddNormal(if not (0.01 < v6.Magnitude) then Vector3.new(0, 1, 0) else v6.Unit))
            new = Vector2.new
            v3 = i * 4
            v1 = buffer.readu16(u45, v3)
            v4 = i * 4 + 2
            v6 = new(v1, (buffer.readu16(u45, v4))) / 65535
            v7 = i + 1
            v11[v7] = (err:AddUV(uvMin + v6 * u53))
        end

        v13 = v8 // 3 - 1

        for j = 0, v13 do
            if j % 64 == 63 then
                v6 = os.clock() - v12

                if u1758 < v6 then
                    task.wait()

                    v12 = os.clock()
                end
            end

            v6 = j * 3 + 1
            v7 = j * 3 + 2
            v1 = j * 3 + 3
            v2 = err:AddTriangle(v9[v6], v9[v7], v9[v1])

            err:SetFaceNormals(
                v2,
                {v10[v6], v10[v7], v10[v1]}
            )

            err:SetFaceUVs(
                v2,
                {v11[v6], v11[v7], v11[v1]}
            )
        end

        return AssetService:CreateDataModelContentAsync((Content.fromObject(err)))
    end)
    err:Destroy()

    u1759 = u1759 - 1

    if not success_2 then
        error(err_2, 0)
    end

    assert(err_2 == Enum.CreateContentResult.Success, (tostring(err_2)))

    local v2 = AssetService:CreateMeshPartAsync(
        v1,
        {
            CollisionFidelity = Enum.CollisionFidelity.Box,
            RenderFidelity = if not a1.precise then
                Enum.RenderFidelity.Automatic
            else
                Enum.RenderFidelity.Precise,
        }
    )
    v2.Anchored = false
    v2.Massless = true
    v2.CanCollide = false
    v2.CanTouch = false
    v2.CanQuery = false
    v2.CastShadow = false
    local wood = a2 or u0.PAINT[a1.role] or u0.PAINT.wood
    v2.Color = wood.color
    v2.Material = wood.material
    v2.MaterialVariant = wood.variant or ""
    v2.Transparency = wood.transparency or 0

    if wood.texture then
        v2.TextureID = wood.texture
    end

    v2:SetAttribute("Attach", a1.attach)
    v2:SetAttribute("Role", a1.role)

    if wood.tint and not a2 then
        v2:SetAttribute("Tint", true)
    end

    return v2, u50
end

u0.buildPiece = buildPiece

function u0.filler(a1, a2) -- Line: 741; types: a1: string, a2: table
    local u2 = {}
    local u3 = {}
    local u4 = false
    local u5 = 0

    local function run() -- Line: 745; upvalues: a2 (val), u2 (val), u5 (ref), a1 (val), u3 (val), u4 (ref)
        local err, err_2, success, success_2, v1, v2
        local v3 = 1

        while true do
            if not (#a2 > 0) then
                break
            end

            task.wait(v3)

            for i = #u2, 1, -1 do
                if not u2[i].alive() then
                    table.remove(u2, i)
                end
            end

            if #u2 == 0 then
                v1 = os.clock()

                if u5 < v1 then
                    break
                end
            end

            v1 = a2[1]
            success, err = pcall(v1.make)

            table.remove(a2, table.find(a2, v1))

            if not success then
                table.insert(a2, v1)

                v2 = (u3[v1.name] or 0) + 1
                u3[v1.name] = v2

                if v2 == 1 or v2 % 10 == 0 then
                    warn(("%*: piece %* still missing after %* more tries:"):format(a1, v1.name, v2), err)
                end

                v3 = math.clamp(v3 * 2, 1, 15)
            else
                v3 = 0.1

                for j, k in table.clone(u2) do
                    if k.alive() then
                        success_2, err_2 = pcall(k.add, err)

                        if not success_2 then
                            warn(("%*: couldn't add %* to a copy:"):format(a1, v1.name), err_2)
                        end
                    end
                end
            end
        end

        if #a2 == 0 then
            table.clear(u2)
        end

        u4 = false
    end

    return {
        left = function() -- Line: 786; upvalues: a2 (val)
            return #a2
        end,
        want = function(a1, a2_2)
            -- Line: 789
            -- upvalues: a2 (val), u2 (val), u5 (ref), u4 (ref), run (val)
            -- types: a1: function?, a2_2: function?
            if #a2 == 0 then
                return
            end

            if not a1 or not a2_2 then
                u5 = os.clock() + 60
            else
                table.insert(
                    u2,
                    {alive = a1, add = a2_2}
                )
            end

            if not u4 then
                u4 = true
                task.spawn(run)
            end
        end,
    }
end

function u0.standIn(a1, a2, a3) -- Line: 809; types: a1: table, a2: userdata, a3: table
    local function bare() -- Line: 810; upvalues: a1 (val), a2 (val)
        local v1 = a1.left()
        return #a2:GetChildren() <= v1
    end

    if #a3 ~= 0 then
        local v1 = a1.left()

        if #a2:GetChildren() <= v1 then
            local Metal, v2

            for i, j in a3 do
                v2 = Color3.fromRGB(120, 124, 132)
                Metal = Enum.Material.Metal
                j.Color = v2
                j.Material = Metal
                j.Transparency = 0
            end

            task.spawn(function() -- Line: 819; upvalues: a3 (val), a1 (val), a2 (val)
                local v1

                while a3[1].Parent do
                    v1 = a1.left()

                    if not (#a2:GetChildren() <= v1) then
                        break
                    end

                    task.wait(0.5)
                end

                for i, j in a3 do
                    j.Transparency = 1
                end
            end)
        end
    end
end

u0.PART_MODELS = {}

local function partModel(a1, a2) -- Line: 835; upvalues: u0 (val); types: a1: string, a2: table
    local Part, wood
    local Model = Instance.new("Model")
    Model.Name = a1
    local v1 = nil
    local v2 = nil

    for i, j in a2, v1, v2 do
        wood = u0.PAINT[j[1]] or u0.PAINT.wood
        Part = Instance.new("Part")
        Part.Name = j[1] .. i
        Part.Shape = if j[2] ~= "Cylinder" then
            if j[2] ~= "Ball" then Enum.PartType.Block else Enum.PartType.Ball
        else
            Enum.PartType.Cylinder
        Part.Size = j[3]
        Part.CFrame = CFrame.new(j[4])
        Part.Anchored = false
        Part.Massless = true
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CanQuery = false
        Part.CastShadow = false
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Color = wood.color
        Part.Material = wood.material
        Part.MaterialVariant = wood.variant or ""
        Part.Transparency = wood.transparency or 0

        Part:SetAttribute("Attach", "Item")
        Part:SetAttribute("Role", j[1])

        Part.Parent = Model
    end

    Model.WorldPivot = CFrame.identity

    return Model
end

local u1770 = nil

function u0.buildTemplates()
    -- Line: 868
    -- upvalues: buildPiece (val), MeshKeep (val), u0 (val), partModel (val), u1744 (val), u1770 (ref)
    local Folder = Instance.new("Folder")
    Folder.Name = "ItemModels"
    local ItemMeshes = require((game:GetService("ServerScriptService")):WaitForChild("ItemMeshes"))
    local u70 = 0
    local u16 = {}

    for i, j in ItemMeshes do
        u70 = u70 + 1
        task.spawn(function()
            -- Line: 876
            -- upvalues: i (val), j (val), buildPiece (upval), MeshKeep (upval), u16 (val), Folder (val), u70 (ref)
            local err, make, success, v1
            local Model = Instance.new("Model")
            Model.Name = i
            local v2 = nil
            local v3 = nil

            for i2, j2 in j, v2, v3 do
                function make()
                    -- Line: 880
                    -- upvalues: buildPiece (upval), j2 (val), i2 (val), Model (val), MeshKeep (upval), i (upval)
                    local v1, v2 = buildPiece(j2)
                    v1.Name = j2.role .. i2
                    v1.CFrame = CFrame.new(v2)
                    v1.Parent = Model

                    MeshKeep.watch(
                        v1,
                        function() -- Line: 885; upvalues: buildPiece (upval), j2 (upval)
                            return (buildPiece(j2))
                        end
                    )

                    return {key = i, src = v1}
                end

                v1 = nil

                for k = 1, 3 do
                    success, err = pcall(make)
                    v1 = err

                    if success or k == 3 then
                        break
                    end

                    task.wait(k * 0.5)
                end

                if true then
                    warn(("Items: %* piece %*%* failed to build, retrying:"):format(i, j2.role, i2), v1)

                    table.insert(
                        u16,
                        {name = i .. " " .. j2.role .. i2, make = make}
                    )
                end
            end

            Model.WorldPivot = CFrame.identity
            Model.Parent = Folder
            u70 = u70 - 1
        end)
    end

    while u70 > 0 do
        task.wait()
    end

    for k, n in u0.PART_MODELS do
        if not Folder:FindFirstChild(k) then
            partModel(k, n).Parent = Folder
        end
    end

    Folder.Parent = u1744

    if #u16 > 0 then
        local v1 = u0.filler("Items", u16)
        u1770 = v1

        v1.want(
            function() -- Line: 920
                return true
            end,
            function() -- Line: 922
            end
        )
    end
end

function u0.template(a1) -- Line: 926; upvalues: u1744 (val), u0 (val); types: a1: string
    local ItemModels = u1744:FindFirstChild("ItemModels")
    return ItemModels
        and (ItemModels:FindFirstChild(a1) or ItemModels:FindFirstChild(u0.ALIAS[a1] or ""))
end

function u0.attach(a1, a2, a3, a4, a5, a6)
    -- Line: 933
    -- upvalues: u0 (val), BladeColor (val), u1770 (ref)
    -- types: a1: string, a2: string, a3: userdata, a4: Vector2, a5: number, a6: userdata
    local v1, v2, v3
    local u95 = {}
    local u112 = u0.template(a1)

    if not u112 then
        return u95
    end

    local u114 = BladeColor.ofKey(a1)
    local identity = CFrame.identity
    local Size = Vector3.new(1, 1, 1)
    local v4, v5 = a3, a6

    for i, j in u112:GetChildren() do
        if j:IsA("BasePart") and j:GetAttribute("Attach") == a2 then
            v1 = j:Clone()
            v1.Size = v1.Size * a5

            v1:SetAttribute("WearKey", a1)

            v3 = a4 * CFrame.new(j.CFrame.Position * a5)
            v2 = u114 and BladeColor.paint(v1, u114)

            if v2 then
                v3 = v3 * v2
            end

            v2 = Instance.new("Weld")
            v2.Part0 = v4
            v2.Part1 = v1
            v2.C0 = v3
            v2.Parent = v1
            v1.CFrame = v4.CFrame * v3
            v1.Parent = v5

            table.insert(u95, v1)

            if #u95 == 1 then
                identity = v3
                Size = v1.Size
            end
        end
    end

    local v6 = u1770
    local u31 = u95[1]

    if v6 and u31 and a2 == "Item" then
        v6.want(
            function() -- Line: 969; upvalues: u31 (val)
                return u31.Parent ~= nil
            end,
            function(a1_2)
                -- Line: 971
                -- upvalues: u31 (val), u112 (val), a2 (val), Size (ref), a5 (val), a1 (val), u95 (val), identity (ref)
                -- upvalues: a4 (val), u114 (val), BladeColor (upval)
                local Weld = u31:FindFirstChildOfClass("Weld")
                local src = a1_2.src

                if a1_2.key == u112.Name
                    and Weld
                    and Weld.Part0
                    and (src:GetAttribute("Attach")) == a2 then
                    local u21 = u31.Size.X / Size.X

                    local function sized(a1) -- Line: 978; upvalues: u21 (val); types: a1: Vector2
                        return a1.Rotation + a1.Position * u21
                    end

                    local v1 = src:Clone()
                    v1.Size = v1.Size * (a5 * u21)

                    v1:SetAttribute("WearKey", a1)

                    for i, j in u95 do
                        if v1:GetAttribute("Tint") and j:GetAttribute("Tint") then
                            v1.Color = j.Color
                            break
                        end
                    end

                    local Weld_2 = Instance.new("Weld")
                    Weld_2.Part0 = Weld.Part0
                    Weld_2.Part1 = v1
                    local v2 = identity
                    local v3 = Weld.C0 * (v2.Rotation + v2.Position * u21):Inverse()
                    local v4 = a4 * CFrame.new(src.Position * a5)
                    local v5 = v3 * (v4.Rotation + v4.Position * u21)
                    Weld_2.C0 = v5
                        * (u114 and BladeColor.paint(v1, u114) or CFrame.identity)
                    Weld_2.Parent = v1
                    v1.CFrame = Weld.Part0.CFrame * Weld_2.C0
                    v1.Parent = u31.Parent

                    table.insert(u95, v1)
                end
            end
        )
    end

    return u95
end

local u1782 = {}
u1782.Item = Vector3.new(0, 0, 0)
u1782.Head = Vector3.new(0, 1.5, 0)
u1782.Torso = Vector3.new(0, 0, 0)
u1782["Right Arm"] = Vector3.new(1.5, 0, 0)
u1782["Left Arm"] = Vector3.new(-1.5, 0, 0)
u0.LAYOUT = u1782

function u0.iconModel(a1, a2)
    -- Line: 1009
    -- upvalues: u0 (val), BladeColor (val), u1753 (val), u1782 (val)
    -- types: a1: string, a2: CFrame?
    local v1, v2, v3, v4
    local v5 = u0.template(a1)

    if not v5 then
        return nil
    end

    local Model = Instance.new("Model")
    local v6 = u0.def[a1]
    local LocalPlayer = if a1 ~= BladeColor.KEY then
        nil
    else
        if u1753 then nil else game:GetService("Players").LocalPlayer
    local v7 = BladeColor.ofKey(if not LocalPlayer then a1 else BladeColor.look(a1, LocalPlayer:GetAttribute("Nation")))

    for i, j in v5:GetChildren() do
        if j:IsA("BasePart") then
            v3 = j:Clone()
            v3.Anchored = true
            v1 = (CFrame.new(u1782[j:GetAttribute("Attach")] or Vector3.new(0, 0, 0)))
                * j.CFrame
            v3.CFrame = v1 * (v7 and BladeColor.paint(v3, v7) or CFrame.identity)
            v3.Parent = Model
        end
    end

    local BoundingBox, BoundingBox_2 = Model:GetBoundingBox()

    for k, n in Model:GetChildren() do
        v2 = BoundingBox:Inverse()
        n.CFrame = v2 * n.CFrame
    end

    Model.WorldPivot = CFrame.identity

    if a2 then
        u0.tint(Model:GetChildren(), a2)
    end

    local v8 = math.max(BoundingBox_2.X, BoundingBox_2.Y, BoundingBox_2.Z)
    v7 = not v6

    if v7 then
        local Z_2 = BoundingBox_2.Z
        v7 = math.max(BoundingBox_2.X, BoundingBox_2.Y) * 2 < Z_2
    end

    if not v6 then
        v4 = v7
    else
        v4 = true

        if v6.grip ~= "shaft" then
            v4 = v7
        end
    end

    Model:ScaleTo((if not v4 then 4.6 else 5.6) / v8)

    v8 = if not v4 then
        CFrame.Angles(0, if not v6 then if not v6 then -0.4 else if not v6.hush then -0.4 else 1.75 else if not v6.wear then if not v6 then -0.4 else if not v6.hush then -0.4 else 1.75 else 0.5, 0)
    else
        (CFrame.Angles(0, 0.5, 0)) * CFrame.Angles(0, 0, -0.75)
    Model:PivotTo(if not v7 then v8 else v8 * CFrame.Angles(1.5707963267948966, 0, 0))

    return Model
end

return u0