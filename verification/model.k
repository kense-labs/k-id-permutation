import std;
import id_permutation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let ns:    i64[8] = [-2, -1, 0, 1, 2, 5, 8, 33];
    let seeds: u64[2] = [1, 987654321];
    for ni in 8 {
        for si in 2 {
            let n = ns[ni];
            let sd = seeds[si];
            var orig = id_permutation::PermBuf { .. };
            var cur = id_permutation::PermBuf { .. };
            let fill_n = if n > 0 && n <= 32 { n } else { 0 };
            for i in fill_n { orig.items[i] = i * 3 + 1; cur.items[i] = i * 3 + 1; }
            let want = n >= 0 && n <= 32;
            let rc = id_permutation::shuffle_items(cur, n, sd);
            var ok = true;
            if want {
                if rc != 0 || cur.len != n || !id_permutation::is_valid_permutation(orig, cur, n) { ok = false; }
            } else {
                if rc == 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
