if (point_at == 1) {
    if (x != xprevious || y != yprevious) {
        angle = point_direction(xprevious, yprevious, x, y) + angle_offset;
    }
}
if(follow){
    _angle += rotate;
    angle = _angle + follow_angle;}
else
	angle += rotate;
image_angle = angle;
switch(type)
{
    case 0:
        image_blend = c_white;
        break;
    case 1:
        image_blend = make_color_rgb(20,196,255);
        break;
    case 2:
        image_blend = make_color_rgb(248,148,29);
        break;
    case 3:
        image_blend = make_color_rgb(0, 255, 0);
        break;
    case 4:
        image_blend = c_yellow;
        break;
}

if (!out) {
    // 只合并默认层的普通骨头，其他弹幕保留原来的即时绘制路径。
    if (object_index == battle_bullet_bone && depth == DEPTH_BATTLE.BULLET
        && battle_board._collect_bones && shader_current() == -1
        && gpu_get_blendenable() && gpu_get_blendmode() == bm_normal
        && surface_get_target() == application_surface) {
        battle_board._bone_queue[battle_board._bone_count++] = id;
    } else {
        if (depth != DEPTH_BATTLE.BULLET) depth = DEPTH_BATTLE.BULLET;
        surface_set_target(Battle_GetBoardSurface());
        draw_self();
        surface_reset_target();
    }
} else {
    if (depth != DEPTH_BATTLE.BULLET_OUTSIDE_LOW) depth = DEPTH_BATTLE.BULLET_OUTSIDE_LOW;
    draw_self();
}
