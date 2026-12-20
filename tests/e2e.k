import std;
import ffi_lua from "..";

fn main() {
    var s = ffi_lua::LuaStack { cap: 2, .. };
    let p1 = ffi_lua::push_value(s, 3, 99);
    let p2 = ffi_lua::push_value(s, 2, 1);
    assert(p1.ok && p1.index == 1 && p2.ok && p2.index == 2);

    let ov = ffi_lua::push_value(s, 3, 5);
    assert(!ov.ok && ov.rc == 2);
    assert(ffi_lua::lua_diagnostic(ov.rc) == "Lua stack overflow");

    assert(ffi_lua::pop_values(s, 2) && s.top == 0);
    let e1 = ffi_lua::push_value(s, 99, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
