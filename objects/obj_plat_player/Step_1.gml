t++;
event_inherited();

if (!paused && !custom_paused)
{
    if (hurt_timer < 0 && hurt)
    {
        hurt = false;
        hurt_timer = 0;
        var _time = 30;
        invincible = true;
        invincible_timer = _time;
        flicker = true;
        flicker_timer = _time;
    }
    else
    {
        hurt_timer--;
    }
    
    if (invincible_timer < 0 && invincible)
    {
        invincible = false;
        invincible_timer = 0;
    }
    else
    {
        invincible_timer--;
    }
    
    if (flicker_timer <= 0 && flicker)
    {
        flicker = false;
        player_visible = true;
        flicker_timer = 0;
    }
    else
    {
        if (flicker)
        {
            if (player_visible)
                player_visible = false;
            else
                player_visible = true;
        }
        
        flicker_timer--;
    }
    
    if (parry_timer > 0)
    {
        parry_timer--;
        
        if (parry_timer == 0)
            parry_chain = 0;
    }
}
else
{
    player_visible = true;
}

if (instance_exists(heart))
{
    heart.heart_mode = heart_mode;
    
    with (heart)
    {
        if (heart_mode == 0 && other.targetmode == 0 && (instance_number(obj_plat_barrier) == 0 || instance_exists(obj_cutscene_master)))
        {
            if (image_alpha > 0)
                image_alpha -= 0.05;
            else
                image_alpha = 0;
        }
        else if (image_alpha < 1)
        {
            image_alpha += 0.05;
        }
        else
        {
            image_alpha = 1;
        }
    }
    
    if (!targetmode)
    {
        outline_alpha = heart.image_alpha;
        // === Platform Mode fix ===
        // _darken used to be driven straight off the heart's alpha, which reaches 1 as soon
        // as obj_plat_barrier exists -- i.e. for the whole of any encounter in this room. The
        // actor then blends toward rgb(55,55,55) and effectively disappears, while the soul
        // (obj_plat_playerheart) keeps drawing normally on top. Ch5 never sees that because
        // scr_plat_encounter() replaces the actor with obj_mainchara; the combatstarter path
        // used in this room keeps obj_plat_player alive, so the darkening has to be switched
        // off entirely rather than merely capped.
        image_blend = c_white;
    }
}
