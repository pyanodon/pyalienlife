--------------------------MOONDROP-----------------------


----first----
RECIPE{
    type = "recipe",
    name = "moondrop-sample",
    categories = {"nursery"},
    enabled = false,
    energy_required = 200,
    ingredients = {
        --{type = 'item', name = 'alien-sample01', amount = 2},
        -- {type = 'item', name = 'cdna', amount = 3},
        {type = "item",  name = "moondrop-codex", amount = 1},
        {type = "item",  name = "petri-dish",     amount = 2},
        {type = "item",  name = "planter-box",    amount = 1},
        {type = "fluid", name = "water",          amount = 1000},
    },
    results = {
        {type = "item", name = "moondrop", amount = 4},
    },
    icons = py.composite_icon("moondrop", "moondrop-codex"),
    subgroup = "py-alienlife-moon",
    order = "a-sample",
}:add_unlock("moondrop")

RECIPE{
    type = "recipe",
    name = "moondrop-codex",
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
        {type = "item", name = "moondrop-codex", amount = 1},
    },
}:add_unlock("moondrop")

---breeding---

-----SEEDS----

RECIPE{
    type = "recipe",
    name = "moondrop-seeds",
    categories = {"nursery"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "moondrop", amount = 5, ignored_by_stats = 5},
    },
    results = {
        {type = "item", name = "moondrop",       amount = 2,     ignored_by_productivity = 2, ignored_by_stats = 2},
        {type = "item", name = "moondrop",       amount_min = 1, amount_max = 3,              independent_probability = 0.10, ignored_by_productivity = 3, ignored_by_stats = 3},
        {type = "item", name = "moondrop-seeds", amount = 7},
        {type = "item", name = "moondrop-seeds", amount_min = 1, amount_max = 3,              independent_probability = 0.25},
    },
    main_product = "moondrop-seeds",
}:add_unlock("moondrop")
