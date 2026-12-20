import std;
import sim_spring from "..";

fn main() {
    var s = sim_spring::SpringState { pos: 10, rest_pos: 0, vel: 2, stiffness: 5, damping: 3 };
    let r = sim_spring::spring_force(s);
    assert(r.ok && r.force == -56 && r.potential_energy == 250);

    var bad = sim_spring::SpringState { pos: 0, rest_pos: 0, vel: 0, stiffness: -1, damping: 1 };
    let e = sim_spring::spring_force(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_spring::spring_diagnostic(e.rc) == "negative_spring_or_damping");
    assert(sim_spring::spring_diagnostic(0) == "ok");
    assert(sim_spring::spring_diagnostic(1) == "negative_spring_or_damping");
    assert(sim_spring::spring_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
