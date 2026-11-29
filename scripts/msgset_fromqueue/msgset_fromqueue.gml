function msgset_fromqueue()
{
    if (!i_ex(obj_balloon_queue))
        exit;
    
    var new_balloon = -1;
    msgset(0, obj_balloon_queue.balloon_list[| 0].btext);
    
    if (obj_balloon_queue.balloon_list[| 0].btype != -1)
    {
        global.typer = obj_balloon_queue.balloon_list[| 0].btyper;
        var to_xx = obj_balloon_queue.balloon_list[| 0].xx;
        var to_yy = obj_balloon_queue.balloon_list[| 0].yy;
        
        if (is_method(obj_balloon_queue.balloon_list[| 0].xx))
            to_xx = obj_balloon_queue.balloon_list[| 0].xx();
        
        if (is_method(obj_balloon_queue.balloon_list[| 0].yy))
            to_yy = obj_balloon_queue.balloon_list[| 0].yy();
        
        new_balloon = scr_enemyblcon(to_xx, to_yy, obj_balloon_queue.balloon_list[| 0].btype);
    }
    
    talked = 1;
    talktimer = 0;
    rtimer = 0;
    
    if (obj_balloon_queue.balloon_list[| 0].bfunc != -1)
        obj_balloon_queue.balloon_list[| 0].bfunc();
    
    ds_list_delete(obj_balloon_queue.balloon_list, 0);
    
    if (ds_list_size(obj_balloon_queue.balloon_list) == 0)
        instance_destroy(obj_balloon_queue);
    
    return new_balloon;
}
