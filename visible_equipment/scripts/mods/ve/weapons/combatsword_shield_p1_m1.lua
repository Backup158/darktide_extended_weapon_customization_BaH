local mod = get_mod("visible_equipment")

-- ##### ┌─┐┌─┐┬─┐┌─┐┌─┐┬─┐┌┬┐┌─┐┌┐┌┌─┐┌─┐ ############################################################################
-- ##### ├─┘├┤ ├┬┘├┤ │ │├┬┘│││├─┤││││  ├┤  ############################################################################
-- ##### ┴  └─┘┴└─└  └─┘┴└─┴ ┴┴ ┴┘└┘└─┘└─┘ ############################################################################
-- #region Performance
    local table = table
    local vector3 = Vector3
    local vector3_box = Vector3Box
    local vector3_zero = vector3.zero
    local table_merge_recursive_n = table.merge_recursive_n
--#endregion

-- ##### ┌┬┐┌─┐┌┬┐┌─┐ #################################################################################################
-- #####  ││├─┤ │ ├─┤ #################################################################################################
-- ##### ─┴┘┴ ┴ ┴ ┴ ┴ #################################################################################################

-- local medium_melee_offset = mod:io_dofile("visible_equipment/scripts/mods/ve/templates/offsets/medium_melee")
local medium_melee_animation = mod:io_dofile("visible_equipment/scripts/mods/ve/templates/animations/medium_melee")

-- local shield_a_offset = mod:io_dofile("visible_equipment/scripts/mods/ve/templates/offsets/shield_a")
local shield_animation = mod:io_dofile("visible_equipment/scripts/mods/ve/templates/animations/shield")

-- local offsets = table_merge_recursive_n(nil, medium_melee_offset, shield_a_offset)
local animations = table_merge_recursive_n(nil, medium_melee_animation, shield_animation)

local offsets = {

	default = {
		right = {
			node = "j_hips",
			position = vector3_box(-.2, 0, 0.1),
			rotation = vector3_box(-40, 190, 0),
			center_mass = vector3_box(0, 0, -.15),
		},
		left = {
			node = "j_spine2",
			position = vector3_box(.2, .175, -.125),
			rotation = vector3_box(0, 90, 90),
		},			
	},
	hip_back = {
		right = {
			node = "j_hips",
			position = vector3_box(-.004, -0.15, 0.15),
			rotation = vector3_box(0, -120, 90),
			center_mass = vector3_box(0, 0, -.25),
		},
		left = {
			node = "j_spine2",
			position = vector3_box(.2, .175, -.125),
			rotation = vector3_box(0, 90, 90),
		},
	},
	hip_front = {
		right = {
			node = "j_hips",
			position = vector3_box(-.004, 0.185, 0.1),
			rotation = vector3_box(0, -140, 90),
			center_mass = vector3_box(0, 0, -.25),
		},
		left = {
			node = "j_spine2",
			position = vector3_box(.2, .175, -.125),
			rotation = vector3_box(0, 90, 90),
		},
	},
	hip_left = {
		right = {
			node = "j_spine2",
			position = vector3_box(0.15, 0.2, 0.12),
			rotation = vector3_box(10, -90, -90),
			center_mass = vector3_box(0, 0, -.15),
		},
		left = {
			node = "j_spine2",
			position = vector3_box(.2, .175, -.125),
			rotation = vector3_box(0, 90, 90),
		},
	},
	hip_right = {
		right = {
			node = "j_hips",
			position = vector3_box(.2, 0, 0.1),
			rotation = vector3_box(-40, 170, 30),
			center_mass = vector3_box(0, 0, -.15),
		},
		left = {
			node = "j_spine2",
			position = vector3_box(.2, .175, -.125),
			rotation = vector3_box(0, 90, 90),
		},
	},
	backpack = {
		right = {
			node = "j_spine2",
			position = vector3_box(.18, .24, .23),
			rotation = vector3_box(0, -90, -120),
			center_mass = vector3_box(0, 0, -.15),
			-- node = "j_hips",
			-- position = vector3_box(-.2, 0, 0.1),
			-- rotation = vector3_box(-40, 190, 0),
			-- center_mass = vector3_box(0, 0, -.15),
		},
		left = {
			node = "j_spine2",
			position = vector3_box(.2, .35, -.125),
			rotation = vector3_box(0, 90, 90),
		},
	},
}
return {
    offsets = offsets,
    animations = animations,
    sounds = {
        crouching = {
            "sfx_grab_weapon",
            "sfx_foley_equip",
        },
        default = {
            -- "sfx_equip",
            "sfx_weapon_foley_left_hand_01",
            "sfx_weapon_foley_left_hand_02",
            -- "sfx_swing",
        },
        accent = {
            "sfx_equip_02",
            "sfx_magazine_eject",
            "sfx_swing_heavy",
        },
    },
}