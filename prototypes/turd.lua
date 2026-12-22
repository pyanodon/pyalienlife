local tech_upgrades = {
    require "prototypes/upgrades/biofactory",
    require "prototypes/upgrades/compost",
    require "prototypes/upgrades/creature",
    require "prototypes/upgrades/incubator",
    require "prototypes/upgrades/slaughterhouse",
    require "prototypes/upgrades/arthurian",
    require "prototypes/upgrades/dhilmos",
    require "prototypes/upgrades/dingrits",
    require "prototypes/upgrades/korlex",
    require "prototypes/upgrades/fawogae",
    require "prototypes/upgrades/moss",
    require "prototypes/upgrades/scrondrix",
    require "prototypes/upgrades/vonix",
    require "prototypes/upgrades/yaedols",
}


if (data and mods.pyhightech) or (script and script.active_mods.pyhightech) then -- is pyHT installed?
    for _, upgrade in pairs {
        "prototypes/upgrades/fwf",
        "prototypes/upgrades/cadaveric",
        "prototypes/upgrades/moondrop",
        "prototypes/upgrades/auog",
        "prototypes/upgrades/arqad",
        "prototypes/upgrades/phadai",
        "prototypes/upgrades/phagnot",
        "prototypes/upgrades/sponge",
        "prototypes/upgrades/tuuphra",
        "prototypes/upgrades/ulric",
        "prototypes/upgrades/vrauks",
        "prototypes/upgrades/xyhiphoe",
        "prototypes/upgrades/seaweed",
    } do
        table.insert(tech_upgrades, require(upgrade))
    end
end

if (data and mods.pyalternativeenergy) or (script and script.active_mods.pyalternativeenergy) then -- is pyAE installed?
    for _, upgrade in pairs {
        "prototypes/upgrades/atomizer",
        "prototypes/upgrades/bioreactor",
        "prototypes/upgrades/zungror",
        "prototypes/upgrades/numal",
        "prototypes/upgrades/data-array",
        "prototypes/upgrades/xeno",
        "prototypes/upgrades/fish",
        "prototypes/upgrades/cottongut",
        "prototypes/upgrades/guar",
        "prototypes/upgrades/kicalk",
        "prototypes/upgrades/rennea",
        "prototypes/upgrades/navens",
        "prototypes/upgrades/antelope",
        "prototypes/upgrades/bhoddos",
        "prototypes/upgrades/genlab",
        "prototypes/upgrades/grod",
        "prototypes/upgrades/research",
        "prototypes/upgrades/yotoi",
        "prototypes/upgrades/cridren",
        "prototypes/upgrades/kmauts",
        "prototypes/upgrades/trits",
        "prototypes/upgrades/ralesia",
        "prototypes/upgrades/mukmoux",
        "prototypes/upgrades/simikmetalMK01",
        "prototypes/upgrades/simikmetalMK02",
        "prototypes/upgrades/simikmetalMK03",
        "prototypes/upgrades/simikmetalMK04",
        "prototypes/upgrades/simikmetalMK05",
        "prototypes/upgrades/simikmetalMK06",
        "prototypes/upgrades/sap",
        "prototypes/upgrades/bioprinting",
        "prototypes/upgrades/zipir",
    } do
        table.insert(tech_upgrades, require(upgrade))
    end
end

if (data and mods.pyhightech) or (script and script.active_mods.pyhightech) then -- is pyHT installed?
    for _, upgrade in pairs {
        "prototypes/upgrades/wpu",                                               -- wood processing unit must be executed last as this one adjusts module categories of other turds.
    } do
        table.insert(tech_upgrades, require(upgrade))
    end
end

---@type string[]
py.turd_module_categories = {}

table.sort(tech_upgrades, function(a, b) return a.master_tech.name < b.master_tech.name end)

