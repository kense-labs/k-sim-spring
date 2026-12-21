namespace sim_spring;

import std;
import .internal.sim_spring_core;

struct SpringState {
    pos:       i64 = 10,
    rest_pos:  i64 = 0,
    vel:       i64 = 2,
    stiffness: i64 = 5,
    damping:   i64 = 3,
}

struct SpringForce {
    ok:               bool = false,
    rc:               i64  = 0,
    force:            i64  = 0,
    potential_energy: i64  = 0,
}

inline fn spring_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_spring_or_damping"; }
    return "unknown_error";
}

inline fn spring_force(req: SpringState&) -> SpringForce {
    if req.stiffness < 0 || req.damping < 0 {
        return SpringForce { ok: false, rc: 1, .. };
    }
    let disp = req.pos - req.rest_pos;
    let force = -req.stiffness * disp - req.damping * req.vel;
    return SpringForce { ok: true, rc: 0, force: force, potential_energy: sim_spring_core::spring_energy(req.stiffness, disp) };
}
