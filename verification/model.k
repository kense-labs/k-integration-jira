import std;
import integration_jira from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let keys = ["ENG-1", "A2-99", "eng-1", "ENG-0", "A-1"];
    let sts = [200, 404, 429];
    for ki in 5 {
        for si in 3 {
            let r = integration_jira::find_issue(keys[ki], sts[si], 10);
            let exp = ki < 2 && sts[si] == 200;
            let post = if exp {
                r.rc == 0 && r.found && r.retry_after_sec == 0
            } else if ki < 2 && sts[si] == 429 {
                r.rc == 3 && r.retry_after_sec == 10
            } else {
                r.rc != 0 && !r.found
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
