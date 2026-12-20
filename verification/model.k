import std;
import frontend_signals from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for disp in 0..2 {
        for init_n in 0..3 {
            for sid_i in 0..4 {
                var s = frontend_signals::Signal { disposed: false, sub_count: 0, max_subs: 2, .. };
                if init_n >= 1 { let _ = frontend_signals::subscribe(s, 1); }
                if init_n >= 2 { let _ = frontend_signals::subscribe(s, 2); }
                s.disposed = disp == 1;
                let before = s.sub_count;
                let sid = if sid_i == 0 { 0 } else if sid_i == 1 { 1 } else if sid_i == 2 { 3 } else { -2 };
                let is_dup = sid == 1 && before >= 1;
                let exp = disp == 0 && sid > 0 && (is_dup || before < 2);
                let r = frontend_signals::subscribe(s, sid);
                let post = if exp {
                    r.rc == 0 && r.added == !is_dup && s.sub_count == (if is_dup { before } else { before + 1 })
                } else {
                    r.rc > 0 && s.sub_count == before
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
