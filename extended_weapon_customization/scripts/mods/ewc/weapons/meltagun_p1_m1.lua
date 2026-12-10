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
local _item_ranged = _item.."/ranged"

return {
    attachments = {
        emblem_left = emblem_left,
        emblem_right = emblem_right,
        trinket_hook = trinket_hooks,
        connector = {
            melta_gun_connector_01 = {
                replacement_path = _item_ranged.."/connectors/melta_gun_connector_01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.05, -1.5, .15},
            },
            melta_gun_connector_02 = {
                replacement_path = _item_ranged.."/connectors/melta_gun_connector_02",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.05, -1.5, .15},
            },
            melta_gun_connector_ml01 = {
                replacement_path = _item_ranged.."/connectors/melta_gun_connector_ml01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.05, -1.5, .15},
            },
        },
        receiver = {
            melta_gun_receiver_01 = {
                replacement_path = _item_ranged.."/recievers/melta_gun_receiver_01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -1.75, .25},
            },
            melta_gun_receiver_02 = {
                replacement_path = _item_ranged.."/recievers/melta_gun_receiver_02",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -1.75, .25},
            },
            melta_gun_receiver_ml01 = {
                replacement_path = _item_ranged.."/recievers/melta_gun_receiver_ml01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -1.75, .25},
            },
        },
        grip = {
            melta_gun_grip_01 = {
                replacement_path = _item_ranged.."/grips/melta_gun_grip_01",
                icon_render_unit_rotation_offset = {90, -10, 30},
                icon_render_camera_position_offset = {.15, -2, .2},
            },
            melta_gun_grip_02 = {
                replacement_path = _item_ranged.."/grips/melta_gun_grip_02",
                icon_render_unit_rotation_offset = {90, -10, 30},
                icon_render_camera_position_offset = {.15, -2, .2},
            },
            melta_gun_grip_ml01 = {
                replacement_path = _item_ranged.."/grips/melta_gun_grip_ml01",
                icon_render_unit_rotation_offset = {90, -10, 30},
                icon_render_camera_position_offset = {.15, -2, .2},
            },
        },
        barrel = {
            melta_gun_barrel_01 = {
                replacement_path = _item_ranged.."/barrels/melta_gun_barrel_01",
                icon_render_unit_rotation_offset = {90, -20, 90 - 30},
                icon_render_camera_position_offset = {-.25, -2.5, 0},
            },
            melta_gun_barrel_02 = {
                replacement_path = _item_ranged.."/barrels/melta_gun_barrel_02",
                icon_render_unit_rotation_offset = {90, -20, 90 - 30},
                icon_render_camera_position_offset = {-.25, -2.5, 0},
            },
            melta_gun_barrel_ml01 = {
                replacement_path = _item_ranged.."/barrels/melta_gun_barrel_ml01",
                icon_render_unit_rotation_offset = {90, -20, 90 - 30},
                icon_render_camera_position_offset = {-.25, -2.5, 0},
            },
        },
        magazine = {
            melta_gun_magazine_01 = {
                replacement_path = _item_ranged.."/magazines/melta_gun_magazine_01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -1.75, .25},
            },
            melta_gun_magazine_ml01 = {
                replacement_path = _item_ranged.."/magazines/melta_gun_magazine_ml01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -1.75, .25},
            },
        }
    },
    fixes = {
        {attachment_slot = "grip",
            requirements = {
                grip = {
                    has = "melta_gun_grip_01"
                }
            },
            fix = {
                offset = {
                    position = vector3_box(0, 0.07, 0.033)
                }
            },
        },
    }
}
