import std;
import ecosystem_ownership from "..";

fn main() {
    var reg = ecosystem_ownership::OwnerRegistry { .. };
    assert(ecosystem_ownership::register_owner(reg, 100, 7) == 0);
    assert(ecosystem_ownership::register_owner(reg, 100, 9) == 2);
    let r = ecosystem_ownership::find_owner(reg, 100);
    assert(r.ok && r.owner_id == 7);

    let miss = ecosystem_ownership::find_owner(reg, 999);
    assert(!miss.ok && miss.rc == 3);
    assert(ecosystem_ownership::ownership_diagnostic(miss.rc) == "repo_owner_not_found");
    print("E2E OK");
}
