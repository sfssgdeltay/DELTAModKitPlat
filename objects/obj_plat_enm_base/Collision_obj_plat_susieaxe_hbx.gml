if (parallax_depth != 0)
    exit;

if (hit <= 0)
{
    hit = 3;
    
    with (other.owner)
        do_hitstop(2);
    
    scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
    
    // Damage is resolved BEFORE the hitbox is destroyed: scr_plat_damage_taken caches the
    // figure on the hitbox for the damage popup, and both it and scr_plat_spawn_damage_number
    // bail out once the instance is gone.
    hp -= scr_plat_damage_taken(other);
    scr_plat_spawn_damage_number(other, x, y);
    
    with (other)
        instance_destroy();
    
    audio_stop_sound(snd_enemy_defeat_quick);
    snd_play(snd_enemy_defeat_quick);
    hit_other = other;
    
    if (hp <= 0)
    {
        // alarm[2] runs the death knockback and then on_death(); event_user(11) was the
        // flower parent's own trigger and is not part of this base.
        h_knockback = other.image_xscale * 5.5;
        v_knockback = -10;
        hspeed = 0;
        vspeed = 0;
        alarm[2] = 8;
    }
    else
    {
        stun();
    }
}
