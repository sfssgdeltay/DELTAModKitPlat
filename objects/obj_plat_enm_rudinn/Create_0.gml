event_inherited();

sprite_index = spr_daimond_knight_idle;
image_yscale = 2;
image_speed = 0;

// The idle art faces LEFT (the sword is on the left of the frame), so a negative
// image_xscale turns it to face right. facing_dir is +1 for right and -1 for left; the
// room can seed it by placing the instance with scaleX = -2.
image_xscale = -2 * (sign(image_xscale) == 0 ? 1 : sign(image_xscale));

plat_name = "Rudinn Ranger";
plat_desc = "A diamond-clad ranger. Keeps its distance until you get close.";

// Battle numbers taken from scr_monstersetup's TestEnemy case, which is what
// obj_rudinnranger uses: 130 HP, 7 AT, 0 DF, 20 gold.
hp = 1000;   // debug: inflated so it can be tested without dying in one hit
coindrops = 20;

// Turn-based enemies hit for monsterat * 5. The platform damage path subtracts the
// player's DEF from this value itself, so it is NOT pre-adjusted here.
contact_damage = 35;

// Movement
//
// A ranger, not a brawler: it wants to sit at throwing range and throw, backing off when
// the player closes in. state mirrors that:
//   0  hold     in range, waiting out the throw cooldown -- stands still and watches
//   1  approach too far away, walks in until it is inside range
//   2  aim      in range, turns to face the player and winds up a throw
//   3  retreat  player too close, backs away while still facing them
//   4  wander   player far out of range, paces near home
state = 0;
chase_speed = 6;           // player caps out at hspeed_max 9
patrol_speed = 3;          // slow, readable pacing when nobody is around
retreat_speed = 4;         // slower than the player, so it can be cornered
sight_range = 260;         // it notices and starts approaching from here
throw_range_min = 110;     // closer than this and it backs off instead
throw_range_max = 240;     // inside this it will throw
patrol_range = 120;        // how far either side of home it paces

// Smoothing. Speeds above are targets; move_spd eases toward them so the enemy never
// starts or stops on a single frame.
move_spd = 0;
move_accel = 0.35;         // px/frame gained or shed each step

// Slow drift while holding at throwing range.
hold_drift = 14;           // peak offset either side of the anchor, in px
hold_speed = 0.8;          // how fast it covers that offset
hold_anchor = -4;          // re-anchored whenever it leaves the holding state
home_x = x;
// +1 = right, -1 = left. The art faces left, so the room placing this at scaleX = -2
// (image_xscale > 0) means "start facing left".
facing_dir = (image_xscale > 0) ? -1 : 1;
patrol_dir = facing_dir;
walk_timer = 0;

// Throwing. Timings and speeds come from chapter 1's obj_dknight_slasher, which is the
// object the original Rudinn Ranger delegates its throw to.
throw_cooldown = 45;       // frames between throws
throw_timer = 0;           // frames spent in the current throw
throw_phase = 0;           // free-running counter, feeds the original sine speed wobble
throw_delay = 0;           // counts down before the wind-up starts
thrown = false;            // set once the current wind-up has released its shot
throw_spread = 5;          // +-5 degrees, as in the original
throw_anim_speed = 0.334;  // original's image_index increment per frame
throw_sprite = spr_diamond_knight_slash;
throw_release_frame = 4;   // original releases at image_index >= 4
throw_end_frame = 6;       // ... and finishes at image_index >= 6

// Turning. Without these the enemy flipped every frame the player crossed in front of it.
turn_deadzone = 12;        // how far past the enemy the player must be to force a turn
turn_delay = 14;           // frames before it may turn again
turn_cooldown = 0;

image_xscale = -2 * facing_dir;

hurt_timer = 0;
hurtsprite = spr_diamond_knight_hurt;
idlesprite = spr_daimond_knight_idle;

// Death: the red shatter used for chapter 4's titan spawn, not the flower petal burst.
//
// obj_deathanim lays its fragments out from (x, y) as if that were the sprite's top-left
// corner, but this instance's origin is at its feet. Convert: the top-left corner sits one
// origin-offset up and to the left of where the enemy stands.
on_death = function()
{
    var _d = instance_create_depth(
        x - sprite_get_xoffset(spr_diamond_knight_hurt) * image_xscale,
        y - sprite_get_yoffset(spr_diamond_knight_hurt) * image_yscale,
        depth - 1, obj_deathanim);
    _d.sprite_index = spr_diamond_knight_hurt;
    _d.image_index = 0;
    _d.image_xscale = image_xscale;
    _d.image_yscale = image_yscale;
};

// Fires one sword bullet at the player.
//
// Mirrors chapter 1's obj_dknight_slasher: the shot leaves from the thrower's hand, flies
// at 9 + sin(phase / 10) * 4 so successive throws vary, and gets +-5 degrees of spread so
// it is not a perfect line.
//
// The original spawns at (x + 6, y + 34) because its origin is the sprite's top-left
// corner. This instance's origin is at its feet, so the spawn point is expressed relative to
// the origin instead: the sword is held roughly a third of the way up the 50 px slash art and
// slightly ahead of the body.
fire_swordbullet = function()
{
    var _tx = obj_plat_player.x + (8 * facing_dir);
    var _ty = obj_plat_player.y + 8;

    // Hand position, in art pixels before the 2x scale.
    var _hand_above_feet = 30;   // how far up the body the sword is held
    var _hand_ahead = 8;         // slightly in front of the body

    var _bx = x + (_hand_ahead * facing_dir * abs(image_xscale));
    var _by = y - (_hand_above_feet * image_yscale);

    var _b = instance_create_depth(_bx, _by, depth + 1, obj_plat_bulletdiamond);

    _b.damage = contact_damage;
    _b.lifetime = 180;
    _b.direction = point_direction(_b.x, _b.y, _tx, _ty) + (throw_spread - random(throw_spread * 2));
    _b.speed = 9 + (sin(throw_phase / 10) * 4);
    _b.image_angle = _b.direction;

    return _b;
};

/// Keeps the enemy standing on the floor under it.
settle_on_floor = function()
{
    if (!place_meeting(x, y + 1, obj_plat_floor))
        vspeed = min(vspeed + 0.4, 12);
    else
        vspeed = 0;
};
