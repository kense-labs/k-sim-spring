namespace sim_spring_core;

import std;

inline fn spring_energy(k: i64, disp: i64) -> i64 {
    return (k * disp * disp) / 2;
}
