local tile_count = 529

RECIPE{
    type = "recipe",
    name = "arum-super-1",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "coal-gas",   amount = 1000},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 1},
    },
    order = "arum-a",
}:add_unlock("mega-farm-cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "arum-super-2",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "fluid", name = "water",      amount = 3000},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 1.5},
    },
    order = "arum-b",
} --[[@as data.RecipePrototype]]:add_unlock("mega-farm-cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "arum-super-3",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "item",  name = "sand",       amount = 150},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 3},
    },
    order = "arum-c",
}:add_unlock("mega-farm-cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "arum-super-4",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "manure",     amount = 150},

    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 4},
    },
    order = "arum-d",
}:add_unlock("mega-farm-cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "arum-super-5",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "manure",     amount = 150},
        {type = "item",  name = "ash",        amount = 200},

    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 5},
    },
    order = "arum-e",
}:add_unlock("mega-farm-cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "arum-super-6",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "manure",     amount = 150},
        {type = "item",  name = "ash",        amount = 200},
        {type = "item",  name = "lignin",     amount = 200},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 6},
    },
    order = "arum-f",
}:add_unlock("mega-farm-cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "arum-super-7",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "water",      amount = 3000},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "fertilizer", amount = 100},
        {type = "item",  name = "ash",        amount = 200},
        {type = "item",  name = "lignin",     amount = 200},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 7},
    },
    order = "arum-g",
}:add_unlock("mega-farm-cadaveric-arum")

RECIPE{
    type = "recipe",
    name = "arum-super-8",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "stone-wool", amount = 100},
        {type = "fluid", name = "acidgas",    amount = 1000},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "coarse",     amount = 100},
        {type = "item",  name = "manure",     amount = 300},
        {type = "item",  name = "fertilizer", amount = 100},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 8},
    },
    order = "arum-h",
}:add_unlock("mega-farm-cadaveric-arum"):replace_ingredient("manure", "urea")

RECIPE{
    type = "recipe",
    name = "arum-super-9",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 100,
    ingredients = {
        {type = "item",  name = "lignin",     amount = 200},
        {type = "fluid", name = "acidgas",    amount = 1000},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "coarse",     amount = 100},
        {type = "item",  name = "manure",     amount = 300},
        {type = "item",  name = "blood-meal", amount = 100},
        {type = "item",  name = "fertilizer", amount = 100},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 9},
    },
    order = "arum-i",
}:add_unlock("mega-farm-cadaveric-arum"):replace_ingredient("manure", "urea")

RECIPE{
    type = "recipe",
    name = "arum-super-10",
    categories = {"arum-farm"},
    subgroup = "py-alienlife-cadaveric-smartfarm",
    enabled = false,
    energy_required = 60,
    ingredients = {
        {type = "item",  name = "lignin",     amount = 200},
        {type = "fluid", name = "acidgas",    amount = 1000},
        {type = "fluid", name = "coal-gas",   amount = 1000},
        {type = "item",  name = "sand",       amount = 150},
        {type = "item",  name = "manure",     amount = 300},
        {type = "item",  name = "blood-meal", amount = 100},
        {type = "item",  name = "fertilizer", amount = 100},
        {type = "item",  name = "gh",         amount = 3},
    },
    results = {
        {type = "item", name = "cadaveric-arum", amount = tile_count * 10},
    },
    order = "arum-j",
}:add_unlock("mega-farm-cadaveric-arum"):replace_ingredient("manure", "urea")
