// BlackShard hit flourish, ported from the Roaring Knight's splitslash
// (chapter3 obj_roaringknight_splitslash). It plays in two beats:
//
//   timer  0-29  wind-up  -- an additive dark-red bar easing outward and thinning out; the
//                            slash itself is still invisible.
//   timer == 30  strike   -- sprite switches to spr_rk_quickslash, the slash animates over
//                            four frames, and a burst of spr_knight_slash_mark debris flies
//                            out along the blade line.
//
// Spawned only when a melee swing actually connects with BlackShard equipped. The caller
// sets image_angle so the cut always runs toward the enemy that was hit.

timer = 0;
flip = choose(-1, 1);
angleoffset = random_range(-12, 12);
lifetime = 30;                   // strike lands at timer 3, four-frame slash, then out
slash = false;

image_speed = 0;
image_index = 0;
image_alpha = 1;
sprite_index = -1;

// The original jitters the cut slightly off-axis so repeated hits do not stack into one
// identical line.
xoffset = random_range(-8, 8) * 2;
yoffset = random_range(-8, 8) * 2;

// Debris-burst scratch values. They live on the instance because the burst loop reads them
// through `other` from inside a `with` block, where `var` locals are not visible.
debris_half  = 0;
debris_dirx  = 0;
debris_diry  = 0;
debris_spd   = 0;
debris_even  = false;

