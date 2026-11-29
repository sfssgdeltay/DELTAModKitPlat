event_inherited();

// Artificial, not a spin: in chapter 1 the sword points along its flight path.
align_to_direction = true;

// Defaults for a hand-placed instance. obj_plat_enm_rudinn overwrites these when it
// throws, matching the original's 9 + sin(siner / 10) * 4.
speed = 9;
direction = 180;
image_xscale = 2;
image_yscale = 2;
image_angle = direction;
