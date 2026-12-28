--------------------------YOTOIS-----------------------


----first----
RECIPE{
    type = "recipe",
    name = "yotoi-sample",
    categories = {"nursery"},
    enabled = false,
    energy_required = 250,
    ingredients = {
        {type = "item",  name = "alien-sample-02",            amount = 2},
        {type = "item",  name = "cdna",                       amount = 3},
        {type = "item",  name = "bio-sample",                 amount = 10},
        {type = "item",  name = "wood-seedling",              amount = 5},
        {type = "item",  name = "yotoi-codex",                amount = 1},
        {type = "item",  name = "earth-tropical-tree-sample", amount = 1},
        {type = "item",  name = "planter-box",                amount = 1},
        {type = "fluid", name = "water",                      amount = 1000},
    },
    results = {
        {type = "item", name = "yotoi", amount = 2},
    },
    icons = py.composite_icon("yotoi", "yotoi-codex"),
    subgroup = "py-alienlife-yotoi",
    order = "a-sample",
}:add_unlock("yotoi")

RECIPE{
    type = "recipe",
    name = "yotoi-codex",
    categories = {"crafting"},
    enabled = false,
    energy_required = 15,
    ingredients = {
        {type = "item", name = "glass",              amount = 2},
        {type = "item", name = "small-lamp",         amount = 5},
        {type = "item", name = "electronic-circuit", amount = 50},
    },
    results = {
        {type = "item", name = "yotoi-codex", amount = 1},
    },
}:add_unlock("yotoi")

RECIPE{
    type = "recipe",
    name = "earth-tropical-tree-sample",
    categories = {"data-array"},
    enabled = false,
    energy_required = 300,
    ingredients = {
        {type = "item", name = "earth-generic-sample",  amount = 1},
        {type = "item", name = "logistic-science-pack", amount = 100},
        {type = "item", name = "yotoi-codex",           amount = 1},
    },
    results = {
        {type = "item", name = "earth-tropical-tree-sample", amount = 1},
    },
}:add_unlock("yotoi")

---breeding---

---fruits---

-----SEEDS----

RECIPE{
    type = "recipe",
    name = "yotoi-seeds",
    categories = {"nursery"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "yotoi-fruit", amount = 8},
    },
    results = {
        {type = "item", name = "yotoi-seeds", amount = 3},
    },
}:add_unlock("yotoi")

-----LEAVES----

RECIPE{
    type = "recipe",
    name = "yotoi-leaves",
    categories = {"wpu"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "yotoi", amount = 2},
    },
    results = {
        {type = "item", name = "yotoi-leaves", amount = 5},
    },
}:add_unlock("yotoi")

-----REPLICATOR----

RECIPE{
    type = "recipe",
    name = "replicator-yotoi",
    categories = {"advanced-crafting"},
    enabled = false,
    energy_required = 30,
    ingredients = {
        {type = "item", name = "yotoi-codex",    amount = 1},
        {type = "item", name = "yotoi-seeds",    amount = 200},
        {type = "item", name = "titanium-plate", amount = 100},
        {type = "item", name = "metallic-glass", amount = 2},
        {type = "item", name = "biofilm",        amount = 20},
        {type = "item", name = "plastic-bar",    amount = 100},
        {type = "item", name = "blanket-chassi", amount = 1},
        {type = "item", name = "fertilizer",     amount = 40},
    },
    results = {
        {type = "item", name = "replicator-yotoi", amount = 1},
    },
}:add_unlock("mega-farm-yotoi"):add_ingredient{type = "item", name = "nems", amount = 10}:add_ingredient{type = "item", name = "carbon-nanotube", amount = 10}

RECIPE{
    type = "recipe",
    name = "replicator-yotoi-fruit",
    categories = {"advanced-crafting"},
    enabled = false,
    energy_required = 30,
    ingredients = {
        {type = "item", name = "yotoi-codex",    amount = 1},
        {type = "item", name = "yotoi",          amount = 50},
        {type = "item", name = "titanium-plate", amount = 100},
        {type = "item", name = "metallic-glass", amount = 2},
        {type = "item", name = "biofilm",        amount = 20},
        {type = "item", name = "plastic-bar",    amount = 100},
        {type = "item", name = "blanket-chassi", amount = 1},
        {type = "item", name = "fertilizer",     amount = 40},
    },
    results = {
        {type = "item", name = "replicator-yotoi-fruit", amount = 1},
    },
}:add_unlock("mega-farm-yotoi"):add_ingredient{type = "item", name = "nems", amount = 10}:add_ingredient{type = "item", name = "carbon-nanotube", amount = 10}
