// 默认遭遇 0 的 battle_enemy_test。各段分别放入标题所示事件。
window.EXAMPLES.push({
  id: "ex_gb_windmill", title: "大风车 · 龙骨炮沿圆周依次开火", level: "进阶",
  scene: "第一门炮从房间右侧飞入，转过半圈对准框心。后续炮位每次逆时针推进 18°。前一门刚开火，下一门已经就位，光束沿圆周依次扫过。",
  api: ["Battle_MakeGB", "Battle_SetTurnInfo", "Battle_GetState"],
  code: [
    { t: "大风车 · 从框底出发，跟着光束逆时针绕行", lang: "img", b: "img/ex5-gb-windmill.gif" },
    { t: "放在哪个物体里", lang: "note", b:
      `在默认遭遇 0 的 battle_enemy_test 中，用下面的 User Event 8 替换创建 turn_test 的语句。另加 User Event 10、普通 Step 和 Draw End。
实录用预设走位展示躲法。自己运行时，等第一束光横穿框心，再从下往右、往上绕。所有光束都穿过圆心，尽量留在外侧。` },
    { t: "User Event 8 · 四边各 65，框内 130 × 130", lang: "gml", b: `Battle_SetTurnInfo(BATTLE_TURN.TIME, GAME_FPS * 6);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_X, 320);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_Y, 240);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 65);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 65);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 65);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 65);` },
    { t: "User Event 10 · 把灵魂放在第一束光下方", lang: "gml", b: `battle_soul.x = battle_board.x;
battle_soul.y = battle_board.y + 54;
gb_time = 0;
gb_next = 0;` },
    { t: "Step · 每 12 帧放一门，20 门绕一圈", lang: "gml", b: `if (Battle_GetState() != BATTLE_STATE.IN_TURN) exit;

if (gb_next < 240 && gb_time >= gb_next) {
    var _a = gb_next * 1.5;
    var _cx = battle_board.x;
    var _cy = battle_board.y;

    // 起点和炮位共用一个角度，炮身沿半径向内飞。
    var _sx = _cx + lengthdir_x(500, _a);
    var _sy = _cy + lengthdir_y(500, _a);
    var _x = _cx + lengthdir_x(230, _a);
    var _y = _cy + lengthdir_y(230, _a);

    // 起初朝外，入场时转向圆心。把光束画在灵魂后面。
    var _gb = Battle_MakeGB(_sx, _sy, _x, _y, _a, _a + 180,
                            2, 2, 0, 47, 10, 30);
    _gb.depth = DEPTH_BATTLE.BULLET_OUTSIDE_LOW;
    gb_next += 12;
}
gb_time += global.delta_time_factor;` },
    { t: "Draw End · 让血条和四个按钮始终可读", lang: "gml", b: `if (Battle_GetState() != BATTLE_STATE.IN_TURN) exit;

// 让光束在底栏渐暗，左右多留 16 像素给震屏。
draw_primitive_begin(pr_trianglestrip);
draw_vertex_color(-16, 358, c_black, 0);
draw_vertex_color(room_width + 16, 358, c_black, 0);
draw_vertex_color(-16, 400, c_black, 0.8);
draw_vertex_color(room_width + 16, 400, c_black, 0.8);
draw_vertex_color(-16, room_height + 16, c_black, 0.8);
draw_vertex_color(room_width + 16, room_height + 16, c_black, 0.8);
draw_primitive_end();
with (battle_ui) event_perform(ev_draw, ev_draw_normal);
with (battle_button) event_perform(ev_draw, ev_draw_normal);` },
    { t: "炮位和炮口各用哪个角度", lang: "note", b:
      `第一门的 _a 是 0°，从 (820, 240) 飞到 (550, 240)，同时由朝右转到朝左。第二门的 _a 是 18°，炮口转到 198°。每门炮各转半圈，连起来才是整圈扫射。
640 × 480 的房间从中心到角落是 400 像素。起点半径 500 足够让两倍大的炮身从画外出现。就位半径 230 让炮口离框更远，经过正上方和正下方时，部分炮身会留在画外。` },
    { t: "怎样调出连续的扫射", lang: "note", b:
      `每 12 帧推进 12 × 1.5 = 18°，20 门刚好一圈。把 1.5 改为 −1.5 可以反转排布方向。炮口始终用 _a + 180 指向圆心。
两个 2 是横纵缩放，0 选白光。最后三项依次是到位后等待 47 帧、光束维持 10 帧、入场 30 帧。算上引擎的 8 帧蓄力，首炮约在第 85 帧开火，末炮约在第 313 帧开火，余下时间留给光束淡出。` },
    { t: "为什么还要写 Draw End", lang: "note", b:
      `默认战斗 UI 比框外弹幕更早绘制。Draw End 用渐变压暗画面底部，再调用 battle_ui 和 battle_button 自己的 Draw 事件，血量和按钮状态会随战斗更新。这段只处理显示，省略它时光束仍会发射，但可能盖住底栏。` }
  ]
});
