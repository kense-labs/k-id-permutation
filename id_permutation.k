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

inline fn fill_identity(buf: PermBuf&, n: i64) -> i64 {
    if n < 0 || n > 32 { return 1; }
    buf.len = n;
    for i in 0..n { buf.items[i] = i; }
    return 0;
}

inline fn is_identity(buf: PermBuf&, n: i64) -> bool {
    if n < 0 || n > 32 || buf.len < n { return false; }
    for i in 0..n {
        if buf.items[i] != i { return false; }
    }
    return true;
}

inline fn reverse_items(buf: PermBuf&, n: i64) -> i64 {
    if n < 0 || n > 32 { return 1; }
    buf.len = n;
    var lo: i64 = 0;
    var hi: i64 = n - 1;
    while lo < hi {
        let tmp = buf.items[lo];
        buf.items[lo] = buf.items[hi];
        buf.items[hi] = tmp;
        lo += 1;
        hi -= 1;
    }
    return 0;
}

inline fn next_permutation(buf: PermBuf&, n: i64) -> bool {
    if n < 2 || n > 32 { return false; }
    var i = n - 2;
    while i >= 0 && buf.items[i] >= buf.items[i + 1] {
        i -= 1;
    }
    if i < 0 { return false; }
    var j = n - 1;
    while buf.items[j] <= buf.items[i] {
        j -= 1;
    }
    let tmp = buf.items[i];
    buf.items[i] = buf.items[j];
    buf.items[j] = tmp;
    var lo = i + 1;
    var hi = n - 1;
    while lo < hi {
        let t = buf.items[lo];
        buf.items[lo] = buf.items[hi];
        buf.items[hi] = t;
        lo += 1;
        hi -= 1;
    }
    return true;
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
