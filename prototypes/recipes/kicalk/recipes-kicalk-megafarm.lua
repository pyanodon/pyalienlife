local tile_count = 529

RECIPE{
    type = "recipe",
    name = "kicalk-super-1",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",  amount = 500},
        {type = "fluid", name = "water", amount = 3000},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 1},
    },
    order = "k-a-a",
}:add_unlock("mega-farm-kicalk")

RECIPE{
    type = "recipe",
    name = "kicalk-super-2",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",  amount = 500},
        {type = "fluid", name = "water", amount = 3000},
        {type = "item",  name = "sand",  amount = 150},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 2},
    },
    order = "k-a-b",
}:add_unlock("mega-farm-kicalk")

RECIPE{
    type = "recipe",
    name = "kicalk-super-3",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",       amount = 500},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 3},
    },
    order = "k-a-c",
}:add_unlock("mega-farm-kicalk")

RECIPE{
    type = "recipe",
    name = "kicalk-super-4",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",       amount = 500},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
        {type = "item",  name = "manure",     amount = 150},

    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 4},
    },
    order = "k-a-d",
}:add_unlock("mega-farm-kicalk")

RECIPE{
    type = "recipe",
    name = "kicalk-super-5",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",       amount = 500},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
        {type = "item",  name = "manure",     amount = 150},
        {type = "item",  name = "ash",        amount = 200},

    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 5},
    },
    order = "k-a-e",
}:add_unlock("mega-farm-kicalk")

RECIPE{
    type = "recipe",
    name = "kicalk-super-6",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",       amount = 500},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
        {type = "item",  name = "manure",     amount = 150},
        {type = "item",  name = "ash",        amount = 200},
        {type = "item",  name = "lignin",     amount = 200},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 6},
    },
    order = "k-a-f",
}:add_unlock("mega-farm-kicalk")

RECIPE{
    type = "recipe",
    name = "kicalk-super-7",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",       amount = 500},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
        {type = "item",  name = "fertilizer", amount = 100},
        {type = "item",  name = "ash",        amount = 200},
        {type = "item",  name = "lignin",     amount = 200},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 7},
    },
    order = "k-a-g",
}:add_unlock("mega-farm-kicalk")

RECIPE{
    type = "recipe",
    name = "kicalk-super-8",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "clay",       amount = 500},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
        {type = "item",  name = "coarse",     amount = 100},
        {type = "item",  name = "manure",     amount = 300},
        {type = "item",  name = "fertilizer", amount = 100},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 8},
    },
    order = "k-a-h",
}:add_unlock("mega-farm-kicalk"):replace_ingredient("manure", "urea")

RECIPE{
    type = "recipe",
    name = "kicalk-super-9",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "lignin",     amount = 200},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
        {type = "item",  name = "coarse",     amount = 100},
        {type = "item",  name = "manure",     amount = 300},
        {type = "item",  name = "blood-meal", amount = 100},
        {type = "item",  name = "fertilizer", amount = 100},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 9},
    },
    order = "k-a-i",
}:add_unlock("mega-farm-kicalk"):replace_ingredient("manure", "urea")

RECIPE{
    type = "recipe",
    name = "kicalk-super-10",
    categories = {"kicalk-farm"},
    subgroup = "py-alienlife-kicalk-smartfarm",
    enabled = false,
    energy_required = 60,
    ingredients = {
        {type = "item",  name = "lignin",     amount = 200},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "small-lamp", amount = 15},
        {type = "item",  name = "manure",     amount = 300},
        {type = "item",  name = "blood-meal", amount = 100},
        {type = "item",  name = "fertilizer", amount = 100},
        {type = "item",  name = "gh",         amount = 3},
    },
    results = {
        {type = "item", name = "kicalk", amount = tile_count * 10},
    },
    order = "k-a-j",
}:add_unlock("mega-farm-kicalk"):replace_ingredient("manure", "urea")

py.mod_data.smart_farm.crops["replicator-kicalk"] = {
    resource = "kicalk-tree",
    recipes = {
        ["kicalk-super-1"] = 1,
        ["kicalk-super-2"] = 2,
        ["kicalk-super-3"] = 3,
        ["kicalk-super-4"] = 4,
        ["kicalk-super-5"] = 5,
        ["kicalk-super-6"] = 6,
        ["kicalk-super-7"] = 7,
        ["kicalk-super-8"] = 8,
        ["kicalk-super-9"] = 9,
        ["kicalk-super-10"] = 10,
    },
}
