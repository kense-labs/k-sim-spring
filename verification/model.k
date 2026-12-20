import std;
import sim_spring from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ks: i64[2] = [-1, 5];
    let vs: i64[2] = [0, 4];
    let ps: i64[2] = [0, 10];
    for ki in 0..2 {
        for vi in 0..2 {
            for pi in 0..2 {
                let k = ks[ki];
                let v = vs[vi];
                let p = ps[pi];
                var s = sim_spring::SpringState { pos: p, rest_pos: 0, vel: v, stiffness: k, damping: 3 };
                let res = sim_spring::spring_force(s);
                let exp = k >= 0;
                let exp_f = -k * p - 3 * v;
                let post = if exp {
                    res.rc == 0 && res.force == exp_f && (p != 0 || v != 0 || res.force == 0)
                } else {
                    res.rc > 0 && res.force == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
