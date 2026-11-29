// Ported from the obj_plat_bullet instance method of the same name (DELTARUNE Ch5
// objects/obj_plat_bullet/Create_0.gml).
//
// obj_plat_enm_gun calls create_trajectory_preview() from inside `with (bul)`, i.e. on the
// freshly spawned bullet. That only works if the bullet's chain of Create events has already
// run -- and on some spawn paths it does not, which produced
//   Variable obj_actor.create_trajectory_preview not set before reading it
// Exposing the same logic as a global function lets the caller be explicit about which
// instance it targets, so it no longer depends on the event order.
//
// arg0 = the bullet whose trajectory should be previewed (defaults to self).
function scr_plat_create_trajectory_preview(arg0 = self)
{
    if (!instance_exists(arg0))
        return -4;

    var _preview = instance_create(arg0.x, arg0.y, obj_plat_bullet_path_preview);

    if (!instance_exists(_preview))
        return -4;

    _preview.neutralizable = 0;

    with (_preview)
    {
        premult_speed = arg0.speed;
        speed = arg0.speed;
        direction = arg0.direction;
        turn_timer = arg0.turn_timer;
        turn_amount = arg0.turn_amount;
        turn_duration = arg0.turn_duration;
        timer_multiplier = 4;
        lifetime = arg0.lifetime;
        damage = 0;
        trail = true;
        sprite_index = spr_enemy_blue_flower_reticle;
        depth = arg0.depth + 10;
        image_speed = 0;
        image_blend = c_blue;
    }

    return _preview;
}
