namespace ffi_lua;

import std;
import .internal.ffi_lua_core;

struct LuaStack {
    cap:  i64     = 8,
    top:  i64     = 0,
    tags: i64[16] = [0; 16],
    vals: i64[16] = [0; 16],
}

struct PushResult {
    ok:    bool = false,
    rc:    i64  = 0,
    index: i64  = 0,
}

inline fn lua_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid Lua value type tag"; }
    return "Lua stack overflow";
}

inline fn push_value(s: LuaStack&, tag: i64, val: i64) -> PushResult {
    if !ffi_lua_core::valid_lua_tag(tag) {
        return PushResult { ok: false, rc: 1, index: s.top };
    }
    if s.top >= s.cap {
        return PushResult { ok: false, rc: 2, index: s.top };
    }
    s.tags[(s.top) & 15] = tag;
    s.vals[(s.top) & 15] = val;
    s.top += 1;
    return PushResult { ok: true, rc: 0, index: s.top };
}

inline fn pop_values(s: LuaStack&, n: i64) -> bool {
    if n < 0 || n > s.top { return false; }
    s.top -= n;
    return true;
}
