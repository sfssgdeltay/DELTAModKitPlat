function scr_84_get_lang_string(arg0)
{
    var lang_string_id = arg0;
    var str = global.lang_map[? lang_string_id];
    
    if (is_undefined(str))
    {
        if (!global.lang_missing_map[? lang_string_id])
        {
            ds_map_add(global.lang_missing_map, lang_string_id, true);
            show_debug_message("ERROR: string id " + lang_string_id + " for language " + global.lang + " is missing");
        }
        
        str = "--missing-string--";
    }
    
    return str;
}
