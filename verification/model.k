import std;
import cli_progress from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 100 { let n = i / 10; let x = i % 10; var b = cli_progress::Bar { n, 5, .. }; var out: u8[>..] = []; let ok = cli_progress::update_bar(b, x, true, out);
        law(i, n > 0 && x <= n, ok, if ok { b.current == x && b.done == (x == n) && out.len > 0 } else { b.current == 0 && !b.done && out.len == 0 }); }
}
