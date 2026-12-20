namespace ecosystem_ownership_core;

import std;

fn find_repo(repos: const i64[:], n: i64, rid: i64) -> i64 {
    for i in 0..n {
        if repos[i] == rid { return i; }
    }
    return -1;
}
