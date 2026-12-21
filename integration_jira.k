namespace integration_jira;
import std;
import .internal.integration_jira_core;

struct JiraIssueResult {
    ok:              bool = false,
    rc:              i64  = 0,
    found:           bool = false,
    retry_after_sec: i64  = 0,
}

inline fn jira_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_jira_issue_key"; }
    if rc == 2 { return "jira_issue_not_found"; }
    if rc == 3 { return "jira_rate_limited"; }
    return "unknown_jira_error";
}

inline fn find_issue(key: const u8[:], http_status: i64, retry_after: i64) -> JiraIssueResult {
    if !integration_jira_core::valid_issue_key(key) {
        return JiraIssueResult { ok: false, rc: 1, .. };
    }
    if http_status == 429 {
        let w = if retry_after > 0 { retry_after } else { 1 };
        return JiraIssueResult { ok: false, rc: 3, retry_after_sec: w, .. };
    }
    if http_status == 404 {
        return JiraIssueResult { ok: false, rc: 2, found: false, retry_after_sec: 0 };
    }
    if http_status != 200 {
        return JiraIssueResult { ok: false, rc: 2, .. };
    }
    return JiraIssueResult { ok: true, rc: 0, found: true, retry_after_sec: 0 };
}
