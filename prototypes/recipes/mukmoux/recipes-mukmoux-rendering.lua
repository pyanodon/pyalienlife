------------------RENDERING------------------

local INPUT_AMOUNT = 1

local BASE_BONES = 3
local BASE_MEAT = 5
local BASE_SKIN = 4
local BASE_FAT = 5
local BASE_GUTS = 8
local BASE_BLOOD = 130
local BASE_BRAIN = 1

local IMP_BONES = 13
local IMP_MEAT = 24
local IMP_SKIN = 10
local IMP_FAT = 20
local IMP_GUTS = 20
local IMP_BLOOD = 250
local IMP_BRAIN = 4


py.autorecipes{
    name = "rendering",
    categories = {"slaughterhouse"},
    subgroup = "py-alienlife-mukmoux",
    order = "b",
    crafting_speed = 30,
    mats =
    {
        {
            ingredients =
            {
                {name = "caged-mukmoux", amount = INPUT_AMOUNT},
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
            tech = "mukmoux",
            name = "full-render-mukmoux",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/rendering.png", draw_background = false},
                {icon = "__pyalienlifegraphics__/graphics/icons/mukmoux.png",   draw_background = true},
            },
        },
        --brain mukmoux rendering
        {
            ingredients =
            {
                {name = "caged-mukmoux",       remove_item = true},
                {name = "brain-caged-mukmoux", amount = INPUT_AMOUNT},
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
            name = "ex-bra-muk",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-mukmoux.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/brain-05.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --bone mukmoux rendering
        {
            ingredients =
            {
                {name = "brain-caged-mukmoux", remove_item = true},
                {name = "bone-caged-mukmoux",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "brain", remove_item = true},
                {name = "bones", amount = IMP_BONES},
            },
            tech = "bmp",
            name = "ex-bon-muk",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-mukmoux.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/bones-03.png", scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --meat mukmoux rendering
        {
            ingredients =
            {
                {name = "bone-caged-mukmoux", remove_item = true},
                {name = "meat-caged-mukmoux", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "bones", remove_item = true},
                {name = "meat",  amount = IMP_MEAT},
            },
            tech = "anabolic-rna",
            name = "ex-me-muk",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-mukmoux.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/meat-01.png",  scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --guts mukmoux rendering
        {
            ingredients =
            {
                {name = "meat-caged-mukmoux", remove_item = true},
                {name = "guts-caged-mukmoux", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "meat", remove_item = true},
                {name = "guts", amount = IMP_GUTS},
            },
            tech = "antitumor",
            name = "ex-gut-muk",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-mukmoux.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mip/guts-07.png",  scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --blood mukmoux rendering
        {
            ingredients =
            {
                {name = "guts-caged-mukmoux",  remove_item = true},
                {name = "blood-caged-mukmoux", amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "guts",  remove_item = true},
                {name = "blood", amount = IMP_BLOOD},
            },
            tech = "recombinant-ery",
            name = "ex-blo-muk",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-mukmoux.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/blood.png",        scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --skin mukmoux rendering
        {
            ingredients =
            {
                {name = "blood-caged-mukmoux", remove_item = true},
                {name = "skin-caged-mukmoux",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "blood", remove_item = true},
                {name = "skin",  amount = IMP_SKIN},
            },
            tech = "reca",
            name = "ex-ski-muk",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-mukmoux.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/skin.png",         scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
        --fat mukmoux rendering
        {
            ingredients =
            {
                {name = "skin-caged-mukmoux", remove_item = true},
                {name = "fat-caged-mukmoux",  amount = INPUT_AMOUNT},
            },
            results =
            {
                {name = "skin",        remove_item = true},
                {name = "mukmoux-fat", amount = IMP_FAT},
            },
            tech = "orexigenic",
            name = "ex-fat-muk",
            icons = {
                {icon = "__pyalienlifegraphics__/graphics/icons/caged-mukmoux.png"},
                {icon = "__pyalienlifegraphics__/graphics/icons/mukmoux-fat.png",  scale = 0.25, shift = {-8, -8}},
            },
            icon_size = 64,
        },
    },
}
