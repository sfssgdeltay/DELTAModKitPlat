if (paused || custom_paused)
{
    alarm[2] = 1;
    exit;
}

hspeed = h_knockback;
vspeed = v_knockback;
knocked_back = 2;

if (hp <= 0)
{
    // Coins first, while the death position is still the enemy's own.
    //
    // This has to happen here rather than in Destroy: hp is set to 999 just below, which is
    // the flower parent's trick for keeping the corpse alive during the death animation.
    // Any "hp <= 0" test in Destroy therefore sees a healthy enemy and skips the drop.
    spawn_death_coins();

    // Subclasses animate their own ending here (Rudinn shatters into red debris).
    on_death();
    hp = 999;
    instance_destroy();
}
