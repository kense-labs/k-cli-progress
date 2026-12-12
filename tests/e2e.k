import std;
import cli_progress from "..";

fn main() {
    var b = cli_progress::Bar { 4, 4, .. }; var out: u8[>..] = []; assert(cli_progress::update_bar(b, 1, false, out) && out.len == 0);
    assert(!cli_progress::update_bar(b, 0, true, out) && cli_progress::update_bar(b, 4, false, out) && out[..] == "[####] 4/4\n" && !cli_progress::update_bar(b, 4, false, out));
    print("E2E OK");
}
