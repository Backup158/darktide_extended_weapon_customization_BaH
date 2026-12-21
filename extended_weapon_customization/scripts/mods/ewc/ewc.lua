local mod = get_mod("extended_weapon_customization"); if not mod then return end

-- ##### ┬─┐┌─┐┌─┐ ┬ ┬┬┬─┐┌─┐ #########################################################################################
-- ##### ├┬┘├┤ │─┼┐│ ││├┬┘├┤  #########################################################################################
-- ##### ┴└─└─┘└─┘└└─┘┴┴└─└─┘ #########################################################################################

local TextUtilities = mod:original_require("scripts/utilities/ui/text")

-- ##### ┌─┐┌─┐┬─┐┌─┐┌─┐┬─┐┌┬┐┌─┐┌┐┌┌─┐┌─┐ ############################################################################
-- ##### ├─┘├┤ ├┬┘├┤ │ │├┬┘│││├─┤││││  ├┤  ############################################################################
-- ##### ┴  └─┘┴└─└  └─┘┴└─┴ ┴┴ ┴┘└┘└─┘└─┘ ############################################################################
-- #region Performance
local table = table
local Color = Color
local get_mod = get_mod
local managers = Managers
local table_clear = table.clear
local table_clone = table.clone
local table_clone_instance = table.clone_instance
local table_create_copy_instance = table.create_copy_instance
-- @Backup158: Just for the randomization hooks thing. Remove if that's removed.
local CLASS = CLASS
--#endregion

-- ##### ┌┬┐┌─┐┌┬┐┌─┐ #################################################################################################
-- #####  ││├─┤ │ ├─┤ #################################################################################################
-- ##### ─┴┘┴ ┴ ┴ ┴ ┴ #################################################################################################

local REFERENCE = "extended_weapon_customization"
local base_path = "extended_weapon_customization/scripts/mods/ewc/"
local extensions_path = base_path .. "extensions/"
local utilities_path = base_path .. "utilities/"
local patches_path = base_path .. "patches/"

mod:persistent_table(REFERENCE, {
    items_originating_from_customization_menu = {},
    gear_files = mod:get("gear_files") or {},
    debug_sight = { 0, 0, 0, 0, 0, 0 },
    exclude_from_vfx_spawner = {},
    gear_material_overrides = {},
    attachment_data_origin = {},
    attachment_slot_origin = {},
    gear_id_to_offer_id = {},
    game_initialized = false,
    resource_packages = {},
    loading_packages = {},
    kitbash_entries = {},
    weapon_packages = {},
    loaded_packages = {},
    loaded_plugins = {},
    gear_id_relays = {},
    gear_settings = {},
    spawned_units = {},
    cached_items = {},
    husk_items = {},
    items = {},
})

mod:io_dofile(extensions_path .. "common")

-- ##### ┌─┐┬ ┬┌┐┌┌─┐┌┬┐┬┌─┐┌┐┌┌─┐ ####################################################################################
-- ##### ├┤ │ │││││   │ ││ ││││└─┐ ####################################################################################
-- ##### └  └─┘┘└┘└─┘ ┴ ┴└─┘┘└┘└─┘ ####################################################################################

mod.pt = function(self)
    return self:persistent_table(REFERENCE)
end

local pt = mod:pt()

--[[
mod.check_visual_loadout_customization_community_patch = function(self)
    local vlcp = get_mod("visual_loadout_customization_community_patch")
    self.vlcp_missing = not vlcp
    if self.vlcp_missing then
        self:echo(TextUtilities.apply_color_to_text(
            "Extended Weapon Customization:\nDependency Visual Loadout Customization Community Patch is missing!",
            Color.ui_red_light(255, true)))
    end
end
]]
mod.check_visual_loadout_customization_community_patch = function(self)
    local vlcp = get_mod("visual_loadout_customization_community_patch")
    self.vlcp_missing = not vlcp
    if not self.vlcp_missing then
        self:echo(TextUtilities.apply_color_to_text(
            "Extended Weapon Customization:\nOld dependency Visual Loadout Customization Community Patch is installed! This version has integrated it, so it should currently not be loaded separately!",
            Color.ui_red_light(255, true)))
    end
