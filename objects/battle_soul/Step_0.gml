var STATE = Battle_GetState();
if (STATE == BATTLE_STATE.TURN_PREPARATION || STATE == BATTLE_STATE.IN_TURN) {
    if (follow_board) {
        x += battle_board.x - battle_board.xprevious;
        y += battle_board.y - battle_board.yprevious;
    }

    while (position_meeting(x + sprite_width / 2, y, block)) {
        x -= 0.01;
    }
    while (position_meeting(x - sprite_width / 2, y, block)) {
        x += 0.01;
    }
    while (position_meeting(x, y + sprite_height / 2, block)) {
        y -= 0.01;
    }
    while (position_meeting(x, y - sprite_height / 2, block)) {
        y += 0.01;
    }
}
if (STATE == BATTLE_STATE.IN_TURN && !global.classic_ui) {
    var _light = Input_IsHeld(INPUT.CANCEL) ? 1 : 0;
    if (index != _light || (light_size != _light && !Anim_IsExists(id, "light_size"))) {
        index = _light;
        Anim_Destroy(id, "light_size");
        if (light_size != _light) Anim_CreateTarget(id, "light_size", 0, 0, light_size, _light, 5);
    }
}

//无敌时间闪烁
if (_inv > 0) {
    _inv -= 1 * global.delta_time_factor;
    if (image_speed == 0) {
        image_speed = (1 / 2) * global.delta_time_factor;
        image_index = 1;
    }
} else {
    if (image_speed != 0) {
        image_speed = 0;
        image_index = 0;
    }
}