local function build_module_effects_turd(tech_upgrade, sub_tech, effect)
    local mk1, mk1_module_slots
    if tech_upgrade.affected_entities then
        local mk1_name = tech_upgrade.affected_entities[1]
        mk1 = data.raw.furnace[mk1_name] or data.raw["assembling-machine"][mk1_name]
        if not mk1 then error("TURD ERROR: No mk1 building found: " .. mk1_name) end
        mk1_module_slots = mk1.module_slots
    end

    local effective_speed

    local is_this_a_speed_module_that_effects_farm_buildings = mk1 --[[@cast -?]].crafting_speed ~= 1 and
    tech_upgrade.module_category and tech_upgrade.affected_entities and effect.speed and effect.speed ~= 0
    if is_this_a_speed_module_that_effects_farm_buildings then
        effective_speed = mk1_module_slots --[[@cast -?]] * effect.speed
    end

    local module = {
        type = "module",
        name = sub_tech.name .. "-module",
        icon = sub_tech.icon,
        icon_size = sub_tech.icon_size,
        category = tech_upgrade.module_category or error("TURD ERROR: No module category defined for " .. sub_tech.name),
        tier = 1,
        hidden = true, -- does this break helmod?
        flags = { "not-stackable" },
        subgroup = "py-alienlife-turd-modules",
        order = "z",
        stack_size = 1,
        effect = {
            consumption = effect.consumption or 0,
            speed = effective_speed or effect.speed or 0,
            productivity = effect.productivity or 0,
            pollution = -1 * (effect.pollution or 0),
            quality = effect.quality or 0,
        },
        localised_name = { "technology-name." .. sub_tech.name },
        localised_description = { "turd.font", { "turd.module" } },
        not_voidable = true,
    }

    if not data.raw["module-category"][module.category] then
        data:extend { {
            type = "module-category",
            name = module.category,
        } }
    end

    py.turd_module_categories[#py.turd_module_categories + 1] = module.category

    if effective_speed then
        local adjusted_speed = effect.speed * 100
        py.add_to_description(module, { "turd.adjusted-speed" },
            (adjusted_speed >= 0 and "+" or "") .. tostring(adjusted_speed) .. "%")
    end

    if is_this_a_speed_module_that_effects_farm_buildings then
        for i, entity in pairs(tech_upgrade.affected_entities or {}) do
            entity = data.raw.furnace[entity] or data.raw["assembling-machine"][entity]
            local module = table.deepcopy(module)
            module.name = module.name .. "-mk0" .. i
            module.tier = i
            if i ~= 1 and entity.module_slots and entity.module_slots ~= 0 then
                module.effect.speed = effect.speed * entity.module_slots * i
            end
            if i ~= 1 then
                module.localised_name = { "", { "technology-name." .. sub_tech.name }, " MK0" .. i }
            end
            data:extend { module }
        end
    else
        data:extend { module }
    end

    -- https://github.com/pyanodon/pybugreports/issues/809
    if effect.productivity and effect.productivity ~= 0 then
        for _, recipe in pairs(data.raw.recipe) do
            if not recipe.allow_productivity and RECIPE(recipe.name):has_categories(mk1 --[[@cast -?]].crafting_categories) then
                recipe.allow_productivity = true
            end
        end
    end
end

local recipes_with_turd_description = {}
local function build_tech_upgrade(tech_upgrade)
    local master_tech = tech_upgrade.master_tech
    local effects = master_tech.effects or {}

    for _, sub_tech in pairs(tech_upgrade.sub_techs) do
        data:extend { {
            type = "sprite",
            name = sub_tech.name,
            filename = sub_tech.icon,
            size = sub_tech.icon_size,
        } }

        effects[#effects + 1] = {
            type = "nothing",
            icon = sub_tech.icon,
            icon_size = sub_tech.icon_size,
            effect_description = {
                "",
                "[font=default-semibold][color=255,230,192]",
                { "technology-name." .. sub_tech.name },
                "[/color][/font]\n",
                { "technology-description." .. sub_tech.name },
            },
        }

        for _, effect in pairs(sub_tech.effects) do
            if effect.type == "module-effects" then
                build_module_effects_turd(tech_upgrade, sub_tech, effect)
            elseif effect.type == "unlock-recipe" and not effect.also_unlocked_by_techs and data.raw.recipe[effect.recipe] and not recipes_with_turd_description[effect.recipe] then
                py.add_to_description(data.raw.recipe[effect.recipe], nil, { "turd.font", { "turd.recipe" } })
                recipes_with_turd_description[effect.recipe] = true
            elseif effect.type == "recipe-replacement" and data.raw.recipe[effect.new] then
                py.add_to_description(data.raw.recipe[effect.new], nil, { "turd.font", { "turd.recipe-replacement" } })
                local recipe = data.raw.recipe[effect.new]
                local icon_base = recipe and RECIPE(recipe.name):get_icons()
                if icon_base then
                    -- Combine the base icon with our overlay
                    recipe.icons = util.combine_icons(icon_base, { {
                        icon = "__pycoalprocessinggraphics__/graphics/icons/gui/turd.png",
                        shift = { 10, -10 },
                        scale = 0.35,
                    } }, {}, 40)
                    -- this property isn't transferred by combine_icons and allows the overlay to sit outside the render area of the base icon
                    recipe.icons[#recipe.icons].floating = true
                    recipe.icon = nil
                    recipe.icon_size = nil
                end
            elseif effect.type == "machine-replacement" then
                local machine
                for _, prototype_category in py.iter_prototype_categories("entity") do
                    machine = prototype_category[effect.new]
                    if machine then break end
                end
                -- can be nil if all categories are somehow missing it
                if machine then
                    local icon_base = machine.icons or { {
                        icon = machine.icon,
                        icon_size = machine.icon_size,
                    } }
                    machine.icons = util.combine_icons(icon_base, { {
                        icon = "__pycoalprocessinggraphics__/graphics/icons/gui/turd.png",
                        shift = { 10, -10 },
                        scale = 0.35,
                    } }, {}, 40)
                    machine.icons[#machine.icons].floating = true
                    machine.icon = nil
                    machine.icon_size = nil
                else
                    error(string.format("No entity found with name %s", effect.new))
                end
            end
        end
    end

    TECHNOLOGY {
        type = "technology",
        name = master_tech.name,
        icon = master_tech.icon,
        icon_size = master_tech.icon_size,
        order = master_tech.order,
        prerequisites = master_tech.prerequisites,
        effects = effects,
        unit = master_tech.unit,
        localised_description = { "", { "turd.font", { "turd.tech" } }, "\n", { "turd.tech-2", tostring(#tech_upgrade.sub_techs) } },
    }
end

if helpers.stage == "prototype" then
    for _, tech_upgrade in pairs(tech_upgrades) do build_tech_upgrade(tech_upgrade) end
end

local indexed_tech_upgrades = {}
local farm_building_tiers = {}
local turd_machines = {}
for _, upgrade in pairs(tech_upgrades) do
    local indexed_sub_techs = {}
    for _, sub_tech in pairs(upgrade.sub_techs) do
        indexed_sub_techs[sub_tech.name] = sub_tech
        for _, effect in pairs(type(sub_tech.effects) == "table" and sub_tech.effects or {}) do
            if effect.type == "machine-replacement" then
                turd_machines[effect.new] = effect.old
            end
        end
    end
    ---@diagnostic disable-next-line: assign-type-mismatch
    upgrade.sub_techs = indexed_sub_techs

    indexed_tech_upgrades[upgrade.master_tech.name] = upgrade

    local indexed_affected_entities = {}
    for i, affected_entity in pairs(upgrade.affected_entities) do
        indexed_affected_entities[affected_entity] = i
        if upgrade.module_category then farm_building_tiers[affected_entity] = i end
    end
    ---@diagnostic disable-next-line: assign-type-mismatch
    upgrade.affected_entities = indexed_affected_entities
end

if helpers.stage == "prototype" then
    py.yafc_integrations.pyalienlife_turds = function()
        py.log.debug("Improve TURD selection")

        ITEM {
            type = "item",
            name = "hidden-beacon-turd",
            icon = data.raw["beacon"]["hidden-beacon-turd"].icon,
            icon_size = data.raw["beacon"]["hidden-beacon-turd"].icon_size,
            place_result = "hidden-beacon-turd",
        }
        RECIPE {
            type = "recipe",
            name = "hidden-beacon-turd",
            ingredients = {},
            results = { { type = "item", name = "hidden-beacon-turd", amount = 1 } },
        }

        for _, tech_upgrade in pairs(indexed_tech_upgrades) do
            local master_tech = tech_upgrade.master_tech
            for _, tech in pairs(tech_upgrade.sub_techs) do
                local effects = {}
                for _, effect in pairs(tech.effects) do
                    if effect.type == "module-effects" then
                        local modules = {}
                        if data.raw.module[tech.name .. "-module"] then
                            table.insert(modules, tech.name .. "-module")
                        else
                            for i, entity in pairs(tech_upgrade.affected_entities or {}) do
                                table.insert(modules, tech.name .. "-module-mk0" .. i)
                            end
                        end
                        for _, module in pairs(modules) do
                            RECIPE {
                                type = "recipe",
                                name = module,
                                enabled = false,
                                ingredients = {},
                                result = module,
                            }
                            table.insert(effects, {
                                type = "unlock-recipe",
                                recipe = module,
                            })
                        end
                    elseif effect.type == "unlock-recipe" then
                        table.insert(effects, {
                            type = "unlock-recipe",
                            recipe = effect.recipe,
                        })
                    elseif effect.type == "recipe-replacement" then
                        table.insert(effects, {
                            type = "unlock-recipe",
                            recipe = effect.new,
                        })
                    end
                end
                TECHNOLOGY {
                    type = "technology",
                    name = "turd-select-" .. tech.name,
                    localised_name = { "", { "turd.select" }, " ", { "technology-name." .. tech.name } },
                    icon = tech.icon,
                    icon_size = tech.icon_size,
                    order = tech.order,
                    prerequisites = {},
                    effects = {},
                    enabled = false,
                    unit = {
                        count = 1,
                        ingredients = {},
                        time = 60,
                    },
                }
                TECHNOLOGY {
                    type = "technology",
                    name = tech.name,
                    icon = tech.icon,
                    icon_size = tech.icon_size,
                    order = tech.order,
                    prerequisites = { master_tech.name, "turd-select-" .. tech.name },
                    effects = effects,
                    unit = {
                        count = 1,
                        ingredients = {},
                        time = 60,
                    },
                }
            end
        end
    end
end

return { indexed_tech_upgrades, farm_building_tiers, turd_machines }
