if (global.interact == 3)
    exit;

event_inherited();
var _player = obj_mainchara;

if (!instance_exists(_player))
{
    _player = obj_plat_player;
    
    if (!instance_exists(_player))
        _player = obj_platswap_prop;
}

var _w = abs(bbox_right - x);
global.marker_lerpX = (_player.x - x) / _w;
global.marker_lerpY = -4;

if (global.pause_plat)
{
    global.plat_hspeed = lengthdir_x(_player.paused_spd, _player.paused_dir);
    global.plat_vspeed = lengthdir_y(_player.paused_spd, _player.paused_dir);
}
else
{
    global.plat_hspeed = _player.hspeed;
    global.plat_vspeed = _player.vspeed;
}

with (obj_plat_player)
    door_direction = 0;
