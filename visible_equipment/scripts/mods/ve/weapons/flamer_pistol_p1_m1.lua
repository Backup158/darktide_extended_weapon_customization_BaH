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

local medium_ranged_animations = mod:io_dofile("visible_equipment/scripts/mods/ve/templates/animations/medium_ranged")


local offsets = {
	-- default is left hip
	default = {
		right = {
            node = "j_hips",
            position = vector3_box(-.0896, .064, .202),
            rotation = vector3_box(16.735, -0.545, 175.506),
            center_mass = vector3_box(.1, -.06, -.09),
        },
    },
    hip_front = {
        right = {
            node = "j_hips",
            position = vector3_box(-.022, .27, .02),
            rotation = vector3_box(0, -20, 90),
            center_mass = vector3_box(-.1, -.07, -.08),
        },
    },
    hip_back = {
        right = {
            node = "j_hips",
            position = vector3_box(-.05, -.27, .02),
            rotation = vector3_box(0, 0, 90),
            center_mass = vector3_box(.1, -.07, -.08),
        },
    },
    leg_left = {
        right = {
            node = "j_leftupleg",
            position = vector3_box(0, .03, -.16),
            rotation = vector3_box(290, 220, 100),
            center_mass = vector3_box(.03, .1, -.07),
        },
    },
    leg_right = {
        right = {
            node = "j_rightupleg",
            position = vector3_box(-.076, -.016, .2154),
            rotation = vector3_box(85.73, -12.156, 91.4),
            center_mass = vector3_box(-.1, -.06, -.09),
        }
    },
    hip_left = { 
        right = {
            node = "j_hips",
            position = vector3_box(-.0974, .0606, .0107),
            rotation = vector3_box(51.98, -8.172, 168.036),
            center_mass = vector3_box(.1, -.06, -.09),
        },
    },
    hip_right = {
        right = {
            node = "j_spine2",
            position = vector3_box(.16, .21, -.08),
            rotation = vector3_box(-10, 0, 90),
            center_mass = vector3_box(0, -.1, -.08),
        },
    },
    backpack = {
        right = {
            node = "j_hips",
            position = vector3_box(-.0896, .064, .202),
            rotation = vector3_box(16.735, -0.545, 175.506),
            center_mass = vector3_box(.1, -.06, -.09),
        },
    },
}

return {
    offsets = offsets,
    animations = medium_ranged_animations,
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