depth = DEPTH_BATTLE.BOARD;

_surface = -1;
_surface_bg = -1;
_surface_board_extra = -1;
_surface_board_cover = -1;
_surface_mask = -1;

// 保留 Draw 事件的提交顺序。直接操作 _surface 的自定义绘制可关闭批处理。
batch_bones = true;
_collect_bones = false;
_bone_queue = [];
_bone_count = 0;
_flush_bones = function() {
    if (_bone_count == 0) return;
    var _shader = shader_current();
    if (_shader != -1) shader_reset();
    gpu_push_state();
    gpu_set_blendenable(true);
    gpu_set_blendmode(bm_normal);
    surface_set_target(_surface);
    for (var i = 0; i < _bone_count; i++) {
        with (_bone_queue[i]) draw_self();
    }
    surface_reset_target();
    gpu_pop_state();
    if (_shader != -1) shader_set(_shader);
    _bone_count = 0;
};

x = BATTLE_BOARD.X;
y = BATTLE_BOARD.Y;

up = BATTLE_BOARD.UP;
down = BATTLE_BOARD.DOWN;
left = BATTLE_BOARD.LEFT;
right = BATTLE_BOARD.RIGHT;

angle = 0;
color_bg = c_black;
alpha_bg = 0;
color_frame = c_white;
mainboard = noone;
edge = !global.classic_ui;
alpha_frame = 1;
_angle = 0;
global.boards_array = array_create(0);
global.boards_controller_array = array_create(0);
global.board_uid = 0;
func_boardsort = function(a, b) {
    if (a.board_depth == b.board_depth) return sign(a.board_number - b.board_number);
    return sign(b.board_depth - a.board_depth);
};
event_user(5);
