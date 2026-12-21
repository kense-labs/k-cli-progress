namespace cli_progress;

import std;

struct Bar { total: i64, width: i64, current: i64 = 0, done: bool = false }
inline fn update_bar(b: Bar&, value: i64, tty: bool, out: u8[>..]&) -> bool {
    if b.done || b.total <= 0 || b.total > 1000000000000000 || value < b.current || value > b.total || b.width < 1 || b.width > 256 { return false; }
    b.current = value; b.done = value == b.total;
    if tty || b.done {
        if tty { out.push(13); } out.push('['); let filled = value * b.width / b.total;
        for j in b.width { out.push(if j < filled { '#' } else { '-' }); } format(out, "] ", value, "/", b.total);
        if b.done { out.push(10); } }
    return true;
}
