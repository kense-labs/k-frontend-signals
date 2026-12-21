namespace frontend_signals_core;

inline fn has_sub(subs: i64[8]&, count: i64, id: i64) -> bool {
    let lim = if count < subs.len { count } else { subs.len };
    for i in 0..lim {
        if subs[i] == id { return true; }
    }
    return false;
}
