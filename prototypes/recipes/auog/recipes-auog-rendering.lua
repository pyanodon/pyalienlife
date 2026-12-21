------------------RENDERING------------------

local INPUT_AMOUNT = 1

local BASE_BONES = 3
local BASE_MEAT = 8
local BASE_SKIN = 2
local BASE_FAT = 2
local BASE_GUTS = 3
local BASE_BLOOD = 100
local BASE_BRAIN = 1

local IMP_BONES = 11
local IMP_MEAT = 28
local IMP_SKIN = 10
local IMP_FAT = 10
local IMP_GUTS = 11
local IMP_BLOOD = 200
local IMP_BRAIN = 4


py.autorecipes{
    name = "rendering-auog",
    categories = {"slaughterhouse"},
    subgroup = "py-alienlife-auog",
    order = "b",
    mats =
    {
        {
            ingredients =
            {
                {name = "caged-auog", amount = INPUT_AMOUNT},
            } --[[@as data.IngredientPrototype[] ]],
            results =
            {
                {name = "bones",       amount = BASE_BONES},
                {name = "meat",        amount = BASE_MEAT},
                {name = "skin",        amount = BASE_SKIN},
                {name = "mukmoux-fat", amount = BASE_FAT},
                {name = "guts",        amount = BASE_GUTS},
                {name = "blood",       amount = BASE_BLOOD},
                {name = "brain",       amount = BASE_BRAIN},
                {name = "cage",        amount = INPUT_AMOUNT},
            } --[[@as data.ProductPrototype[] ]],
            crafting_speed = 30,
            tech = "auog",
            name = "full-render-auogs",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/rendering.png", draw_background = false},
                {icon = "__pyalienlifegraphics__/graphics/icons/auog.png",      draw_background = true},
            },
        },
        --brain auog rendering
        {
            ingredients =
            {
                {name = "caged-auog",       remove_item = true},
                {name = "brain-caged-auog", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "bones",       remove_item = true},
                {name = "meat",        remove_item = true},
                {name = "mukmoux-fat", remove_item = true},
                {name = "skin",        remove_item = true},
                {name = "guts",        remove_item = true},
                {name = "blood",       remove_item = true},
                {name = "brain",       amount = IMP_BRAIN},
            },
            crafting_speed = 30,
            tech = "nanochondria",
            name = "ex-bra-auog",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-auog.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/brain-05.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --bone auog rendering
        {
            ingredients =
            {
                {name = "brain-caged-auog", remove_item = true},
                {name = "bone-caged-auog",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "brain", remove_item = true},
                --{name='brain', amount = BASE_BRAIN},
                {name = "bones", amount = IMP_BONES},
            },
            crafting_speed = 30,
            tech = "bmp",
            name = "ex-bon-auog",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-auog.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/bones-03.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --meat auog rendering
        {
            ingredients =
            {
                {name = "bone-caged-auog", remove_item = true},
                {name = "meat-caged-auog", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "bones", remove_item = true},
                {name = "meat",  amount = IMP_MEAT},
            },
            crafting_speed = 30,
            tech = "anabolic-rna",
            name = "ex-me-auog",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-auog.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/meat-01.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --guts auog rendering
        {
            ingredients =
            {
                {name = "meat-caged-auog", remove_item = true},
                {name = "guts-caged-auog", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "meat", remove_item = true},
                {name = "guts", amount = IMP_GUTS},
            },
            crafting_speed = 30,
            tech = "antitumor",
            name = "ex-gut-auog",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-auog.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/guts-07.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --blood auog rendering
        {
            ingredients =
            {
                {name = "guts-caged-auog",  remove_item = true},
                {name = "blood-caged-auog", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "guts",  remove_item = true},
                {name = "blood", amount = IMP_BLOOD},
            },
            crafting_speed = 30,
            tech = "recombinant-ery",
            name = "ex-blo-auog",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-auog.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/blood.png",     scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --skin auog rendering
        {
            ingredients =
            {
                {name = "blood-caged-auog", remove_item = true},
                {name = "skin-caged-auog",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "blood", remove_item = true},
                {name = "skin",  amount = IMP_SKIN},
            },
            crafting_speed = 30,
            tech = "reca",
            name = "ex-ski-auog",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-auog.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/skin.png",      scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --fat auog rendering
        {
            ingredients =
            {
                {name = "skin-caged-auog", remove_item = true},
                {name = "fat-caged-auog",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "skin",        remove_item = true},
                {name = "mukmoux-fat", amount = IMP_FAT},
            },
            crafting_speed = 30,
            tech = "orexigenic",
            name = "ex-fat-auog",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-auog.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mukmoux-fat.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --USED auog rendering
        {
            ingredients =
            {
                {name = "fat-caged-auog", remove_item = true},
                {name = "used-auog",      amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "bones",       amount = BASE_BONES, autotech_is_not_primary_source = true},
                {name = "meat",        amount = 4,          autotech_is_not_primary_source = true},
                {name = "skin",        amount = BASE_SKIN,  autotech_is_not_primary_source = true},
                {name = "mukmoux-fat", remove_item = true,  autotech_is_not_primary_source = true},
                {name = "guts",        amount = BASE_GUTS,  autotech_is_not_primary_source = true},
                {name = "blood",       amount = 50,         autotech_is_not_primary_source = true},
                {name = "brain",       amount = BASE_BRAIN, autotech_is_not_primary_source = true},
                {name = "cage",        remove_item = true,  autotech_is_not_primary_source = true},
            },
            crafting_speed = 40,
            tech = "domestication",
            name = "ex-used-auog",
            icon = "__pyalienlifegraphics__/graphics/icons/used-auog.png",
            icon_size = 64,
        },
    },
}
