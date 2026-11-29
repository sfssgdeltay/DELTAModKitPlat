// Contact with the player.
//
// The platform bullet stack in this port has no way for a bullet to hurt the player on its
// own: obj_plat_bullet and its subclasses carry no player collision, and obj_plat_player
// never scans for them. Only enemy bodies deal contact damage. That left every projectile
// in Platform Mode cosmetic, so this event is what makes a thrown sword actually land.
//
// The guard mirrors the enemy contact-damage rule: an already-hurting or invincible player
// is skipped, and the damage goes through obj_plat_player.get_hurt so it still runs the
// normal defence subtraction / knockback / invincibility pipeline.
if (neutralized > 0)
    exit;

if (!instance_exists(obj_plat_player))
    exit;

with (obj_plat_player)
{
    if (hurt || invincible || fallen_in_pit || instance_exists(obj_cutscene_master))
        exit;

    do_kb = true;
    hurt_type = 1;

    // Knockback follows the shot's travel, so the player is pushed away from the thrower.
    get_hurt(15, lengthdir_x(5, other.direction), lengthdir_y(5, other.direction), other.damage);
    do_hitstop(4);
}

with (instance_create_depth(x, y, depth - 1, obj_plat_vfx))
{
    sprite_index = spr_smack_vfx;
    image_xscale = choose(1, -1);
    image_yscale = choose(1, -1);
    image_angle = choose(0, 90, 180, 270);
}

instance_destroy();
