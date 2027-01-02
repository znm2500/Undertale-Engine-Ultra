///@desc End
event_inherited();
var TIME=30;
Anim_Create(id,"image_xscale",0,0,1,-1,TIME);
Anim_Create(id,"image_alpha",0,0,1,-1,TIME);
alarm[1]=TIME / global.delta_time_factor;
