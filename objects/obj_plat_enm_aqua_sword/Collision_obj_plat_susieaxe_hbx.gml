if (hassword)
{
    hspeed = 0;
    vspeed = 0;
    try_clang();
    exit;
}

with (other)
{
    if (!hit_check(other.id))
        exit;
}

hit = 1;

with (other)
    do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

hspeed = 0;
vspeed = 0;
spawn_hit_petals(8, point_direction(other.x, other.y, x, y), 1);
flash_hurt(16711935);
hp -= scr_plat_damage_taken(other);
scr_plat_spawn_damage_number(other, x, y);

if (hp <= 0)
    instance_destroy();
else
    stun();
