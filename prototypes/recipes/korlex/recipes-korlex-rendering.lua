------------------RENDERING------------------

local INPUT_AMOUNT = 1

local BASE_BONES = 3
local BASE_MEAT = 3
local BASE_SKIN = 5
local BASE_FAT = 3
local BASE_GUTS = 2
local BASE_BLOOD = 30
local BASE_BRAIN = 1

local IMP_BONES = 9
local IMP_MEAT = 10
local IMP_SKIN = 13
local IMP_FAT = 8
local IMP_GUTS = 7
local IMP_BLOOD = 100
local IMP_BRAIN = 4


py.autorecipes{
    name = "rendering",
    categories = {"slaughterhouse"},
    subgroup = "py-alienlife-korlex",
    order = "b",
    crafting_speed = 30,
    mats =
    {
        {
            ingredients =
            {
                {name = "caged-korlex", amount = INPUT_AMOUNT},
            } --[[@as data.IngredientPrototype[] ]],
            results =
            {
                {name = "bones",       amount = BASE_BONES},
                {name = "meat",        amount = BASE_MEAT},
                {name = "skin",        amount = BASE_SKIN},
                {name = "mukmoux-fat", amount = BASE_FAT},
                {name = "guts",        amount = BASE_GUTS},
                {name = "blood",       amount = BASE_BLOOD},
                {name = "cage",        amount = INPUT_AMOUNT},
                {name = "brain",       amount = BASE_BRAIN},
            } --[[@as data.ProductPrototype[] ]],
            crafting_speed = 30,
            tech = "korlex",
            name = "full-render-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/rendering.png", draw_background = false},
                {icon = "__pyalienlifegraphics__/graphics/icons/korlex.png",    draw_background = true},
            },
        },
        --brain korlex rendering
        {
            ingredients =
            {
                {name = "caged-korlex",       remove_item = true},
                {name = "brain-caged-korlex", amount = INPUT_AMOUNT},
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
            tech = "nanochondria",
            name = "ex-bra-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-korlex.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/brain-05.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --bone korlex rendering
        {
            ingredients =
            {
                {name = "brain-caged-korlex", remove_item = true},
                {name = "bone-caged-korlex",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "brain", remove_item = true},
                {name = "bones", amount = IMP_BONES},
            },
            tech = "bmp",
            name = "ex-bon-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-korlex.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/bones-03.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --meat korlex rendering
        {
            ingredients =
            {
                {name = "bone-caged-korlex", remove_item = true},
                {name = "meat-caged-korlex", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "bones", remove_item = true},
                {name = "meat",  amount = IMP_MEAT},
            },
            tech = "anabolic-rna",
            name = "ex-me-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-korlex.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/meat-01.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --guts korlex rendering
        {
            ingredients =
            {
                {name = "meat-caged-korlex", remove_item = true},
                {name = "guts-caged-korlex", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "meat", remove_item = true},
                {name = "guts", amount = IMP_GUTS},
            },
            tech = "antitumor",
            name = "ex-gut-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-korlex.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/guts-07.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --blood korlex rendering
        {
            ingredients =
            {
                {name = "guts-caged-korlex",  remove_item = true},
                {name = "blood-caged-korlex", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "guts",  remove_item = true},
                {name = "blood", amount = IMP_BLOOD},
            },
            tech = "recombinant-ery",
            name = "ex-blo-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-korlex.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/blood.png",       scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --skin korlex rendering
        {
            ingredients =
            {
                {name = "blood-caged-korlex", remove_item = true},
                {name = "skin-caged-korlex",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "blood", remove_item = true},
                {name = "skin",  amount = IMP_SKIN},
            },
            tech = "reca",
            name = "ex-ski-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-korlex.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/skin.png",        scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --fat korlex rendering
        {
            ingredients =
            {
                {name = "skin-caged-korlex", remove_item = true},
                {name = "fat-caged-korlex",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "skin",        remove_item = true},
                {name = "mukmoux-fat", amount = IMP_FAT},
            },
            tech = "orexigenic",
            name = "ex-fat-kor",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-korlex.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mukmoux-fat.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
    },
}
