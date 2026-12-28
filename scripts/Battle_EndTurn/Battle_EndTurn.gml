function Battle_EndTurn() {
	if(Battle_GetState()==BATTLE_STATE.IN_TURN){
		Battle_SetTurnNumber(Battle_GetTurnNumber()+1);
	
		/*var LAST=Battle_ConvertMenuChoiceEnemyToEnemySlot(Battle_GetMenuChoiceEnemy());
		var proc=0;
		repeat(3){
			if(proc!=LAST){
				Battle_CallEnemyEvent(BATTLE_ENEMY_EVENT.TURN_END,proc);
			}
			proc+=1;
		}*/
		Battle_CallEnemyEvent(BATTLE_ENEMY_EVENT.TURN_END);
	
		if(instance_exists(battle_turn)){
			with(battle_turn){
				event_user(BATTLE_TURN_EVENT.TURN_END);
			}
		}
	
		if(instance_exists(battle_bullet)){
			with(battle_bullet){
				event_user(BATTLE_BULLET_EVENT.TURN_END);
			}
		}
	
		// 骨墙预警框不继承 battle_bullet，提前结束时也要清掉预警和延迟效果。
		with (bone_box) instance_destroy();
		with (bone_box_round) instance_destroy();
		__Anim_PruneMissingInstances();
		with (shaker) {
			if (!object_exists(target) && !instance_exists(target)) instance_destroy();
		}
		Battle_GotoNextState();
		return true;
	}else{
		return false;
	}


}
