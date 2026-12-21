namespace frontend_signals;

import std;
import .internal.frontend_signals_core;

struct Signal {
    disposed:  bool   = false,
    sub_count: i64    = 0,
    max_subs:  i64    = 4,
    subs:      i64[8] = [0; 8],
}

struct SubResult {
    ok:        bool = false,
    rc:        i64  = 0,
    added:     bool = false,
    sub_count: i64  = 0,
}

inline fn signals_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "signal_disposed"; }
    if rc == 2 { return "invalid_subscriber_id"; }
    if rc == 3 { return "subscriber_limit_reached"; }
    return "unknown_error";
}

inline fn subscribe(sig: Signal&, sub_id: i64) -> SubResult {
    if sig.disposed {
        return SubResult { ok: false, rc: 1, sub_count: sig.sub_count, .. };
    }
    if sub_id <= 0 {
        return SubResult { ok: false, rc: 2, sub_count: sig.sub_count, .. };
    }
    if frontend_signals_core::has_sub(sig.subs, sig.sub_count, sub_id) {
        return SubResult { ok: true, rc: 0, added: false, sub_count: sig.sub_count };
    }
    if sig.sub_count >= sig.max_subs {
        return SubResult { ok: false, rc: 3, sub_count: sig.sub_count, .. };
    }
    sig.subs[sig.sub_count & 7] = sub_id;
    sig.sub_count += 1;
    return SubResult { ok: true, rc: 0, added: true, sub_count: sig.sub_count };
}
