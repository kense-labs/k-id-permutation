namespace id_permutation_core;
import std;

inline fn splitmix64(state: u64&) -> u64 {
    state += 0x9e3779b97f4a7c15;
    var z = state;
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9;
    z = (z ^ (z >> 27)) * 0x94d049bb133111eb;
    return z ^ (z >> 31);
}

inline fn same_multiset(a: i64[32], b: i64[32], n: i64) -> bool {
    var used: bool[32] = [false; 32];
    for i in n {
        var matched = false;
        for j in n {
            if !used[j] && b[j] == a[i] {
                used[j] = true;
                matched = true;
                break;
            }
        }
        if !matched { return false; }
    }
    return true;
}
