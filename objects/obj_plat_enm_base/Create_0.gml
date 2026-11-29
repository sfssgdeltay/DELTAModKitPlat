// Platform-mode enemy base for enemies that are not flowers.
//
// Same combat plumbing as obj_flower_enmparent -- hp, get_hurt, knockback, stun, hurt
// flash, the health-grayscale draw and coin drops -- with the flower-specific death
// flavour stripped out: no petals on hit, no petal burst on death, no spawner handoff.
//
// Subclasses set their own sprite, plat_name, hp, contact_damage and coindrops, and
// animate their own death.

initialized = false;

if (!appear_condition)
{
    __checklist = -4;
    instance_destroy();
}

initialized = true;
use_image_speed = true;
__vars = variable_instance_get_names(id);

if (!variable_instance_exists(id, "plat_name"))
    plat_name = "Enemy";

if (!variable_instance_exists(id, "plat_desc"))
    plat_desc = "A platform-mode enemy.";

event_inherited();
physics = 0;
entity_gravity = 0;
hit = 0;
extflag = "";
can_attack = false;
update_depth = true;
is_stunned = false;
stun_timer = 0;
stun_duration = 90;
su_act_blocked_pre_stun = false;

cancel_stun = function()
{
    if (is_stunned)
    {
        is_stunned = false;
        su_act.blocked = su_act_blocked_pre_stun;
    }
};

stun = function()
{
    is_stunned = true;
    stun_timer = 0;
    su_act_blocked_pre_stun = su_act.blocked;
};

on_stun_recover = function()
{
};

// Called by Alarm 2 after the death knockback. Subclasses override this to animate
// their own ending; the base does nothing, so such an enemy just disappears.
on_death = function()
{
};

h_knockback = 4;
v_knockback = 4;
hp = 1;
shake = 0;
hurtflash = -4;
shakeremx = 0;
shakeremy = 0;
draw_offset_x = 0;
draw_offset_y = 0;

if (!variable_instance_exists(id, "_hp_init"))
{
    _hp_init = false;
    __max_hp = 1;
}

flash_hurt = function(arg0 = 255)
{
    with (hurtflash)
        instance_destroy();

    hurtflash = scr_oflash();
    hurtflash.flashcolor = arg0;
};

rude_buster_damage = 5;
protected = false;
parallax_depth = 0;
hit_other = -4;
knocked_back = false;
knockback_after_every_hit = false;
knockback_on_death = true;
wave_manager = -4;
group_id = 0;

sub_last = function()
{
    scr_plat_susie_attack_fast(self);
};

su_act = scr_configure_platmode_act(sub_last, "su", plat_name, plat_desc);
scr_plat_set_depth_offset(20);
scr_plat_set_group(UnknownEnum.Value_5, true);
__grayscalefade = shader_get_uniform(shd_grayscale_fade, "fade");

if (enemy_wave != "")
    activate = false;

coindrops = 0;

spawn_death_coins = function()
{
    if (coindrops == 0)
        exit;

    scr_plat_makecoins(x, y, -coindrops, 90, 90, 8, 4, depth);
    coindrops = 0;
};

// Damage taken, shared by every subclass. Identical to the flower parent's version
// except the petal spray after a hit, which non-flower enemies do not do.
get_hurt = function(arg0)
{
    if (paused || custom_paused)
        exit;

    if (parallax_depth != 0)
        exit;

    with (arg0)
    {
        if (!hit_check(other.id))
            exit;

        if (instance_exists(owner) && owner.id == other.id)
            exit;
    }

    if (hit <= 0 && arg0.is_player_hbx)
    {
        hit = 3;
        scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

        with (arg0)
            do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

        hp -= scr_plat_damage_taken(arg0);

        // Cached on the hitbox by scr_plat_damage_taken, so it survives this enemy being
        // destroyed by the same blow.
        scr_plat_spawn_damage_number(arg0, x, y);

        if (hp <= 0)
        {
            audio_stop_sound(snd_enemy_defeat_quick);
            snd_play(snd_enemy_defeat_quick);
            h_knockback = arg0.image_xscale * 5.5;
            v_knockback = -10;
            hspeed = 0;
            vspeed = 0;
            alarm[2] = 8;
            alarm[3] = 4;
        }
        else if (knockback_after_every_hit)
        {
            knocked_back = 1;
            h_knockback = arg0.image_xscale * 4.5;
            v_knockback = -5;
            hspeed = 0;
            vspeed = 0;
            alarm[2] = 8;

            with (instance_create_depth(x, y, depth, obj_plat_vfx))
            {
                sprite_index = spr_hit_vfx;
                image_speed = 1;
            }
        }
    }
};
