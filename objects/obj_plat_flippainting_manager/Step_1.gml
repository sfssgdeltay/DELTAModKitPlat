if (!init)
{
    init = 1;
    instance_place_list(x, y, 1060, all_panels, false);
    total_panels = ds_list_size(all_panels);
    
    for (var i = 0; i < ds_list_size(all_panels); i++)
    {
        if (all_panels[| i].far_background)
        {
            ds_list_delete(all_panels, i);
            i--;
        }
        else
        {
            all_panels[| i]._yoffset = all_panels[| i].y - y;
            all_panels[| i].painting = painting_sprite;
            all_panels[| i].picscale = picscale;
            all_panels[| i].depth = depth;
            all_panels[| i].uv_x = ((all_panels[| i].x - x) / picscale) % sprite_get_width(painting_sprite);
            all_panels[| i].uv_y = ((all_panels[| i].y - y) / picscale) % sprite_get_height(painting_sprite);
            
            with (all_panels[| i]._helper)
                remove_object(other.all_panels[| i]);
        }
    }
}

if (init == 1 && floortex != -4)
{
    for (var i = 0; i < ds_list_size(all_panels); i++)
    {
        with (all_panels[| i])
            y = other.y + _yoffset;
    }
}
