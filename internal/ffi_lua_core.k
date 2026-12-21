namespace ffi_lua_core;

import std;

// 1=nil, 2=bool, 3=number, 4=string
inline fn valid_lua_tag(tag: i64) -> bool {
    return tag >= 1 && tag <= 4;
}