end

mod.master_item_community_patch = function(self)
    local micp = get_mod("master_item_community_patch")
    self.micp_missing = not micp
    if self.micp_missing then
        self:echo(TextUtilities.apply_color_to_text(
            "Extended Weapon Customization:\nDependency Master Item Community Patch is missing!",
            Color.ui_red_light(255, true)))
    end
end

mod.init = function(self)
    -- Clear mod items
    self:clear_mod_items()
    self:clear_all_alternate_fire_overrides()
    -- Load plugins
    self.loaded_plugins = self:load_plugins()
    -- If game already initialized ( mod reload )
    if pt.game_initialized then
        self:try_kitbash_load()
        self:find_missing_entries()
    end
    -- Load packages
    self:load_packages()

    -- @GeoffFromAccounting: Disable randomisation options on startup
    if mod:get("mod_option_randomize_players") then
        mod:set("mod_option_randomize_players", false, true)
    end
    
    if mod:get("mod_option_randomize_store") then
       mod:set("mod_option_randomize_store", false, true)
    end

    if mod:get("mod_option_randomize_reward") then
        mod:set("mod_option_randomize_reward", false, true)
    end
end

mod._on_all_mods_loaded = function(self)
    -- Init
    self:init()
    -- Trigger reload
    managers.event:trigger("ewc_reloaded")

    -- @Backup158: VLCCP inverse check. Remove if restoring.
    mod:check_visual_loadout_customization_community_patch()
end

mod._on_setting_changed = function(self, setting_id)
    -- Trigger settings changed event
    managers.event:trigger("ewc_settings_changed")

    -- @GeoffFromAccounting: Disable randomisation options even harder
    if mod:get("mod_option_randomize_players") then
        mod:set("mod_option_randomize_players", false)
    end
    
    if mod:get("mod_option_randomize_store") then
       mod:set("mod_option_randomize_store", false)
    end

    if mod:get("mod_option_randomize_reward") then
        mod:set("mod_option_randomize_reward", false)
    end

    -- @Backup158: hooks for randomization
    --  patches/player_husk_visual_loadout_extension.lua
    --  patches/player_husk_first_person_extension.lua
    --  patches/mission_intro_view.lua
    --  patches/lobby_view.lua
    if setting_id == "mod_option_randomize_players" and mod:get("mod_option_randomize_players") then
        mod:hook_enable(CLASS.PlayerHuskVisualLoadoutExtension, "init")
        mod:hook_enable(CLASS.PlayerHuskVisualLoadoutExtension, "_equip_item_to_slot")
        mod:hook_enable(CLASS.PlayerHuskVisualLoadoutExtension, "wield_slot")
        mod:hook_enable(CLASS.PlayerHuskVisualLoadoutExtension, "update")
        mod:hook_enable(CLASS.PlayerHuskVisualLoadoutExtension, "destroy")
        mod:hook_enable(CLASS.PlayerHuskVisualLoadoutExtension, "rpc_player_equip_item_from_profile_to_slot")
        mod:hook_enable(CLASS.PlayerHuskVisualLoadoutExtension, "resolve_gear_sound")
        mod:hook_enable(CLASS.PlayerHuskFirstPersonExtension, "update_unit_position_and_rotation")
        mod:hook_enable(CLASS.MissionIntroView, "_assign_player_to_slot")
        mod:hook_enable(CLASS.LobbyView, "_assign_player_to_slot")
    elseif setting_id == "mod_option_randomize_players" then
        mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "init")
        mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "_equip_item_to_slot")
        mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "wield_slot")
        mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "update")
        mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "destroy")
        mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "rpc_player_equip_item_from_profile_to_slot")
        mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "resolve_gear_sound")
        mod:hook_disable(CLASS.PlayerHuskFirstPersonExtension, "update_unit_position_and_rotation")
        mod:hook_disable(CLASS.MissionIntroView, "_assign_player_to_slot")
        mod:hook_disable(CLASS.LobbyView, "_assign_player_to_slot")
    end
