--------------------------CADAVERIC ARUM-----------------------

----first----
RECIPE{
    type = "recipe",
    name = "cadaveric-arum-sample",
    categories = {"nursery"},
    enabled = false,
    energy_required = 200,
    ingredients = {
        {type = "item",  name = "alien-sample-02",            amount = 2},
        {type = "item",  name = "cdna",                       amount = 3},
        {type = "item",  name = "bio-sample",                 amount = 7},
        {type = "item",  name = "cadaveric-arum-codex",       amount = 2},
        {type = "item",  name = "earth-tropical-tree-sample", amount = 1},
        {type = "item",  name = "earth-flower-sample",        amount = 1},
        {type = "item",  name = "planter-box",                amount = 1},
        {type = "fluid", name = "water",                      amount = 1000},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = 2},
    },
    icons = {
        {
            icon = "__pyalienlifegraphics__/graphics/icons/cadaveric-arum.png",
            icon_size = 64
        },
        {
            icon = "__pyalienlifegraphics__/graphics/icons/cadaveric-arum-codex.png",
            icon_size = 64,
            scale = 0.25,
            shift = {-8, -8}
        }
    },
    --icons = py.composite_icon("cadaveric-arum", "cadaveric-arum-codex"), (load order problems)
    subgroup = "py-alienlife-cadaveric",
    order = "a-sample",
}:add_unlock("cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "cadaveric-arum-codex",
    categories = {"crafting"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "glass",              amount = 2},
        {type = "item", name = "small-lamp",         amount = 5},
        {type = "item", name = "electronic-circuit", amount = 50},
        {type = "item", name = "tinned-cable",       amount = 20},
    },
    results = {
        {type = "item", name = "cadaveric-arum-codex", amount = 1},
    },
}:add_unlock("cadaveric-arum")

-----SEEDS----

RECIPE{
    type = "recipe",
    name = "cadaveric-arum-seeds",
    categories = {"nursery"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "cadaveric-arum", amount = 4},
    },
    results = {
        {type = "item", name = "cadaveric-arum-seeds", amount = 8},
    },
}:add_unlock("cadaveric-arum")

------RECIPES------

RECIPE{
    type = "recipe",
    name = "cadaveric-processing-01",
    categories = {"nursery"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "cadaveric-arum", amount = 2},
    },
    results = {
        {type = "fluid", name = "dms",                  amount = 25},
        {type = "item",  name = "cadaveric-arum-seeds", amount = 2},
    },
    main_product = "dms",
}:add_unlock("cadaveric-arum-mk02")

RECIPE{
    type = "recipe",
    name = "cadaveric-processing-02",
    categories = {"nursery"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item",  name = "cadaveric-arum", amount = 2},
        {type = "fluid", name = "acidgas",        amount = 100},
    },
    results = {
        {type = "fluid", name = "dms",                  amount = 70},
        {type = "item",  name = "cadaveric-arum-seeds", amount = 2},
    },
    main_product = "dms",
}:add_unlock("cadaveric-arum-mk02")

RECIPE{
    type = "recipe",
    name = "cadaveric-processing-03",
    categories = {"nursery"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "cadaveric-arum", amount = 2},
    },
    results = {
        {type = "fluid", name = "dms",     amount = 25},
        {type = "item",  name = "biomass", amount = 3},
    },
    main_product = "dms",
}:add_unlock("cadaveric-arum-mk02")

RECIPE{
    type = "recipe",
    name = "cadaveric-acidgas-01",
    categories = {"nursery"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "cadaveric-arum", amount = 2},
    },
    results = {
        {type = "fluid", name = "acidgas",              amount = 100},
        {type = "item",  name = "cadaveric-arum-seeds", amount = 2},
    },
    main_product = "acidgas",
}:add_unlock("cadaveric-arum")


RECIPE{
    type = "recipe",
    name = "replicator-cadaveric-arum",
    categories = {"advanced-crafting"},
    enabled = false,
    energy_required = 30,
    ingredients = {
        {type = "item", name = "cadaveric-arum-codex", amount = 1},
        {type = "item", name = "cadaveric-arum-seeds", amount = 200},
        {type = "item", name = "titanium-plate",       amount = 100},
        {type = "item", name = "metallic-glass",       amount = 2},
        {type = "item", name = "biofilm",              amount = 20},
        {type = "item", name = "plastic-bar",          amount = 100},
        {type = "item", name = "blanket-chassi",       amount = 1},
        {type = "item", name = "fertilizer",           amount = 20},
    },
    results = {
        {type = "item", name = "replicator-cadaveric-arum", amount = 1},
    },
}:add_unlock("mega-farm-cadaveric-arum"):add_ingredient{type = "item", name = "nems", amount = 10}:add_ingredient{type = "item", name = "carbon-nanotube", amount = 10}

py.mod_data.smart_farm.crops["replicator-cadaveric-arum"] = {
    resource = "arum",
    recipes = {
        ["arum-super-1"] = 1,
        ["arum-super-2"] = 2,
        ["arum-super-3"] = 3,
        ["arum-super-4"] = 4,
        ["arum-super-5"] = 5,
        ["arum-super-6"] = 6,
        ["arum-super-7"] = 7,
        ["arum-super-8"] = 8,
        ["arum-super-9"] = 9,
        ["arum-super-10"] = 10,
    },
}
