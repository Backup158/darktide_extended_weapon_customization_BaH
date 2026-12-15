local mod = get_mod("visible_equipment")

-- ##### ┌─┐┌─┐┬─┐┌─┐┌─┐┬─┐┌┬┐┌─┐┌┐┌┌─┐┌─┐ ############################################################################
-- ##### ├─┘├┤ ├┬┘├┤ │ │├┬┘│││├─┤││││  ├┤  ############################################################################
-- ##### ┴  └─┘┴└─└  └─┘┴└─┴ ┴┴ ┴┘└┘└─┘└─┘ ############################################################################
-- #region Performance
    local vector3 = Vector3
    local vector3_box = Vector3Box
    local vector3_zero = vector3.zero
--#endregion

-- ##### ┌┬┐┌─┐┌┬┐┌─┐ #################################################################################################
-- #####  ││├─┤ │ ├─┤ #################################################################################################
-- ##### ─┴┘┴ ┴ ┴ ┴ ┴ #################################################################################################

local large_melee_animation = mod:io_dofile("visible_equipment/scripts/mods/ve/templates/animations/large_melee")

local offsets = {
	default = {
		right = {
			node = "j_spine2",
			position = vector3_box(-0.067, .183, .101),
			rotation = vector3_box(73.444, 87.763, -153.427),
			center_mass = vector3_box(0, 0, -.15),
		},
	},
	hip_back = {
		right = {
			node = "j_hips",
			position = vector3_box(-.004, -0.15, 0.15),
			rotation = vector3_box(0, -120, 90),
			center_mass = vector3_box(0, 0, -.25),
		},
	},
	hip_front = {
		right = {
			node = "j_hips",
			position = vector3_box(-.004, 0.185, 0.1),
			rotation = vector3_box(0, -140, 90),
			center_mass = vector3_box(0, 0, -.25),
		},
	},
	hip_left = {
		right = {
			node = "j_hips",
			position = vector3_box(-.2, 0, 0.1),
			rotation = vector3_box(-40, 190, 0),
			center_mass = vector3_box(0, 0, -.15),
		},
	},
	hip_right = {
		right = {
			node = "j_hips",
			position = vector3_box(.2, 0, 0.1),
			rotation = vector3_box(-40, 170, 30),
			center_mass = vector3_box(0, 0, -.15),
		},
	},
	backpack = {
		right = {
			node = "j_spine2",
			position = vector3_box(-.085, .23, .20),
			rotation = vector3_box(68.74, 83.6, -128.566),
			center_mass = vector3_box(0, 0, -.15),
		},
		-- right = {
			-- node = "j_spine2",
			-- position = vector3_box(-0.067, .183, .101),
			-- rotation = vector3_box(73.444, 87.763, -153.427),
			-- center_mass = vector3_box(0, 0, -.15),
		-- },
	},
}

return {
    offsets = offsets,
	animations = large_melee_animation,
    sounds = {
        crouching = {
            "sfx_ads_up",
            "sfx_ads_down",
        },
        default = {
            "sfx_ads_up",
            "sfx_ads_down",
        },
        accent = {
            "sfx_equip",
            "sfx_magazine_eject",
            "sfx_magazine_insert",
            "sfx_reload_lever_pull",
            "sfx_reload_lever_release",
        },
    },
}