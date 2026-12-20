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

    assert(ecosystem_ownership::register_owner(reg, 0, 7) == 1);
    let e1 = ecosystem_ownership::find_owner(reg, 0);
    assert(!e1.ok && e1.rc == 1);
    assert(ecosystem_ownership::ownership_diagnostic(0) == "ok");
    assert(ecosystem_ownership::ownership_diagnostic(1) == "invalid_repo_or_owner_id");
    assert(ecosystem_ownership::ownership_diagnostic(2) == "duplicate_repo_ownership_rejected");
    print("E2E OK");
}
