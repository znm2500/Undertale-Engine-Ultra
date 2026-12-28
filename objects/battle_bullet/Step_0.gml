if (place_meeting(x, y, battle_soul)) {
    Battle_CallSoulEventBulletCollision();
}

if (type == 4) {
    var obj = instance_place(x, y, battle_soul_yellow_bullet);
    if (obj != noone) {
        instance_destroy(obj);
        instance_destroy();
        exit;
    }
}
if(path_function!=noone){
path_function();
}
