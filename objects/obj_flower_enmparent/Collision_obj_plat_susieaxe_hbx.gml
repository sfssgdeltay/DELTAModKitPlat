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
    // bail out once the instance is gone. Upstream only ever read `other.x`/`other.y` after
    // the destroy (residual values are still readable), so the ordering never mattered there.
    hp -= scr_plat_damage_taken(other);
    scr_plat_spawn_damage_number(other, x, y);
    
    with (other)
        instance_destroy();
    
    spawn_hit_petals(8, point_direction(other.x, other.y, x, y), 1);
    audio_stop_sound(snd_enemy_defeat_quick);
    snd_play(snd_enemy_defeat_quick);
    hit_other = other;
    
    if (hp <= 0)
        event_user(11);
    else
        stun();
}
