namespace ecosystem_ownership_core;

import std;

inline fn find_repo(repos: const i64[:], n: i64, rid: i64) -> i64 {
    let lim = if n < repos.len { n } else { repos.len };
    for i in 0..lim {
        if repos[i] == rid { return i; }
    }
    return -1;
}
