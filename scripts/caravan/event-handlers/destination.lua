---@namespace PyAlienLife
---@type PyAlienLifeStorage
storage = storage --[[@as PyAlienLifeStorage]]

local CaravanImpl = require "__pyalienlife__/scripts/caravan/impl"
local CaravanGui = require "__pyalienlife__/scripts/caravan/gui"
local CaravanGuiComponents = require "__pyalienlife__/scripts/caravan/gui/components"
local CaravanUtils = require "__pyalienlife__/scripts/caravan/utils"

gui_events[defines.events.on_gui_click]["py_caravan_destination_add_button"] = function(event)
    local player = game.get_player(event.player_index) ---@cast player LuaPlayer
    local element = event.element

    local unit_number = CaravanGui.get_gui(player).tags.unit_number
    assert(unit_number)
    local last_opened = {
        caravan = unit_number,
    }
    -- edge case: when having the edit_interrupt GUI open, clicking on the Add destination button in the caravan GUI
    -- should close the edit_interrupt GUI. But the on_gui_click event handler responsible for that is called AFTER
    -- the event handler for 'Add destination'. The latter closes both GUIs, and reopens them afterwards.
    -- This results in the destination being added to the interrupt, not the regular schedule.
    -- As this is the only button that behaves like that, I think it's fine to have an ad-hoc check here.
    --
    -- If it comes up again, we can add a flag in last_opened instead
    if player.gui.screen.edit_interrupt_gui then
        player.gui.screen.edit_interrupt_gui.destroy()
        storage.edited_interrupts[event.player_index] = nil
    end
    CaravanImpl.select_destination(player, last_opened, player.position)
end

gui_events[defines.events.on_gui_click]["py_caravan_destination_move_up_button"] = function(event)
    local unit_number = event.element.tags.unit_number
    local caravan_data = storage.caravans[unit_number]

    local old_index = event.element.tags.schedule_id
    local new_index = event.control and 1 or old_index - 1

    if old_index == 1 then return end

    caravan_data.schedule[new_index], caravan_data.schedule[old_index] = caravan_data.schedule[old_index], caravan_data.schedule[new_index]

    if caravan_data.schedule_id == -1 then
        CaravanImpl.stop_actions(caravan_data)
    elseif caravan_data.schedule_id == old_index then
        caravan_data.schedule_id = new_index
    elseif caravan_data.schedule_id == new_index then
        caravan_data.schedule_id = old_index
    end

    local player = game.get_player(event.player_index)
    CaravanGuiComponents.update_schedule_pane(player)
end

gui_events[defines.events.on_gui_click]["py_caravan_destination_move_down_button"] = function(event)
    local unit_number = event.element.tags.unit_number
    local caravan_data = storage.caravans[unit_number]

    local old_index = event.element.tags.schedule_id
    local new_index = event.control and #caravan_data.schedule or old_index + 1

    if old_index == #caravan_data.schedule then return end

    caravan_data.schedule[new_index], caravan_data.schedule[old_index] = caravan_data.schedule[old_index], caravan_data.schedule[new_index]

    if caravan_data.schedule_id == -1 then
        CaravanImpl.stop_actions(caravan_data)
    elseif caravan_data.schedule_id == old_index then
        caravan_data.schedule_id = new_index
    elseif caravan_data.schedule_id == new_index then
        caravan_data.schedule_id = old_index
    end

    local player = game.get_player(event.player_index)
    CaravanGuiComponents.update_schedule_pane(player)
end

gui_events[defines.events.on_gui_click]["py_caravan_destination_delete_button"] = function(event)
    local unit_number = event.element.tags.unit_number
    local caravan_data = storage.caravans[unit_number]
    table.remove(caravan_data.schedule, event.element.tags.schedule_id)

    if event.element.tags.schedule_id == caravan_data.schedule_id then
        caravan_data.retry_pathfinder = 1
        caravan_data.schedule_id = -1
    elseif event.element.tags.schedule_id < caravan_data.schedule_id then
        caravan_data.schedule_id = caravan_data.schedule_id - 1
    end
    local player = game.get_player(event.player_index)
    CaravanGuiComponents.update_schedule_pane(player)
end

