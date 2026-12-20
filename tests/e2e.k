import std;
import frontend_signals from "..";

fn main() {
    var s = frontend_signals::Signal { disposed: false, sub_count: 0, max_subs: 2, .. };
    let r1 = frontend_signals::subscribe(s, 11);
    let r2 = frontend_signals::subscribe(s, 11);
    assert(r1.ok && r1.added && r2.ok && !r2.added && s.sub_count == 1);

    s.disposed = true;
    let e = frontend_signals::subscribe(s, 22);
    assert(!e.ok && e.rc == 1 && s.sub_count == 1);
    assert(frontend_signals::signals_diagnostic(e.rc) == "signal_disposed");
    assert(frontend_signals::signals_diagnostic(0) == "ok");
    assert(frontend_signals::signals_diagnostic(1) == "signal_disposed");
    assert(frontend_signals::signals_diagnostic(2) == "invalid_subscriber_id");
    assert(frontend_signals::signals_diagnostic(3) == "subscriber_limit_reached");
    assert(frontend_signals::signals_diagnostic(99) == "unknown_error");
    var cov_sp_1 = frontend_signals::Signal { disposed: false, sub_count: 0, max_subs: 2, .. };
    let cov_r_1 = frontend_signals::subscribe(cov_sp_1, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_sf = frontend_signals::Signal { disposed: false, sub_count: 0, max_subs: 1, .. };
    let cov_s1 = frontend_signals::subscribe(cov_sf, 1);
    assert(cov_s1.ok);
    let cov_full = frontend_signals::subscribe(cov_sf, 2);
    assert(!cov_full.ok && cov_full.rc == 3);
    print("E2E OK");
}
