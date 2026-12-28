for (var i = 0; i < array_length(b); i++) {
    if (instance_exists(b[i])) instance_destroy(b[i]);
}
