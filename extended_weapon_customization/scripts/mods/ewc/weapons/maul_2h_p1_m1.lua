local mod = get_mod("extended_weapon_customization")

-- ##### ┬─┐┌─┐┌─┐ ┬ ┬┬┬─┐┌─┐ #########################################################################################
-- ##### ├┬┘├┤ │─┼┐│ ││├┬┘├┤  #########################################################################################
-- ##### ┴└─└─┘└─┘└└─┘┴┴└─└─┘ #########################################################################################

local trinket_hooks = mod:io_dofile("extended_weapon_customization/scripts/mods/ewc/attachments/trinket_hook")
local emblem_left = mod:io_dofile("extended_weapon_customization/scripts/mods/ewc/attachments/emblem_left")
local emblem_right = mod:io_dofile("extended_weapon_customization/scripts/mods/ewc/attachments/emblem_right")

-- ##### ┌─┐┌─┐┬─┐┌─┐┌─┐┬─┐┌┬┐┌─┐┌┐┌┌─┐┌─┐ ############################################################################
-- ##### ├─┘├┤ ├┬┘├┤ │ │├┬┘│││├─┤││││  ├┤  ############################################################################
-- ##### ┴  └─┘┴└─└  └─┘┴└─┴ ┴┴ ┴┘└┘└─┘└─┘ ############################################################################
-- #region Performance
    local table = table
    local vector3 = Vector3
    local vector3_box = Vector3Box
    local vector3_zero = vector3.zero
    local table_merge_recursive = table.merge_recursive
--#endregion

-- ##### ┌┬┐┌─┐┌┬┐┌─┐ #################################################################################################
-- #####  ││├─┤ │ ├─┤ #################################################################################################
-- ##### ─┴┘┴ ┴ ┴ ┴ ┴ #################################################################################################

local _item = "content/items/weapons/player"
local _minion = "content/items/weapons/minions"
local _item_melee = _item.."/melee"
local _item_ranged = _item.."/ranged"
local _item_empty_trinket = _item.."/trinkets/unused_trinket"

return {
    attachments = {
        emblem_left = emblem_left,
        emblem_right = emblem_right,
        trinket_hook = trinket_hooks,
        shaft = {
            ["2h_maul_shaft_01"] = {
                replacement_path = _item_ranged.."/shafts/2h_maul_shaft_01",
                icon_render_unit_rotation_offset = {90, -30, 0},
                icon_render_camera_position_offset = {.025, -2.25, .4},
            },
            ["2h_maul_shaft_ml01"] = {
                replacement_path = _item_ranged.."/shafts/2h_maul_shaft_ml01",
                icon_render_unit_rotation_offset = {90, -30, 0},
                icon_render_camera_position_offset = {.025, -2.25, .4},
            },
            ["2h_maul_shaft_deluxe01"] = {
                replacement_path = _item_ranged.."/shafts/2h_maul_shaft_deluxe01",
                icon_render_unit_rotation_offset = {90, -30, 0},
                icon_render_camera_position_offset = {.025, -2.25, .4},
            },
        },
        head = {
            ["2h_maul_head_01"] = {
                replacement_path = _item_melee.."/heads/2h_maul_head_01",
                icon_render_unit_rotation_offset = {90, 30, 0},
                icon_render_camera_position_offset = {-.025, -2.25, .3},
            },
            ["2h_maul_head_ml01"] = {
                replacement_path = _item_melee.."/heads/2h_maul_head_ml01",
                icon_render_unit_rotation_offset = {90, 30, 0},
                icon_render_camera_position_offset = {-.025, -2.25, .3},
            },
            ["2h_maul_head_deluxe01"] = {
                replacement_path = _item_melee.."/heads/2h_maul_head_deluxe01",
                icon_render_unit_rotation_offset = {90, 30, 0},
                icon_render_camera_position_offset = {-.025, -2.25, .3},
            },
        },
        connector = {
            ["2h_maul_connector_01"] = {
                replacement_path = _item_melee.."/connectors/2h_maul_connector_01",
                icon_render_unit_rotation_offset = {90, 45, 0},
                icon_render_camera_position_offset = {-.025, -1.25, .275},
            },
            ["2h_maul_connector_deluxe01"] = {
                replacement_path = _item_melee.."/connectors/2h_maul_connector_deluxe01",
                icon_render_unit_rotation_offset = {90, 45, 0},
                icon_render_camera_position_offset = {-.025, -1.25, .275},
            },
            ["2h_maul_connector_ml01"] = {
                replacement_path = _item_melee.."/connectors/2h_maul_connector_ml01",
                icon_render_unit_rotation_offset = {90, 45, 0},
                icon_render_camera_position_offset = {-.025, -1.25, .275},
            },
        },
        pommel = {
            ["2h_maul_pommel_01"] = {
                replacement_path = _item_melee.."/pommels/2h_maul_pommel_01",
                icon_render_unit_rotation_offset = {90, 45, 0},
                icon_render_camera_position_offset = {0, -.5, .1},
            },
            ["2h_maul_pommel_deluxe01"] = {
                replacement_path = _item_melee.."/pommels/2h_maul_pommel_deluxe01",
                icon_render_unit_rotation_offset = {90, 45, 0},
                icon_render_camera_position_offset = {0, -.5, .1},
            },
            ["2h_maul_pommel_ml01"] = {
                replacement_path = _item_melee.."/pommels/2h_maul_pommel_ml01",
                icon_render_unit_rotation_offset = {90, 45, 0},
                icon_render_camera_position_offset = {0, -.5, .1},
            },
        }
    },
}
