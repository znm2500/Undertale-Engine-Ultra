function Battle_End() {
	// 从标题直接进入的练习战没有经过 Encounter_Start。
	var room_return=Storage_GetTempGeneral().Get(FLAG_TEMP_BATTLE_ROOM_RETURN,room_logo);
	if(!room_exists(room_return)){
		show_message($"Room to return doesn't exist: {room_return}!");
		return false;
	}
	
	fader.alpha=1;
	room_goto(room_return);
	Fader_Fade(-1,0,20);
	BGM_Resume(0);
	BGM_SetVolume(0,0);
	BGM_SetVolume(0,1,50);
	return true;
}
