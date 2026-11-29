assets_created = false;

if (instance_number(object_index) > 1)
{
    instance_destroy(self);
    exit;
}

coin_collection_particle_system = instance_create_depth(x, y, 2000, obj_custom_particle_system);
coin_collection_particle_system.default_particle_data.animation_mode = true;
coin_collect_struct = 
{
    sprite_index: spr_pxwhite,
    image_blend: c_white,
    image_speed: 0.5
};
depth = 1650;
was_paused = false;
paused = false;
scr_plat_assetlayer();
hitstop = 0;
instance_create(0, 0, obj_plat_foreground_writer).depth = 1000;

// The Platform Mode TP bar is created and retired by Step_1, which tracks obj_plat_player:
// this object is a room instance that outlives the mode swap, so creating the bar here would
// only ever happen once and it would never come back after the first trip to RPG Mode.

