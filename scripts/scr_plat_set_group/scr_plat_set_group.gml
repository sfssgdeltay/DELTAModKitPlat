// Ported from DELTARUNE Ch5 scripts/scr_plat_set_group/scr_plat_set_group.gml
// NOTE: the floortex depth-casting helpers (scr_plat_wallcast, scr_plat_depthcast,
// scr_calculate_floortex_*_depth) are included here because scr_plat_set_group needs them.
// They reference obj_plat_floortex / obj_plat_floortex_FLOOR / obj_plat_block, which are
// ported in the floortex stage. Until then they degrade safely:
// collision_rectangle_list returns 0 matches and scr_plat_depthcast falls back to
// __storeddepth, so entities still receive a sane depth.

function scr_plat_set_group(arg0, arg1 = infinity)
{
    __depthgroup = arg0;
    
    if (arg0 < 0)
    {
        if (arg0 == UnknownEnum.Value_m1)
            depth = 1960;
        
        if (arg0 == UnknownEnum.Value_m2)
            depth = 1950;
    }
    
    if (arg1 != infinity)
        scr_plat_set_depth_offset(arg1);
}

function scr_plat_set_depth_offset(arg0 = 1)
{
    __depth_offset = 0;
    
    if (arg0 == 1)
    {
        var floortex = -4;
        
        if (object_exists(obj_plat_floortex))
            floortex = collision_rectangle(bbox_left, bbox_bottom - 1, bbox_right, bbox_bottom, obj_plat_floortex, false, true);
        
        if (floortex != -4)
        {
            if (variable_instance_exists(floortex, "y_ow"))
                __depth_offset = bbox_bottom - floortex.y_ow_anchor;
            else
                __depth_offset = bbox_bottom - floortex.bbox_bottom;
        }
    }
    else
    {
        __depth_offset = arg0;
    }
}

function scr_plat_wallcast(arg0 = -1)
{
    var _depth_group = 0;
    
    if (variable_instance_exists(id, "__depthgroup"))
        _depth_group = __depthgroup;
    
    var _depth_offset = 0;
    
    if (variable_instance_exists(id, "__depth_offset"))
        _depth_offset = __depth_offset;
    
    if (!variable_instance_exists(id, "__depthcast__results") || !ds_exists(__depthcast__results, ds_type_list))
        __depthcast__results = ds_list_create();
    
    ds_list_clear(__depthcast__results);
    
    if (arg0 == -1)
    {
        var best = -4;
        instance_place_list(x, y, obj_plat_floortex_FRONT, __depthcast__results, false);
        var __size = ds_list_size(__depthcast__results);
        
        for (var i = 0; i < __size; i++)
        {
            if (best == -4 || best.depth < __depthcast__results[| i].depth)
                best = __depthcast__results[| i];
        }
        
        if (best == -4)
        {
            ds_list_clear(__depthcast__results);
            instance_place_list(x, y, obj_plat_floortex_BACK, __depthcast__results, false);
            __size = ds_list_size(__depthcast__results);
            
            for (var i = 0; i < __size; i++)
            {
                if (best == -4 || best.depth < __depthcast__results[| i].depth)
                    best = __depthcast__results[| i];
            }
            
            if (best != -4 && best.floortex != -4)
            {
                __floortex = best.floortex;
                scr_calculate_floortex_background_depth(best.floortex, _depth_offset + _depth_group);
                exit;
            }
        }
        else if (best.floortex != -4)
        {
            __floortex = best.floortex;
            scr_calculate_floortex_foreground_depth(best.floortex, _depth_offset + _depth_group);
            exit;
        }
    }
    else
    {
        var best = -4;
        instance_place_list(x, y, obj_plat_floortex_FRONT, __depthcast__results, false);
        var __size = ds_list_size(__depthcast__results);
        
        for (var i = 0; i < __size; i++)
        {
            if (best == -4 || best.depth > __depthcast__results[| i].depth)
                best = __depthcast__results[| i];
        }
        
        if (best == -4)
        {
            ds_list_clear(__depthcast__results);
            instance_place_list(x, y, obj_plat_floortex_BACK, __depthcast__results, false);
            __size = ds_list_size(__depthcast__results);
            
            for (var i = 0; i < __size; i++)
            {
                if (best == -4 || best.depth > __depthcast__results[| i].depth)
                    best = __depthcast__results[| i];
            }
            
            if (best != -4 && best.floortex != -4)
            {
                __floortex = best.floortex;
                scr_calculate_floortex_background_depth(best.floortex, _depth_offset + _depth_group);
                exit;
            }
        }
        else if (best.floortex != -4)
        {
            __floortex = best.floortex;
            scr_calculate_floortex_foreground_depth(best.floortex, _depth_offset + _depth_group);
            exit;
        }
    }
    
    scr_plat_depthcast();
}

function scr_plat_depthcast()
{
    var _depth_group = 0;
    
    if (variable_instance_exists(id, "__depthgroup"))
        _depth_group = __depthgroup;
    
    if (_depth_group < 0)
        exit;
    
    var _depth_offset = 0;
    
    if (variable_instance_exists(id, "__depth_offset"))
        _depth_offset = __depth_offset;
    
    if (!variable_instance_exists(id, "__depthcast__results") || !ds_exists(__depthcast__results, ds_type_list))
        __depthcast__results = ds_list_create();
    
    ds_list_clear(__depthcast__results);
    
    var __dist = 99999999;
    var __closest = -4;
    
    if (object_exists(obj_plat_floortex_FLOOR))
    {
        collision_rectangle_list(bbox_left, bbox_bottom, bbox_right, room_height, obj_plat_floortex_FLOOR, false, false, __depthcast__results, false);
        var __size = ds_list_size(__depthcast__results);
        
        for (var i = 0; i < __size; i++)
        {
            if (!__depthcast__results[| i].depthcast_ignore && (__depthcast__results[| i].y_ow - bbox_bottom) < __dist)
            {
                __dist = __depthcast__results[| i].y_ow - bbox_bottom;
                __closest = __depthcast__results[| i];
            }
        }
    }
    
    if (__closest != -4)
    {
        scr_calculate_floortex_depth(__closest, _depth_offset + _depth_group);

        __storeddepth = depth;
        __floortex = __closest;
    }
    else
    {
        if (!variable_instance_exists(id, "__storeddepth"))
            __storeddepth = 100000 - ((y * 10) + (sprite_height * 10));

        depth = __storeddepth;
    }
}

function scr_calculate_floortex_depth(arg0 = self, arg1 = 0)
{
    depth = ((1200000 - (arg0.y_ow_anchor * 10)) + arg0.depthbonus + 200000) - arg1;
}
function scr_calculate_floortex_foreground_depth(arg0 = self, arg1 = 0)
{
    depth = ((1200000 - (arg0.bbox_bottom * 10)) + arg0.depthbonus + 200000) - arg1;
}

function scr_calculate_floortex_background_depth(arg0 = self, arg1 = 0)
{
    depth = ((1200000 - (arg0.bbox_top * 10)) + arg0.depthbonus + 200000) - arg1;
}
