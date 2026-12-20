import std;
import ecosystem_ownership from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let reg_ids: const i64[4] = [0, 10, 20, 30];
    let q_ids:   const i64[4] = [0, 10, 20, 99];
    for ri in 0..4 {
        for qi in 0..4 {
            var reg = ecosystem_ownership::OwnerRegistry { .. };
            ecosystem_ownership::register_owner(reg, 10, 101);
            let rrc = ecosystem_ownership::register_owner(reg, reg_ids[ri], 202);
            let reg_ok = reg_ids[ri] > 0 && reg_ids[ri] != 10;
            let f = ecosystem_ownership::find_owner(reg, q_ids[qi]);
            let f_ok = q_ids[qi] == 10 || (reg_ok && q_ids[qi] == reg_ids[ri]);
            let exp = reg_ok && f_ok;
            let act = (rrc == 0) && f.ok;
            let post = if exp { f.owner_id == (if q_ids[qi] == 10 { 101 } else { 202 }) } else { !act && reg.owners[0] == 101 };
            law(idx, exp, act, post);
            idx += 1;
        }
    }
}
