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
local _item_empty_trinket = _item.."/trinkets/unused_trinket"

return {
    attachments = {
        emblem_left = emblem_left,
        emblem_right = emblem_right,
        trinket_hook = trinket_hooks,
        grip = {
            flamer_pistol_grip_01 = {
                replacement_path = _item_ranged.."/grips/flamer_pistol_grip_01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {.075, -1, .05},
            },
            flamer_pistol_grip_deluxe01 = {
                replacement_path = _item_ranged.."/grips/flamer_pistol_grip_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {.075, -1, .05},
            },
            flamer_pistol_grip_ml01 = {
                replacement_path = _item_ranged.."/grips/flamer_pistol_grip_ml01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {.075, -1, .05},
            },
        },
        receiver = {
            flamer_pistol_receiver_01 = {
                replacement_path = _item_ranged.."/recievers/flamer_pistol_receiver_01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -2.75, .25},
            },
            flamer_pistol_receiver_deluxe01 = {
                replacement_path = _item_ranged.."/recievers/flamer_pistol_receiver_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -2.75, .25},
            },
            flamer_pistol_receiver_ml01 = {
                replacement_path = _item_ranged.."/recievers/flamer_pistol_receiver_ml01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.15, -2.75, .25},
            },
        },
        magazine = {
            flamer_pistol_magazine_01 = {
                replacement_path = _item_ranged.."/magazines/flamer_pistol_magazine_01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.1, -1.5, -.05},
            },
            flamer_pistol_magazine_deluxe01 = {
                replacement_path = _item_ranged.."/magazines/flamer_pistol_magazine_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.1, -1.5, -.05},
            },
            flamer_pistol_magazine_ml01 = {
                replacement_path = _item_ranged.."/magazines/flamer_pistol_magazine_ml01",
                icon_render_unit_rotation_offset = {90, 0, 30},
                icon_render_camera_position_offset = {-.1, -1.5, -.05},
            },
        },
        barrel = {
            flamer_pistol_barrel_01 = {
                replacement_path = _item_ranged.."/barrels/flamer_pistol_barrel_01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.25, -2.5, .175},
            },
            flamer_pistol_barrel_deluxe01 = {
                replacement_path = _item_ranged.."/barrels/flamer_pistol_barrel_deluxe01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.25, -2.5, .175},
            },
            flamer_pistol_barrel_ml01 = {
                replacement_path = _item_ranged.."/barrels/flamer_pistol_barrel_ml01",
                icon_render_unit_rotation_offset = {90, 0, 45},
                icon_render_camera_position_offset = {-.25, -2.5, .175},
            },
        },
    },
    -- By default, the Hand Flamer won't parent the emblems to anything. For some reason.
    attachment_slots = {
        emblem_left = {
            parent_slot = "receiver",
            default_path = _item_empty_trinket,
            fix = {
                offset = {
                    position = vector3_box(0, 0, 0),
                    rotation = vector3_box(0, 0, 0),
                    scale = vector3_box(1, 1, 1),
                    node = "ap_emblem_left",
                },
            },
        },
        emblem_right = {
            parent_slot = "receiver",
            default_path = _item_empty_trinket,
            fix = {
                offset = {
                    position = vector3_box(0, 0, 0),
                    rotation = vector3_box(0, 0, 0),
                    scale = vector3_box(1, 1, 1),
                    node = "ap_emblem_right",
                },
            },
        },
    },
    fixes = {
        -- The deluxe receiver has baked AO for the emblem shadows. Automatically equip that to cover it up.
        {attachment_slot = "emblem_right",
            requirements = {
                receiver = {
                    has = "flamer_pistol_receiver_deluxe01"
                }
            },
            fix = {
                attach  = {
                    emblem_right = "flamer_pistol_emblem_deluxe01",
                },
            },
        },
    }
}
