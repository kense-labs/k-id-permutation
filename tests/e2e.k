import std;
import id_permutation from "..";

fn main() {
    var orig = id_permutation::PermBuf { len: 6, .. };
    var a = id_permutation::PermBuf { len: 6, .. };
    var b = id_permutation::PermBuf { len: 6, .. };
    for i in 6 { orig.items[i] = i + 1; a.items[i] = i + 1; b.items[i] = i + 1; }
    // 01: deterministic shuffle preserves exact multiset
    assert(id_permutation::shuffle_items(a, 6, 12345) == 0);
    assert(id_permutation::shuffle_items(b, 6, 12345) == 0);
    assert(id_permutation::is_valid_permutation(orig, a, 6));
    for i in 6 { assert(a.items[i] == b.items[i]); }

    // 02: out of bounds length rejected
    let rc_oob = id_permutation::shuffle_items(a, 33, 1);
    assert(rc_oob == 1 && id_permutation::permutation_diagnostic(rc_oob) == "permutation length out of 0..32");

    // 03: empty permutation n=0 succeeds cleanly
    var empty = id_permutation::PermBuf { .. };
    assert(id_permutation::shuffle_items(empty, 0, 99) == 0 && empty.len == 0);

    // 04: fill_identity, is_identity, reverse_items, next_permutation
    var p = id_permutation::PermBuf { .. };
    assert(id_permutation::fill_identity(p, 3) == 0 && id_permutation::is_identity(p, 3));
    assert(id_permutation::next_permutation(p, 3) && p.items[0] == 0 && p.items[1] == 2 && p.items[2] == 1);
    assert(id_permutation::reverse_items(p, 3) == 0 && p.items[0] == 1 && p.items[1] == 2 && p.items[2] == 0);
    assert(id_permutation::fill_identity(p, 3) == 0 && id_permutation::reverse_items(p, 3) == 0);
    assert(!id_permutation::next_permutation(p, 3));
    print("E2E OK");
}
