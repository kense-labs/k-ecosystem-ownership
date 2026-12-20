namespace ecosystem_ownership;

import std;
import .internal.ecosystem_ownership_core;

struct OwnerRegistry {
    count:  i64     = 0,
    repos:  i64[16] = [0; 16],
    owners: i64[16] = [0; 16],
}

struct OwnerResult {
    ok:       bool = false,
    rc:       i64  = 0,
    owner_id: i64  = 0,
}

fn ownership_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_repo_or_owner_id"; }
    if rc == 2 { return "duplicate_repo_ownership_rejected"; }
    return "repo_owner_not_found";
}

fn register_owner(reg: OwnerRegistry&, repo_id: i64, owner_id: i64) -> i64 {
    if repo_id <= 0 || owner_id <= 0 || reg.count >= 16 { return 1; }
    if ecosystem_ownership_core::find_repo(reg.repos[..], reg.count, repo_id) >= 0 { return 2; }
    reg.repos[reg.count] = repo_id;
    reg.owners[reg.count] = owner_id;
    reg.count += 1;
    return 0;
}

fn find_owner(reg: OwnerRegistry&, repo_id: i64) -> OwnerResult {
    if repo_id <= 0 {
        return OwnerResult { ok: false, rc: 1, .. };
    }
    let idx = ecosystem_ownership_core::find_repo(reg.repos[..], reg.count, repo_id);
    if idx < 0 {
        return OwnerResult { ok: false, rc: 3, .. };
    }
    return OwnerResult { ok: true, rc: 0, owner_id: reg.owners[idx] };
}
