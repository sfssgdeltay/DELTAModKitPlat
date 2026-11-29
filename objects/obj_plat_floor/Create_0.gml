moving_platform = false;
rideable = 0;
is_entity = 0;
is_slope = 0;
conveyor_hspeed = 0;
quicksand = 0;
depth = 3000;
is_barrier = false;

// The floor is a collision volume, not art -- its sprite (spr_plat_thinplat) is a
// debug marker. Setting depth explicitly above also moves the instance off whatever
// room layer placed it, so hiding that layer (COLLISIONS_PLAT) has no effect on it.
// Only bbox matters to the collision queries, so suppress the draw here.
visible = false;
