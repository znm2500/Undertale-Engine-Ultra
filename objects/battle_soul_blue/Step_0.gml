event_inherited();

var _target = undefined;
switch (dir) {
    case 0:   _target = 90;  break;
    case 90:  _target = 180; break;
    case 180: _target = -90; break;
    case 270: _target = 0;   break;
}
if (!is_undefined(_target)) {
    if (_gravity_angle != _target) {
        _gravity_angle = _target;
        Anim_Destroy(id, "image_angle");
        if (!global.classic_ui && image_angle != _target) {
            Anim_CreateTarget(id, "image_angle", ANIM_TWEEN.CUBIC, ANIM_EASE.OUT, image_angle, _target, 10);
        }
    }
    if (global.classic_ui) image_angle = _target;
}

if (Battle_GetState() == BATTLE_STATE.IN_TURN && moveable) {
    var _base_speed = Player_GetSpdTotal();
    var SPD = _base_speed;
    SPD = (Input_IsHeld(INPUT.CANCEL) ? SPD / 2 : SPD);

    var dtf = delta_time / 1000000 * GAME_FPS;

    if (move < 0) {
        move += gravity_jump * dtf;
    }

    if (Input_IsHeld(INPUT.LEFT)) {
        switch (dir) {
            case 0:
                if (jump_state == 0) {
                    move = -jump_speed;
                    jump_state = 1;
                }
                break;
            case 90:
            case 270:
                repeat(5 * SPD) {
                    if (!position_meeting(x - sprite_width / 2, y, block)) {
                        x -= _base_speed / 10 * global.delta_time_factor;
                    } else {
                        x = xprevious;
                    }
                }
                break;
        }
    }

    if (Input_IsHeld(INPUT.RIGHT)) {
        switch (dir) {
            case 180:
                if (jump_state == 0) {
                    move = -jump_speed;
                    jump_state = 1;
                }
                break;
            case 90:
            case 270:
                repeat(5 * SPD) {
                    if (!position_meeting(x + sprite_width / 2, y, block)) {
                        x += _base_speed / 10 * global.delta_time_factor;
                    } else {
                        x = xprevious;
                    }
                }
                break;
        }
    }

    if (Input_IsHeld(INPUT.UP)) {
        switch (dir) {
            case 270:
                if (jump_state == 0) {
                    move = -jump_speed;
                    jump_state = 1;
                }
                break;
            case 0:
            case 180:
                repeat(5 * SPD) {
                    if (!position_meeting(x, y - sprite_height / 2, block)) {
                        y -= _base_speed / 10 * global.delta_time_factor;
                    } else {
                        y = yprevious;
                    }
                }
                break;
        }
    }

    if (Input_IsHeld(INPUT.DOWN)) {
        switch (dir) {
            case 90:
                if (jump_state == 0) {
                    move = -jump_speed;
                    jump_state = 1;
                }
                break;
            case 0:
            case 180:
                repeat(5 * SPD) {
                    if (!position_meeting(x, y + sprite_height / 2, block)) {
                        y += _base_speed / 10 * global.delta_time_factor;
                    } else {
                        y = yprevious;
                    }
                }
                break;
        }
    }

    switch (dir) {
        case 0:   x += move * dtf; break;
        case 90:  y -= move * dtf; break;
        case 180: x -= move * dtf; break;
        case 270: y += move * dtf; break;
    }
}
