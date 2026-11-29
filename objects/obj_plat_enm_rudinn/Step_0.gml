event_inherited();

// No player means the game is in RPG mode (or mid-transition). Freeze rather than keep
// walking around somewhere the player cannot see.
if (!instance_exists(obj_plat_player))
{
    hspeed = 0;
    move_spd = 0;
    exit;
}

if (hp <= 0)
    exit;

if (global.pause_plat)
    exit;

if (hurt_timer > 0)
    hurt_timer--;

if (turn_cooldown > 0)
    turn_cooldown--;

throw_phase++;

var _player = obj_plat_player;
var _dx = _player.x - x;
var _dist = point_distance(x, y, _player.x, _player.y);

// --- Throwing -------------------------------------------------------------------------
//
// The wind-up owns the sprite while it runs: the enemy stands still and faces the player,
// then plays spr_diamond_knight_slash, releasing on the same frame the original does.
// Both sprites share a foot-centre origin, so swapping them needs no offset.
if (state == 2)
{
    throw_timer++;
    image_index = image_index + throw_anim_speed;

    if (!thrown && image_index >= throw_release_frame)
    {
        fire_swordbullet();
        thrown = true;
    }

    if (image_index >= throw_end_frame)
    {
        sprite_index = spr_daimond_knight_idle;
        image_speed = 0;
        image_index = 0;
        state = 1;
        throw_delay = throw_cooldown;
    }

    // Hold position while winding up.
    move_spd = 0;
    settle_on_floor();
    exit;
}

// --- Choose a state -------------------------------------------------------------------
// Order matters: retreat beats throwing, so a player standing on top of the enemy is
// always backed away from rather than being shot point blank.
if (_dist < throw_range_min)
    state = 3;
else if (_dist > throw_range_max && _dist < sight_range)
    state = 1;
else if (_dist <= throw_range_max && _dist > throw_range_min)
{
    if (throw_delay > 0)
        throw_delay--;

    if (throw_delay <= 0)
    {
        state = 2;
        throw_timer = 0;
        thrown = false;
        image_index = 0;
        image_speed = 0;
        sprite_index = throw_sprite;

        // Face the player before starting the wind-up.
        if (_dx != 0)
            facing_dir = sign(_dx);

        image_xscale = -2 * facing_dir;
        move_spd = 0;
        image_speed = 0;
        settle_on_floor();
        exit;
    }

    state = 0;
}
else if (_dist >= sight_range)
{
    // Player is well out of the picture: wander around home so the enemy does not look
    // frozen when you come back into view.
    walk_timer++;

    if (walk_timer > 90)
    {
        walk_timer = 0;

        if (random(3) < 1)
            patrol_dir *= -1;
    }

    if (x < home_x - patrol_range)
        patrol_dir = 1;
    else if (x > home_x + patrol_range)
        patrol_dir = -1;

    state = 4;
}
else
    state = 0;

// --- Pick a desired velocity ------------------------------------------------------------
//
// Everything is expressed as a target speed that the actual speed eases toward, so the
// enemy never starts or stops on a single frame.
var _want_spd = 0;

if (state == 1)
{
    // Too far: close the gap.
    if (abs(_dx) > 4)
        _want_spd = chase_speed * sign(_dx);

    image_speed = 0.35;
}
else if (state == 3)
{
    // Too close: back away, still facing the player.
    if (abs(_dx) > 4)
        _want_spd = -retreat_speed * sign(_dx);

    image_speed = 0.2;

    if (_dx != 0)
        facing_dir = sign(_dx);
}
else if (state == 4)
{
    // Idle wandering while the player is far away.
    _want_spd = patrol_speed * patrol_dir;
    image_speed = 0.2;
}
else
{
    // Holding at throwing range.
    //
    // Standing perfectly still read as frozen, but patrolling freely made it jitter across
    // the 110 / 240 boundary. The middle ground is a slow drift around the spot it chose
    // when it entered range: it keeps the position it can actually throw from, while still
    // shifting its weight. hold_anchor is re-anchored whenever the player forces it to move.
    image_speed = 0.2;

    if (_dx != 0)
        facing_dir = sign(_dx);

    if (hold_anchor == -4)
        hold_anchor = x;

    var _drift = sin(throw_phase / 70) * hold_drift;

    if (abs((hold_anchor + _drift) - x) > 2)
        _want_spd = hold_speed * sign((hold_anchor + _drift) - x);
}
if (state != 0 && state != 2)
    hold_anchor = -4;

// Ease the actual speed toward the wanted one; that smoothing is what makes starts and
// stops look deliberate instead of snapping.
move_spd += clamp(_want_spd - move_spd, -move_accel, move_accel);

if (abs(move_spd) < 0.05)
    move_spd = 0;

// --- Facing ---------------------------------------------------------------------------
//
// Turning is filtered: the player has to be a clear distance to one side, and a turn locks
// out for turn_delay frames. Without both, an enemy that wants to look at the player
// flipped every frame as it crossed its centre line.
if (state != 3 && move_spd != 0 && turn_cooldown <= 0)
{
    var _want = facing_dir;

    if (_dx > turn_deadzone)
        _want = 1;
    else if (_dx < -turn_deadzone)
        _want = -1;

    if (_want != facing_dir)
    {
        facing_dir = _want;
        turn_cooldown = turn_delay;
    }
}

image_xscale = -2 * facing_dir;

if (move_spd != 0)
{
    // Move by assigning x rather than hspeed: the entity physics in obj_plat_entity owns
    // hspeed and was zeroing it out, which left the sprite facing one way while standing still.
    if (!place_meeting(x + move_spd, y, obj_plat_floor))
        x += move_spd;
    else
        move_spd = 0;
}

settle_on_floor();
hspeed = 0;
