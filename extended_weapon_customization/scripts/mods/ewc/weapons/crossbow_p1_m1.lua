local mod = get_mod("extended_weapon_customization")

-- ##### ┬─┐┌─┐┌─┐ ┬ ┬┬┬─┐┌─┐ #########################################################################################
-- ##### ├┬┘├┤ │─┼┐│ ││├┬┘├┤  #########################################################################################
-- ##### ┴└─└─┘└─┘└└─┘┴┴└─└─┘ #########################################################################################

local trinket_hooks = mod:io_dofile("extended_weapon_customization/scripts/mods/ewc/attachments/trinket_hook")
local emblem_right = mod:io_dofile("extended_weapon_customization/scripts/mods/ewc/attachments/emblem_right")
local emblem_left = mod:io_dofile("extended_weapon_customization/scripts/mods/ewc/attachments/emblem_left")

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
local _item_ranged = _item.."/ranged"

return {
    attachments = {
        emblem_left = emblem_left,
        emblem_right = emblem_right,
        trinket_hook = trinket_hooks,
        grip = {
            crossbow_grip_01 = {
                replacement_path = _item_ranged.."/grips/crossbow_grip_01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {.075, -1, .05},
            },
            crossbow_grip_deluxe01 = {
                replacement_path = _item_ranged.."/grips/crossbow_grip_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {.075, -1, .05},
            },
            crossbow_grip_ml01 = {
                replacement_path = _item_ranged.."/grips/crossbow_grip_ml01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {.075, -1, .05},
            },
        },
        receiver = {
            crossbow_receiver_01 = {
                replacement_path = _item_ranged.."/recievers/crossbow_receiver_01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.11, -1.75, .25},
            },
            crossbow_receiver_deluxe01 = {
                replacement_path = _item_ranged.."/recievers/crossbow_receiver_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.11, -1.75, .25},
            },
            crossbow_receiver_ml01 = {
                replacement_path = _item_ranged.."/recievers/crossbow_receiver_ml01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.11, -1.75, .25},
            },
        },
        magazine = {
            crossbow_magazine_01 = {
                replacement_path = _item_ranged.."/magazines/crossbow_magazine_01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.125, -.75, 0},
            },
            crossbow_magazine_deluxe01 = {
                replacement_path = _item_ranged.."/magazines/crossbow_magazine_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.125, -.75, 0},
            },
            crossbow_magazine_ml01 = {
                replacement_path = _item_ranged.."/magazines/crossbow_magazine_ml01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.125, -.75, 0},
            },
        },
        barrel = {
            crossbow_barrel_01 = {
                replacement_path = _item_ranged.."/barrels/crossbow_barrel_01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.08, -.5, .15},
            },
            crossbow_barrel_deluxe01 = {
                replacement_path = _item_ranged.."/barrels/crossbow_barrel_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.08, -.5, .15},
            },
            crossbow_barrel_ml01 = {
                replacement_path = _item_ranged.."/barrels/crossbow_barrel_ml01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.08, -.5, .15},
            },
        },
        underbarrel = {
            crossbow_underbarrel_01 = {
                replacement_path = _item_ranged.."/underbarrels/crossbow_underbarrel_01",
                icon_render_unit_rotation_offset = {90, 0, -95},
                icon_render_camera_position_offset = {.035, -.1, .175},
            },
            crossbow_underbarrel_deluxe01 = {
                replacement_path = _item_ranged.."/underbarrels/crossbow_underbarrel_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, -95},
                icon_render_camera_position_offset = {.035, -.1, .175},
            },
            crossbow_underbarrel_ml01 = {
                replacement_path = _item_ranged.."/underbarrels/crossbow_underbarrel_ml01",
                icon_render_unit_rotation_offset = {90, 0, -95},
                icon_render_camera_position_offset = {.035, -.1, .175},
            },
        },
        chain = {
            crossbow_p1_m1_chain = {
                replacement_path = _item_ranged.."/chains/crossbow_p1_m1_chain",
                icon_render_unit_rotation_offset = {90, 0, -95},
                icon_render_camera_position_offset = {.035, -.1, .175},
            },
            crossbow_p1_m1_chain_deluxe = {
                replacement_path = _item_ranged.."/chains/crossbow_p1_m1_chain_deluxe",
                icon_render_unit_rotation_offset = {90, 0, -95},
                icon_render_camera_position_offset = {.035, -.1, .175},
            },
        }
    },
}
