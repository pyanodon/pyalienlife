TECHNOLOGY{
    type = "technology",
    name = "py-science-pack-1",
    icon = "__pyalienlifegraphics2__/graphics/technology/py-science-pack-mk01.png",
    icon_size = 128,
    order = "c-a",
    effects = {},
    unit = {
        count = 100,
        ingredients = {
            {"automation-science-pack", 1},
        },
        time = 50,
    },
    show_levels_info = false,
}

TECHNOLOGY{
    type = "technology",
    name = "py-science-pack-2",
    icon = "__pyalienlifegraphics2__/graphics/technology/py-science-pack-mk02.png",
    icon_size = 128,
    order = "c-a",
    prerequisites = {"py-science-pack-1"},
    effects = {},
    unit = {
        count = 150,
        ingredients = {
            {"automation-science-pack", 1},
            {"logistic-science-pack",   1},
        },
        time = 50,
    },
    show_levels_info = false,
}

TECHNOLOGY{
    type = "technology",
    name = "py-science-pack-3",
    icon = "__pyalienlifegraphics2__/graphics/technology/py-science-pack-mk03.png",
    icon_size = 128,
    order = "c-a",
    prerequisites = {"py-science-pack-2"},
    effects = {},
    unit = {
        count = 150,
        ingredients = {
            {"automation-science-pack", 1},
            {"py-science-pack-1",       1},
            {"logistic-science-pack",   1},
            {"py-science-pack-2",       1},
            {"chemical-science-pack",   1},
        },
        time = 50,
    },
    show_levels_info = false,
}

TECHNOLOGY{
    type = "technology",
    name = "py-science-pack-4",
    icon = "__pyalienlifegraphics2__/graphics/technology/py-science-pack-mk04.png",
    icon_size = 128,
    order = "c-a",
    prerequisites = {"py-science-pack-3"},
    effects = {},
    unit = {
        count = 150,
        ingredients = {
            {"automation-science-pack", 1},
            {"py-science-pack-1",       1},
            {"logistic-science-pack",   1},
            {"military-science-pack",   1},
            {"py-science-pack-2",       1},
            {"chemical-science-pack",   1},
            {"py-science-pack-3",       1},
            {"production-science-pack", 1},
        },
        time = 50,
    },
    show_levels_info = false,
}
