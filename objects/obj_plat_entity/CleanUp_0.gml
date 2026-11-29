if (ds_exists(__checklist, ds_type_list))
    ds_list_destroy(__checklist);

// NOTE: __platchecks_list is created lazily by scr_ground_checks / scr_ground_entity_checks.
// The Ch5 original relied on obj_ds_lifetime_manager to free it; that manager is not part of
// this port, so we destroy it here explicitly to avoid a ds_list leak per instance.
if (variable_instance_exists(id, "__platchecks_list") && ds_exists(__platchecks_list, ds_type_list))
    ds_list_destroy(__platchecks_list);
