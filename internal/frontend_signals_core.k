namespace frontend_signals_core;

fn has_sub(subs: i64[8]&, count: i64, id: i64) -> bool {
    for i in 0..count {
        if subs[i] == id { return true; }
    }
    return false;
}
