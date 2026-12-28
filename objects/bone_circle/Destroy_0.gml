for (var i = 0; i < array_length(bone); i++) {
    if (instance_exists(bone[i])) instance_destroy(bone[i]);
}