end

mod._clear_chat = function(self)
    -- Trigger clear notifications
    managers.event:trigger("event_clear_notifications")
end

mod._on_game_state_changed = function(self, status, state_name)
    -- Set game initialized
    if state_name == "StateTitle" and status == "exit" then
        pt.game_initialized = true
    end
    -- Clear data
    table_clear(pt.exclude_from_vfx_spawner)
    table_clear(pt.items_originating_from_customization_menu)
end

mod._on_unload = function(self, exit_game)
    -- -- Release packages
    -- if exit_game then
    --     self:release_packages()
    -- end
end

mod._update = function(self, dt)
    -- Update cutscene
    self:update_cutscene()
end

-- ##### ┌─┐┬  ┬┌─┐┌┐┌┌┬┐┌─┐ ##########################################################################################
-- ##### ├┤ └┐┌┘├┤ │││ │ └─┐ ##########################################################################################
-- ##### └─┘ └┘ └─┘┘└┘ ┴ └─┘ ##########################################################################################

mod.update = function(dt) mod:_update(dt) end
mod.on_all_mods_loaded = function() mod:_on_all_mods_loaded() end
mod.on_setting_changed = function(setting_id) mod:_on_setting_changed(setting_id) end
mod.on_unload = function(exit_game) mod:_on_unload(exit_game) end
mod.clear_chat = function() mod:_clear_chat() end
mod.on_game_state_changed = function(status, state_name) mod:_on_game_state_changed(status, state_name) end

-- ##### ┬ ┬┌┬┐┬┬  ┬┌┬┐┬┌─┐┌─┐ ########################################################################################
-- ##### │ │ │ ││  │ │ │├┤ └─┐ ########################################################################################
-- ##### └─┘ ┴ ┴┴─┘┴ ┴ ┴└─┘└─┘ ########################################################################################

-- Load utilities
mod:io_dofile(utilities_path .. "gear_settings")
mod:io_dofile(utilities_path .. "damage_types")
mod:io_dofile(utilities_path .. "packages")
mod:io_dofile(utilities_path .. "plugins")
mod:io_dofile(utilities_path .. "kitbash")
mod:io_dofile(utilities_path .. "cache")
mod:io_dofile(utilities_path .. "items")
mod:io_dofile(utilities_path .. "fixes")
mod:io_dofile(utilities_path .. "debug")
mod:io_dofile(utilities_path .. "game")
-- Load save lua
mod.save_lua = mod:io_dofile(utilities_path .. "save")
-- Load settings
mod.settings = mod:io_dofile(utilities_path .. "settings")
-- Clone settings of main mod as a plugin
pt.extended_weapon_customization_plugin = table_clone_instance(mod.settings)
-- Update flashlight templates
mod:update_flashlight_templates(mod.settings.flashlight_templates)

-- ##### ┌─┐┌─┐┌┬┐┌─┐┬ ┬┌─┐┌─┐ ########################################################################################
-- ##### ├─┘├─┤ │ │  ├─┤├┤ └─┐ ########################################################################################
-- ##### ┴  ┴ ┴ ┴ └─┘┴ ┴└─┘└─┘ ########################################################################################
-- @Backup158: Disabling hooks for randomization.
--  This must happen BEFORE the hooks are actually registered
--  Since these hooks will always be delayed, they both enter the "hook stack" (I don't know if that's the proper term)
--    Doing it this way means: (head) hook_disable --> (head) hook, hook_disable --(can hook now, pop head, which is hook)--> (head) hook_disable --> empty stack
--  Putting the disable after the hook creates the opposite situation, where the hook_disable gets popped first
--  That makes it try to toggle a hook that does not yet exist, showing a warning and not disabling the hook at all
if not mod:get("mod_option_randomize_players") then
    mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "init")
    mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "_equip_item_to_slot")
    mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "wield_slot")
    mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "update")
    mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "destroy")
    mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "rpc_player_equip_item_from_profile_to_slot")
    mod:hook_disable(CLASS.PlayerHuskVisualLoadoutExtension, "resolve_gear_sound")
    mod:hook_disable(CLASS.PlayerHuskFirstPersonExtension, "update_unit_position_and_rotation")
    mod:hook_disable(CLASS.MissionIntroView, "_assign_player_to_slot")
    mod:hook_disable(CLASS.LobbyView, "_assign_player_to_slot")
