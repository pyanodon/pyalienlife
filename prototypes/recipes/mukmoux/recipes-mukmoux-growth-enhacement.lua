py.autorecipes{
    name = "mukmoux-improved",
    categories = {"mukmoux"},
    subgroup = "py-alienlife-mukmoux",
    order = "b",
    --main_product = "mukmoux",
    mats =
    {
        --nanochondria
        {
            ingredients =
            {
                {name = "nanochondria",  amount = 1},
                {name = "caged-mukmoux", amount = 1},
            } --[[@as data.IngredientPrototype[] ]],
            results =
            {
                {name = "brain-caged-mukmoux", amount = 1},
            } --[[@as data.ProductPrototype[] ]],
            crafting_speed = 30,
            tech = "nanochondria",
        },
        --nanochondria and gh
        {
            ingredients =
            {
                --{name='nanochondria', amount =1},
                {name = "gh", amount = 1},
            },
            results =
            {

            },
            crafting_speed = 12,
            tech = "nanochondria",
        },
        --bmp
        {
            ingredients =
            {
                {name = "gh",           remove_item = true},
                {name = "nanochondria", remove_item = true},
                {name = "bmp",          amount = 1},
            },
            results =
            {
                {name = "brain-caged-mukmoux", remove_item = true},
                {name = "bone-caged-mukmoux",  amount = 1},
            },
            crafting_speed = 30,
            tech = "bmp",
        },

        --bmp and gh
        {
            ingredients =
            {
                --{name='nanochondria', amount =1},
                {name = "gh", amount = 1},
            },
            results =
            {

            },
            crafting_speed = 12,
            tech = "bmp",
        },
        --rna anabolic
        {
            ingredients =
            {
                {name = "gh",           remove_item = true},
                {name = "bmp",          remove_item = true},
                {name = "anabolic-rna", amount = 1},
            },
            results =
            {
                {name = "bone-caged-mukmoux", remove_item = true},
                {name = "meat-caged-mukmoux", amount = 1},
            },
            crafting_speed = 30,
            tech = "anabolic-rna",
        },
        --rna anabolic and gh
        {
            ingredients =
            {
                --{name='nanochondria', amount =1},
                {name = "gh", amount = 1},
            },
            results =
            {

            },
            crafting_speed = 12,
            tech = "anabolic-rna",
        },
        --antitumor
        {
            ingredients =
            {
                {name = "gh",           remove_item = true},
                {name = "anabolic-rna", remove_item = true},
                {name = "antitumor",    amount = 1},
            },
            results =
            {
                {name = "meat-caged-mukmoux", remove_item = true},
                {name = "guts-caged-mukmoux", amount = 1},
            },
            crafting_speed = 30,
            tech = "antitumor",
        },
        --antitumor and gh
        {
            ingredients =
            {
                --{name='nanochondria', amount =1},
                {name = "gh", amount = 1},
            },
            results =
            {

            },
            crafting_speed = 12,
            tech = "antitumor",
        },
        --Recombinant Ery
        {
            ingredients =
            {
                {name = "gh",              remove_item = true},
                {name = "antitumor",       remove_item = true},
                {name = "recombinant-ery", amount = 1},
            },
            results =
            {
                {name = "guts-caged-mukmoux",  remove_item = true},
                {name = "blood-caged-mukmoux", amount = 1},
            },
            crafting_speed = 30,
            tech = "recombinant-ery",
        },
        --Recombinant Ery and gh
        {
            ingredients =
            {
                {name = "gh", amount = 1},
            },
            results =
            {

            },
            crafting_speed = 12,
            tech = "recombinant-ery",
        },
        --reca
        {
            ingredients =
            {
                {name = "gh",              remove_item = true},
                {name = "recombinant-ery", remove_item = true},
                {name = "reca",            amount = 1},
            },
            results =
            {
                {name = "blood-caged-mukmoux", remove_item = true},
                {name = "skin-caged-mukmoux",  amount = 1},
            },
            crafting_speed = 30,
            tech = "reca",
        },
        --reca and gh
        {
            ingredients =
            {
                {name = "gh", amount = 1},
            },
            results =
            {

            },
            crafting_speed = 12,
            tech = "reca",
        },
        --orexigenic
        {
            ingredients =
            {
                {name = "gh",         remove_item = true},
                {name = "reca",       remove_item = true},
                {name = "orexigenic", amount = 1},
            },
            results =
            {
                {name = "skin-caged-mukmoux", remove_item = true},
                {name = "fat-caged-mukmoux",  amount = 1},
            },
            crafting_speed = 30,
            tech = "orexigenic",
        },
        --orexigenic and gh
        {
            ingredients =
            {
                {name = "gh", amount = 1},
            },
            results =
            {

            },
            crafting_speed = 12,
            tech = "orexigenic",
        },
    },
}
