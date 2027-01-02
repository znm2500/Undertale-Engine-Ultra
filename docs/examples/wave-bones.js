// 默认遭遇 0 的 battle_enemy_test。各段分别放入标题所示事件。
window.EXAMPLES.push({
  id: "ex_wave_bones", title: "波浪骨 · 让缺口沿正弦曲线移动", level: "进阶",
  scene: "从左边送入一对对竖骨。上骨伸长多少，下骨就缩短多少。两排骨尖之间的通道等宽，整条波浪向右平移。",
  api: ["Battle_MakeBoneTwoV", "Battle_SetTurnInfo", "Battle_GetState"],
  code: [
    { t: "波浪骨 · 看左侧即将到来的缺口，贴着中线上下躲避", lang: "img", b: "img/ex4-wave-bones.gif" },
    { t: "放在哪个物体里", lang: "note", b:
      `打开默认遭遇 0 的 battle_enemy_test，替换 User Event 8 里创建 turn_test 的那一行。再添加 User Event 10 和普通 Step，分别填入下面的代码。
实录用预设走位展示躲法。自己运行时，按上、下键跟着缺口走。` },
    { t: "User Event 8 · 准备 448 × 180 的战斗框", lang: "gml", b: `Battle_SetTurnInfo(BATTLE_TURN.TIME, GAME_FPS * 6);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_X, 320);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_Y, 240);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 224);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 224);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 90);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 90);` },
    { t: "User Event 10 · 灵魂居中，第一对骨头从中线开始", lang: "gml", b: `battle_soul.x = battle_board.x;
battle_soul.y = battle_board.y;
wave_time = 0;
wave_next = 0;` },
    { t: "Step · 每 6 帧生成一对，每帧向右移动 4 像素", lang: "gml", b: `if (Battle_GetState() != BATTLE_STATE.IN_TURN) exit;

// 用预定的发射帧采样，已经生成的骨头只向右移动。
if (wave_next < 234 && wave_time >= wave_next) {
    var _x = battle_board.x - battle_board.left - 8;
    var _offset = 30 * sin(wave_next / 12);
    var _y = battle_board.y + _offset;
    Battle_MakeBoneTwoV(_x, _y, 4, 0, 0, 0, 44, 1);
    wave_next += 6;
}
wave_time += global.delta_time_factor;` },
    { t: "为什么只算一次偏移就够了", lang: "note", b:
      `Battle_MakeBoneTwoV 把第二个参数当作缺口中心。框的上下各有 90 像素，减去上下各自预留的 44，得到基准骨长 46。上骨长 46 + _offset，下骨长 46 − _offset。
第 0 帧，两根都长 46。第 18 帧，偏移接近 30，上骨约长 76，下骨约长 16。屏幕 Y 轴向下，所以缺口在中线下方。再过约半个周期，长短互换。` },
    { t: "分别调整骨头间距和通道宽度", lang: "note", b:
      `横向间距由横速和发射间隔决定。每 6 帧发一对，相邻两列骨头的中心相距 4 × 6 = 24 像素。保持横速为 4，把 wave_next += 6 改成 wave_next += 5，间距就会缩到 20 像素。
上下通道由第 7 个参数 gap 控制。这里填 44，骨头两端还会占去一部分空间。想再宽一点可以填 48，注意振幅加 gap 要小于半高 90。
波形由 sin(wave_next / 12) 决定。一个周期约为 2π × 12 ≈ 75 帧，波长约 302 像素。只改发射间隔，波长和移动速度保持不变。` },
    { t: "什么时候停发", lang: "note", b:
      `一共 39 对，最后一对在第 228 帧出现。从左边界外 8 像素走到右边界需要 (448 + 8) ÷ 4 = 114 帧，最后一对在第 342 帧左右到达右边界，留出约 18 帧收尾。加宽战斗框或减小横速时，要给最后一对多留些时间。` }
  ]
});
