if (visible_is_active && !visible)
    exit;

// See obj_plat_entity/Step_1: global.pause_plat is true for the whole duration of a hitstop,
// so gating on it froze the countdown permanently.
var _pg = instance_find(obj_plat_game, 0);

if (hitstop > 0 && (!instance_exists(_pg) || !_pg.paused))
    hitstop--;

var _paused = hitstop > 0;

if (!custom_paused && _paused)
{
    on_pause();
    paused = 0;
    custom_paused = true;
}

if (custom_paused && !_paused)
{
    on_unpause();
    custom_paused = false;
}

if (is_platform_mode > 3)
    exit;

if (!global.pause_plat)
{
    if (instance_exists(obj_plat_player))
        depth = obj_plat_player.depth - 1000;
    else
        instance_destroy();
}