gui_events[defines.events.on_gui_click]["py_caravan_destination_play_stop_button"] = function(event)
    local player = game.get_player(event.player_index)
    local element = event.element
    local tags = element.tags
    local caravan_data = storage.caravans[tags.unit_number]
    local schedule = caravan_data.schedule[tags.schedule_id]

    if caravan_data.schedule_id == tags.schedule_id then
        CaravanImpl.stop_actions(caravan_data)
    else
        if caravan_data.schedule_id == -1 then
            local interrupt = CaravanImpl.find_interrupt_to_trigger(caravan_data)

            if interrupt then
                local new_schedule = CaravanImpl.remove_temporary_stops(caravan_data)

                caravan_data.schedule = CaravanImpl.insert_temporary_stops_into_schedule(new_schedule, interrupt, tags.schedule_id)
            end
        end
        caravan_data.schedule_id = tags.schedule_id
        CaravanImpl.begin_schedule(caravan_data, caravan_data.schedule_id)
    end

    CaravanGui.update_gui(player)
end

gui_events[defines.events.on_gui_selection_state_changed]["py_caravan_destination_action_drop_down"] = function(event)
    local player = game.get_player(event.player_index)
    local action_id = event.element.selected_index
    local schedule_id = event.element.tags.schedule_id
    local element = event.element

    local unit_number = event.element.tags.unit_number
    local caravan_data = storage.caravans[unit_number]

    local schedule = caravan_data.schedule --[[@cast -?]][schedule_id]
    local actions = schedule.actions

    local valid_actions = table.invert(CaravanUtils.get_valid_actions_for_entity(caravan_data.entity.name, caravan_data.schedule --[[@cast -?]][schedule_id].entity))

    -- off-by-one index is used to show "+ Add action" text
    if element.selected_index == 0 or element.selected_index > #valid_actions then return end

    local type = element.get_item(element.selected_index)[2]
    local localised_name = element.get_item(element.selected_index)
    if type == "at-outpost" then
        localised_name = {"caravan-actions.at-outpost2", {"caravan-gui.not-specified"}}
    elseif type == "not-at-outpost" then
        localised_name = {"caravan-actions.not-at-outpost2", {"caravan-gui.not-specified"}}
    elseif type == "outpost-item-count" then
        localised_name = {"caravan-actions.outpost-item-count2", {"caravan-gui.not-specified"}}
    elseif type == "outpost-fluid-count" then
        localised_name = {"caravan-actions.outpost-fluid-count2", {"caravan-gui.not-specified"}}
    end
    table.insert(caravan_data.schedule --[[@cast -?]][schedule_id].actions, CaravanUtils.ensure_item_count{type = type, localised_name = localised_name})

    CaravanGuiComponents.update_schedule_pane(player)
end

gui_events[defines.events.on_gui_click]["py_outpost_name"] = function(event)
    local player = game.get_player(event.player_index) --[[@as LuaPlayer]]
    local gui = CaravanGui.get_gui(player)
    local element = event.element
    local tags = element.tags
    local schedule = CaravanUtils.get_schedule(element)[tags.schedule_id]

    local is_lmb = event.button ~= defines.mouse_button_type.right
    local is_valid = false

    -- handle refocus and return
    if is_lmb then
        if schedule.entity then
            if schedule.entity.valid then
                is_valid = true
                CaravanGui.refocus(gui, schedule.entity)
                return
            end
        else
            CaravanGui.refocus(gui, schedule.position)
            return
        end
    end
    -- if temporary we don't want to allow reassign
    if schedule.temporary then return end
    -- if we haven't returned before here, we're reassigning a destination
    -- see caveat under py_caravan_destination_add_button click event (~L15 in this file)
    local interrupt_gui = player.gui.screen.edit_interrupt_gui
    if interrupt_gui then
        interrupt_gui.destroy()
        storage.edited_interrupts[event.player_index] = nil
    end

    local last_opened = {
        caravan = gui.tags.unit_number,
        schedule_id = element.tags.schedule_id,
    }
    CaravanImpl.select_destination(player, last_opened, is_valid and schedule.entity or schedule.position)
end

gui_events[defines.events.on_gui_click]["py_edit_interrupt_target_name"] = function(event)
    local player = game.get_player(event.player_index)
    local gui = CaravanGui.get_gui(player)
    local element = event.element
    local tags = element.tags
    local schedule = storage.edited_interrupts[event.player_index].schedule[tags.schedule_id]

    local is_lmb = event.button ~= defines.mouse_button_type.right
    local is_valid = false

    -- handle refocus and return
    if is_lmb then
        if schedule.entity then
            if schedule.entity.valid then
                is_valid = true
                CaravanGui.refocus(gui, schedule.entity)
                return
            end
        else
            CaravanGui.refocus(gui, schedule.position)
            return
        end
    end

    -- else reassign
    local last_opened = {
        caravan = gui.tags.unit_number,
        schedule_id = element.tags.schedule_id,
    }
    CaravanImpl.select_destination(player, last_opened, is_valid and schedule.entity or schedule.position)
end
