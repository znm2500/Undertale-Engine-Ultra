function Battle_GetEnemyHp(enemy_slot) {
    if (!instance_exists(Battle_GetEnemy(enemy_slot))) return 0;
    return battle._enemy_hp[enemy_slot];
}

function Battle_GetEnemyHpMax(enemy_slot) {
    if (!instance_exists(Battle_GetEnemy(enemy_slot))) return 0;
    return battle._enemy_hp_max[enemy_slot];
}

/// 初始化时可同时设置上限，例如 Battle_SetEnemyHp(_enemy_slot, 60, 60)。
/// 省略第三个参数只改变当前 HP。
function Battle_SetEnemyHp(enemy_slot, hp, hp_max = undefined) {
    if (!instance_exists(Battle_GetEnemy(enemy_slot))) return false;
    if (!is_undefined(hp_max)) {
        battle._enemy_hp_max[enemy_slot] = max(1, round(hp_max));
    }
    battle._enemy_hp[enemy_slot] = clamp(round(hp), 0, battle._enemy_hp_max[enemy_slot]);
    return true;
}
