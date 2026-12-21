py.autorecipes{
    name = "korlex-improved",
    categories = {"korlex"},
    subgroup = "py-alienlife-korlex",
    order = "b",
    --main_product = "korlex",
    mats =
    {
        --nanochondria
        {
            ingredients =
            {
                {name = "caged-korlex", amount = 1},
                {name = "nanochondria", amount = 1},
                {name = "antiviral",    amount = 1},
            } --[[@as data.IngredientPrototype[] ]],
            results =
            {
                {name = "brain-caged-korlex", amount = 1},
            } --[[@as data.ProductPrototype[] ]],
            crafting_speed = 90,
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
            crafting_speed = 30,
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
                {name = "brain-caged-korlex", remove_item = true},
                {name = "bone-caged-korlex",  amount = 1},
            },
            crafting_speed = 90,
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
            crafting_speed = 30,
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
                {name = "bone-caged-korlex", remove_item = true},
                {name = "meat-caged-korlex", amount = 1},
            },
            crafting_speed = 90,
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
            crafting_speed = 30,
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
                {name = "meat-caged-korlex", remove_item = true},
                {name = "guts-caged-korlex", amount = 1},
            },
            crafting_speed = 90,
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
            crafting_speed = 30,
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
                {name = "guts-caged-korlex",  remove_item = true},
                {name = "blood-caged-korlex", amount = 1},
            },
            crafting_speed = 90,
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
            crafting_speed = 30,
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
                {name = "blood-caged-korlex", remove_item = true},
                {name = "skin-caged-korlex",  amount = 1},
            },
            crafting_speed = 90,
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
            crafting_speed = 30,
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
                {name = "skin-caged-korlex", remove_item = true},
                {name = "fat-caged-korlex",  amount = 1},
            },
            crafting_speed = 90,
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
            crafting_speed = 30,
            tech = "orexigenic",
        },
    },
}
