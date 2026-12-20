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
    print("E2E OK");
}