end

-- Load patches
mod:io_dofile(patches_path .. "inventory_weapon_cosmetics_view_definitions")
mod:io_dofile(patches_path .. "player_unit_visual_loadout_extension")
mod:io_dofile(patches_path .. "player_husk_visual_loadout_extension")
mod:io_dofile(patches_path .. "ui_character_profile_package_loader")
mod:io_dofile(patches_path .. "player_unit_first_person_extension")
mod:io_dofile(patches_path .. "player_husk_first_person_extension")
mod:io_dofile(patches_path .. "view_element_tab_menu_definitions")
mod:io_dofile(patches_path .. "inventory_weapon_cosmetics_view")
mod:io_dofile(patches_path .. "visual_loadout_customization")
mod:io_dofile(patches_path .. "inventory_weapon_marks_view")
mod:io_dofile(patches_path .. "mispredict_package_handler")
mod:io_dofile(patches_path .. "player_unit_fx_extension")
mod:io_dofile(patches_path .. "view_element_tab_menu")
mod:io_dofile(patches_path .. "hud_element_crosshair")
mod:io_dofile(patches_path .. "interactee_extension")
mod:io_dofile(patches_path .. "equipment_component")
mod:io_dofile(patches_path .. "item_icon_loader_ui")
mod:io_dofile(patches_path .. "item_pass_templates")
mod:io_dofile(patches_path .. "ui_profile_spawner")
mod:io_dofile(patches_path .. "mission_intro_view")
mod:io_dofile(patches_path .. "view_element_grid")
mod:io_dofile(patches_path .. "ui_weapon_spawner")
mod:io_dofile(patches_path .. "end_player_view")
mod:io_dofile(patches_path .. "package_manager")
mod:io_dofile(patches_path .. "weapon_icon_ui")
mod:io_dofile(patches_path .. "alternate_fire")
mod:io_dofile(patches_path .. "camera_manager")
mod:io_dofile(patches_path .. "minion_gibbing")
mod:io_dofile(patches_path .. "crafting_view")
mod:io_dofile(patches_path .. "input_service")
mod:io_dofile(patches_path .. "store_service")
mod:io_dofile(patches_path .. "gear_service")
mod:io_dofile(patches_path .. "action_sweep")
mod:io_dofile(patches_path .. "action_shoot")
mod:io_dofile(patches_path .. "item_package")
mod:io_dofile(patches_path .. "master_items")
mod:io_dofile(patches_path .. "flashlight")
mod:io_dofile(patches_path .. "lobby_view")

-- ##### ┌─┐─┐ ┬┌┬┐┌─┐┌┐┌┌─┐┬┌─┐┌┐┌┌─┐ ################################################################################
-- ##### ├┤ ┌┴┬┘ │ ├┤ │││└─┐││ ││││└─┐ ################################################################################
-- ##### └─┘┴ └─ ┴ └─┘┘└┘└─┘┴└─┘┘└┘└─┘ ################################################################################

-- Load extensions
mod:io_dofile(extensions_path .. "attachment_callback_extension")
mod:io_dofile(extensions_path .. "damage_type_extension")
mod:io_dofile(extensions_path .. "flashlight_extension")
mod:io_dofile(extensions_path .. "shield_extension")
mod:io_dofile(extensions_path .. "sight_extension")
mod:io_dofile(extensions_path .. "sway_extension")
