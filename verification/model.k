import std;
import ffi_lua from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cur in 0..4 {
        for tag in 0..6 {
            var s = ffi_lua::LuaStack { cap: 3, top: cur, .. };
            let exp = tag >= 1 && tag <= 4 && cur < 3;
            let r = ffi_lua::push_value(s, tag, 42);
            let post = if exp {
                r.rc == 0 && r.index == cur + 1 && s.top == cur + 1 && s.tags[cur] == tag && s.vals[cur] == 42
            } else {
                r.rc > 0 && s.top == cur
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
