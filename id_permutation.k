namespace id_permutation;
import std;
import .internal.id_permutation_core;

struct PermBuf {
    len:   i64     = 0,
    items: i64[32] = [0; 32],
}

inline fn permutation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "permutation length out of 0..32";
}

inline fn shuffle_items(buf: PermBuf&, n: i64, seed: u64) -> i64 {
    if n < 0 || n > 32 {
        return 1;
    }
    buf.len = n;
    var st = seed;
    var i = n - 1;
    while i > 0 {
        let rnd = id_permutation_core::splitmix64(st);
        let j = (rnd % ((i + 1) as u64)) as i64;
        let tmp = buf.items[i];
        buf.items[i] = buf.items[j];
        buf.items[j] = tmp;
        i -= 1;
    }
    return 0;
}

inline fn is_valid_permutation(before: PermBuf&, after: PermBuf&, n: i64) -> bool {
    return id_permutation_core::same_multiset(before.items, after.items, n);
}
