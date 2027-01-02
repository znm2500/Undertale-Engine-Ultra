if (_ps != -1) part_system_destroy(_ps);
if (_p != -1) part_type_destroy(_p);
if (surface_exists(_surface)) surface_free(_surface);
if (instance_exists(_inst)) instance_destroy(_inst);
