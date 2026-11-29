variable = 0;
varname = "variable";
pointa = 0;
pointb = 0;
time = 0;
maxtime = 30;
target = -1;
init = 0;
easetype = 0;
easeinout = "out";
respectglobalinteract = false;

// lerp_ease_out / lerp_ease_in / lerp_ease_inout now live in their own
// scripts (scripts/lerp_ease_*) so they are available globally rather than only
// after an obj_lerpvar instance has been created.

// Ported from DELTARUNE Ch5 obj_lerpvar\Create_0.gml (Ch5-only fields).
respect_plat_pause = true;
isvector = false;
