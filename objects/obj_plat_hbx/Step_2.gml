if (global.pause_plat)
    exit;

if (instance_exists(owner))
{
    x = owner.x;
    y = owner.y;
    
    if (owner.object_index == obj_plat_player)
    {
        if (!owner.attacking)
            instance_destroy();
        
        if (owner.hitstop > 0)
            exit;
    }
}

var skip_ids = {};

if (!ds_exists(collision_list, ds_type_list))
    collision_list = ds_list_create();

// NOTE: Ch5 decompile used raw compiled object index 281 = obj_plat_bulletyellow.
if (instance_place_list(x, y, obj_plat_bulletyellow, collision_list, false) > 0)
{
    var _playclang = false;
    var _playclash = false;
    scr_plat_hitstop_global(4);
    
    for (var i = 0; i < ds_list_size(collision_list); i++)
    {
        with (collision_list[| i])
        {
            if (parry && !_playclash)
            {
                var _pitch = 0.8;
                
                with (obj_plat_player)
                {
                    _pitch += (parry_chain * 0.1);
                    parry_chain++;
                    parry_timer = 30;
                }
                
                snd_play(snd_weaponpull, 1, _pitch);
                _playclash = true;
            }
            else if (!parry && !_playclang)
            {
                _playclang = true;
                snd_play(snd_metal_hit_strong, 1, 1.7);
            }
            
            other.invalidated = other.invalidated || !protects_single_enemy;
            
            if (instance_exists(protects_single_enemy))
                skip_ids[protects_single_enemy.id] = true;
            
            on_collide(other);
            var angle = point_direction(x, y, other.x, other.y);
            
            if (parry)
            {
                var _player_hbx = other.is_player_hbx;
                
                with (instance_create(lerp(x, obj_plat_player.x, 0.5), lerp(y, obj_plat_player.y, 0.5), obj_vfx_parry))
                {
                    image_angle = angle;
                    
                    if (_player_hbx)
                        image_blend = c_aqua;
                    else
                        image_blend = c_fuchsia;
                }
            }
            else
            {
                with (instance_create(x, y, obj_animation))
                {
                    sprite_index = spr_sparks;
                    image_speed = 1;
                    image_blend = merge_color(c_yellow, c_white, 0.5);
                    scr_darksize();
                    image_angle = angle;
                }
            }
        }
    }
    
    ds_list_clear(collision_list);
}

if (!invalidated)
{
    // Enemies come in two flavours in Platform Mode: the flower-derived ones (obj_flower_enmparent
    // and its subclasses) and the non-flower ones built on obj_plat_enm_base. instance_place_list
    // only accepts a single object, so both lists are walked through the same handler.
    var _enemy_types = [obj_flower_enmparent, obj_plat_enm_base];

    for (var _et = 0; _et < array_length(_enemy_types); _et++)
    {
        if (invalidated)
            break;

        if (instance_place_list(x, y, _enemy_types[_et], collision_list, false) <= 0)
        {
            ds_list_clear(collision_list);
            continue;
        }
            for (var i = 0; i < ds_list_size(collision_list); i++)
            {
                if (instance_exists(collision_list[| i]))
                {
                    if (array_length(skip_ids) > collision_list[| i].id && array_get(skip_ids, collision_list[| i].id))
                    {
                        lifetime = 0;
                    }
                    else
                    {
                        // BlackShard flourish. Only fires for a Kris melee hit that actually
                        // removed HP: generators and other untouchable props answer get_hurt
                        // without losing any, so they must not flash anything.
                        var _target_x = collision_list[| i].x;
                        var _target_y = collision_list[| i].y;
                        var _hp_before = collision_list[| i].hp;

                        with (collision_list[| i])
                            get_hurt(other);

                        // Grant TP for a hit that actually landed. Same gate as the flourish below:
                        // anything that shrugs the blow off (generators, wallets) gives nothing back.
                        if (is_player_hbx
                            && instance_exists(collision_list[| i])
                            && collision_list[| i].hp < _hp_before)
                        {
                            scr_plat_add_tension(4);
                        }

                        if (!shardcut_spawned && is_player_hbx && instance_exists(owner))
                        {
                            if (owner.object_index == obj_plat_player
                                && global.charweapon[DRCharacter.Kris] == DRWeapon.BlackShard
                                && instance_exists(collision_list[| i])
                                && collision_list[| i].hp < _hp_before)
                            {
                                shardcut_spawned = true;   // one flourish per swing, not per enemy

                                var _fx = instance_create_depth(_target_x, _target_y, depth - 2, obj_plat_shardcut_fx);
                                _fx.owner_x = owner.x;
                                _fx.owner_y = owner.y;
                                _fx.target_x = _target_x;
                                _fx.target_y = _target_y;
                                _fx.image_angle = point_direction(owner.x, owner.y, _target_x, _target_y);
                            }
                        }
                    }
                }
            }

        ds_list_clear(collision_list);
    }
}

lifetime--;

if (lifetime <= 0 || invalidated)
    instance_destroy();
