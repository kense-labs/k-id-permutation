namespace id_permutation_core;
import std;

inline fn splitmix64(state: u64&) -> u64 {
    state += 0x9e3779b97f4a7c15;
    var z = state;
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9;
    z = (z ^ (z >> 27)) * 0x94d049bb133111eb;
    return z ^ (z >> 31);
}

inline fn same_multiset(a: const i64[32]&, b: const i64[32]&, n: i64) -> bool {
    if n < 0 || n > 32 { return false; }
    var used: u64 = 0;
    for i in 0..n {
        let ai = a[i];
        var matched = false;
        for j in 0..n {
            let bit: u64 = (1 as u64) << (j as u64);
            if (used & bit) == 0 && b[j] == ai {
                used |= bit;
                matched = true;
                break;
            }
        }
        if !matched { return false; }
    }
    return true;
}
