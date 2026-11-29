if (!paused && hitstop > 0)
    hitstop--;

var _paused = false;

if (paused)
    _paused = paused;

if (hitstop > 0)
    _paused = 1;

if (instance_exists(obj_cutscene_master))
{
    hitstop = 0;
    paused = 0;
    _paused = 0;
}

if (_paused)
    global.pause_plat = _paused;
else
    global.pause_plat = false;

if (_paused && !was_paused)
{
    with (obj_plat_pausing_helper)
        on_pause();
    
    with (obj_plat_entity)
    {
        if (!custom_paused)
            on_pause();
    }
    
    with (obj_plat_bullet)
    {
        if (!custom_paused)
            on_pause();
    }
}

if (!_paused && was_paused)
{
    with (obj_plat_pausing_helper)
        on_unpause();
    
    with (obj_plat_entity)
    {
        if (!custom_paused)
            on_unpause();
    }
    
    with (obj_plat_bullet)
    {
        if (!custom_paused)
            on_unpause();
    }
}

if (paused)
{
    with (obj_doom)
    {
        if (respects_platmode)
            alarm[0]++;
    }
}

was_paused = _paused;

// Keep the Platform Mode TP bar alive for as long as the mode is.
//
// The bar retires itself when obj_plat_player disappears (i.e. on the swap back to RPG Mode),
// but this object is a room instance that survives that transition, so its Create event only
// fires once. Re-create the bar here whenever the mode comes back round.
//
// The scan keys off the plat_mode_bar flag rather than plain object existence, so a bar that
// belongs to a turn-based battle in the same room is not mistaken for this one.
if (instance_exists(obj_plat_player))
{
    var _have_bar = false;

    with (obj_tensionbar)
    {
        if (variable_instance_exists(id, "plat_mode_bar") && plat_mode_bar)
            _have_bar = true;
    }

    if (!_have_bar)
    {
        var _tpbar = instance_create(0, 0, obj_tensionbar);
        _tpbar.plat_mode_bar = true;
    }
}

