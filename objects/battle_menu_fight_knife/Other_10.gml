///@desc Anim
if(Battle_GetMenuFightDamage()>=0 && instance_exists(_target_enemy) && Battle_GetEnemy(_target_slot)==_target_enemy){
	var X=Battle_GetEnemyCenterPosX(_target_slot);
	var Y=Battle_GetEnemyCenterPosY(_target_slot);
	instance_create_depth(X,Y,0,battle_menu_fight_anim_knife);
}
