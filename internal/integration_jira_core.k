namespace integration_jira_core;
import std;

// Valid Jira key: [A-Z][A-Z0-9]{1,9}-[1-9][0-9]{0,7}
inline fn valid_issue_key(k: const u8[:]) -> bool {
    var dash: i64 = -1;
    for i in k.len {
        if k[i] == 45 {
            if dash >= 0 { return false; }
            dash = i;
        }
    }
    if dash < 2 || dash > 10 || dash + 1 >= k.len || k.len - dash - 1 > 8 { return false; }
    if k[0] < 65 || k[0] > 90 { return false; }
    for i in 1..dash {
        let c = k[i];
        if !((c >= 65 && c <= 90) || (c >= 48 && c <= 57)) { return false; }
    }
    if k[dash + 1] < 49 || k[dash + 1] > 57 { return false; } // no leading 0
    for i in dash + 2..k.len {
        if k[i] < 48 || k[i] > 57 { return false; }
    }
    return true;
}
