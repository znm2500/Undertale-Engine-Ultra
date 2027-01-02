if(bar_visible && damage>0 && bar_hp_max>0){
	var fill=round(bar_width*clamp(_bar_hp/bar_hp_max,0,1));
	draw_sprite_ext(spr_pixel,0,xstart-bar_width/2,ystart+18,bar_width,13,0,c_dkgray,alpha);
	if(fill>0) draw_sprite_ext(spr_pixel,0,xstart-bar_width/2,ystart+18,fill,13,0,c_lime,alpha);
}

if(damage<=0){
	draw_sprite_ext(spr_battle_damage_miss,0,xstart,round(y),1,yscale*alpha,0,c_gray,alpha);
}else{
	var STR=string(damage);
	var LEN=string_length(STR);
	var SPR_W=sprite_get_width(spr_battle_damage);
	var draw_x=round(x-(LEN-1)*(SPR_W+1)/2);
	var proc=1;
	repeat(LEN){
		draw_sprite_ext(spr_battle_damage,real(string_char_at(STR,proc)),draw_x,round(y),1,yscale*alpha,0,color,alpha);
		draw_x+=SPR_W+1;
		proc+=1;
	}
}
